import AppKit
import Carbon.HIToolbox
import SwiftUI

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate, NSWindowDelegate {
    let state = WallState()
    private var windows: [(NSWindow, WindowState)] = []
    private let occlusionObservers = WindowObservers()
    private var statusItem: NSStatusItem!
    private var settingsWindow: NSWindow?
    private let previewWindow = WindowState(screen: NSScreen.screens.first)
    private let settingsNavigator = SettingsNavigator(start: UserDefaults.standard.string(forKey: "settingsPane"))
    private var appearanceObservation: NSKeyValueObservation?
    private var syncTimer: Timer?
    private lazy var location = LocationService(state: state)
    private lazy var updates = UpdateChecker.forApp()
    private var updateTimer: Timer?
    /// One system-wide hot key per recordable action, each under its own Carbon id.
    private lazy var hotKeys: [ShortcutAction: HotKey] = Dictionary(uniqueKeysWithValues: ShortcutAction.allCases.map { action in
        (action, HotKey(id: action.hotKeyID) { [weak self] in self?.run(action) })
    })

    func applicationDidFinishLaunching(_ note: Notification) {
        // Testing aid: `-forceAppearance dark` (or `light`) also covers the app's own windows and menus. Without it
        // the appearance stays unset, so everything follows the system.
        if let forced = Self.forcedAppearance(UserDefaults.standard.string(forKey: "forceAppearance")) {
            NSApp.appearance = NSAppearance(named: forced)
        }
        applyAppearance(animated: false)
        // Testing aid: `-snapshotSettings out.png -settingsPane logos` saves a picture of Settings and quits.
        if let out = UserDefaults.standard.string(forKey: "snapshotSettings") {
            state.persist = false
            // The picture follows `-forceAppearance` too; `-snapshotSidebar YES` takes the sidebar instead of the page.
            // Only a simulated answer (`-simulatedLatestVersion`) shows a notice here: a snapshot never asks GitHub.
            if UserDefaults.standard.string(forKey: "simulatedLatestVersion") != nil { updates.checkNow() }
            openSettings()
            let sidebar = UserDefaults.standard.bool(forKey: "snapshotSidebar")
            // macOS may keep another app in front, and an inactive window draws its accent controls grey. Telling the
            // window it is key gives them their colour without taking the focus (B-025). Only for dark pages: light
            // pages and the sidebar stay as macOS draws them.
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
                guard !sidebar, let window = self?.settingsWindow,
                      window.effectiveAppearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua else { return }
                window.becomeMain()
                window.becomeKey()
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { [weak self] in
                func scrollers(_ v: NSView) -> [NSScrollView] { ((v as? NSScrollView).map { [$0] } ?? []) + v.subviews.flatMap(scrollers) }
                let content = self?.settingsWindow?.contentView
                let views = content.map { scrollers($0).compactMap(\.documentView) } ?? []
                let page = sidebar
                    ? views.min { $0.bounds.width < $1.bounds.width }
                    : views.max { $0.bounds.width * $0.bounds.height < $1.bounds.width * $1.bounds.height }
                // `-snapshotScale 2` renders at twice the point size, for sharp pictures on Retina screens.
                let scale = max(1, UserDefaults.standard.integer(forKey: "snapshotScale"))
                if let view = page ?? content,
                   let rep = NSBitmapImageRep(bitmapDataPlanes: nil,
                                              pixelsWide: Int(view.bounds.width) * scale, pixelsHigh: Int(view.bounds.height) * scale,
                                              bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                                              colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0) {
                    rep.size = view.bounds.size
                    // The sidebar's vibrant highlight and labels need their colour matrices baked in (B-012, B-030);
                    // the page snapshot stays a plain cacheDisplay.
                    if sidebar {
                        VibrantSnapshot.cacheDisplay(view, to: rep, scale: scale)
                    } else {
                        view.cacheDisplay(in: view.bounds, to: rep)
                    }
                    // Lay it on the window background, so text drawn on a clear page stays readable.
                    var background = CGColor(gray: 1, alpha: 1)
                    view.effectiveAppearance.performAsCurrentDrawingAppearance {
                        background = NSColor.windowBackgroundColor.cgColor
                    }
                    if let flat = rep.copy() as? NSBitmapImageRep, let context = NSGraphicsContext(bitmapImageRep: flat),
                       let cg = rep.cgImage {
                        let rect = CGRect(origin: .zero, size: flat.size)   // points: the context is already scaled to pixels
                        context.cgContext.clear(rect)
                        context.cgContext.setFillColor(background)
                        context.cgContext.fill(rect)
                        context.cgContext.draw(cg, in: rect)
                        context.flushGraphics()
                        try? flat.representation(using: .png, properties: [:])?.write(to: URL(fileURLWithPath: out))
                    }
                }
                NSApp.terminate(nil)
            }
            return
        }
        appearanceObservation = NSApp.observe(\.effectiveAppearance) { [weak self] _, _ in
            Task { @MainActor in self?.applyAppearance(animated: true) }
        }

        buildWindows()
        buildMenu()
        state.onSettingsChange = { [weak self] in self?.applySettings() }
        state.onPresentingChange = { [weak self] in self?.applyPresenting() }
        state.onRecordingChange = { [weak self] in self?.applyShortcuts() }
        state.registerShortcut = { [weak self] in self?.hotKeys[$0]?.set($1) ?? noErr }
        // Testing aid: `-presenting YES` starts with the desktop icons covered.
        state.presenting = UserDefaults.standard.bool(forKey: "presenting")
        applySettings()

        let nc = NotificationCenter.default
        nc.addObserver(forName: NSApplication.didChangeScreenParametersNotification, object: nil, queue: .main) { [weak self] _ in
            Task { @MainActor in self?.buildWindows() }
        }
        let ws = NSWorkspace.shared.notificationCenter
        for (name, asleep) in [(NSWorkspace.screensDidSleepNotification, true),
                               (NSWorkspace.screensDidWakeNotification, false),
                               (NSWorkspace.sessionDidResignActiveNotification, true),
                               (NSWorkspace.sessionDidBecomeActiveNotification, false)] {
            ws.addObserver(forName: name, object: nil, queue: .main) { [weak self] _ in
                Task { @MainActor in
                    self?.state.systemAsleep = asleep
                    if !asleep { self?.location.refreshIfAuto(); self?.checkForUpdatesIfDue() }
                }
            }
        }

        location.refreshIfAuto()
        // The daily check runs at launch, on wake and from this hourly timer; each asks only when a day has passed.
        updateTimer = Timer.scheduledTimer(withTimeInterval: 3600, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.checkForUpdatesIfDue() }
        }
        if UserDefaults.standard.bool(forKey: "openSettings") { openSettings() }
    }

    func applicationWillTerminate(_ note: Notification) {
        occlusionObservers.removeAll()
    }

    /// Opening the app again from Finder (e.g. with the menu bar icon hidden) brings up Settings.
    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        openSettings()
        return false
    }

    private func checkForUpdatesIfDue() { updates.checkIfDue(automatic: state.settings.checkForUpdates) }

    /// The appearance `-forceAppearance` asks for: `dark`, anything else is light, no argument is nil (follow the system).
    nonisolated static func forcedAppearance(_ argument: String?) -> NSAppearance.Name? {
        argument.map { $0 == "dark" ? .darkAqua : .aqua }
    }

    private func applyAppearance(animated: Bool) {
        let forced = Self.forcedAppearance(UserDefaults.standard.string(forKey: "forceAppearance"))
        let dark = (forced ?? NSApp.effectiveAppearance.bestMatch(from: [.darkAqua, .aqua])) == .darkAqua
        state.setSystemDark(dark, animated: animated)
    }

    private var lastLoginOverlays: [Bool] = []

    /// Registers each action's saved shortcut, or none while Settings records one. Changed ones are let go first,
    /// so a combination moving from one action to another is free when it is registered again. If macOS refuses a
    /// saved one (another app holds it), Settings says so; the setting stays, so it works again after a relaunch.
    private func applyShortcuts() {
        let wanted = state.shortcutsToRegister()
        for (action, key) in wanted where hotKeys[action]?.current != key { hotKeys[action]?.set(.unset) }
        for (action, key) in wanted {
            if let problem = Shortcut.problem(status: hotKeys[action]?.set(key) ?? noErr) {
                state.shortcutMessages[action] = problem.message(for: key.display())
            }
        }
    }

    /// What a recorded shortcut does: the same as its menu item.
    private func run(_ action: ShortcutAction) {
        switch action {
        case .presenting: togglePresenting()
        case .pause: togglePause()
        case .nextScheme: nextScheme()
        case .openSettings: openSettings()
        }
    }

    private func applySettings() {
        statusItem?.isVisible = state.settings.showMenuIcon
        applyShortcuts()
        checkForUpdatesIfDue()
        let login = [state.settings.loginScreenLogos, state.settings.loginScreenBars]
        if state.settings.syncSystemWallpaper {
            if syncTimer == nil {
                syncTimer = Timer.scheduledTimer(withTimeInterval: 600, repeats: true) { [weak self] _ in
                    Task { @MainActor in self?.syncSystemWallpaper() }
                }
                syncSystemWallpaper()
            } else if lastLoginOverlays != login {
                syncSystemWallpaper()
            }
            lastLoginOverlays = login
        } else {
            syncTimer?.invalidate()
            syncTimer = nil
        }
    }

    // One borderless window per display. Normally it sits at desktop level: below the desktop icons, above the
    // system wallpaper, and clicks pass through. In presenting mode it moves just above the icons and takes the
    // clicks, so the hidden files can't be selected. It's a non-activating panel, so a click doesn't take focus.
    private func place(_ win: NSWindow) {
        let key: CGWindowLevelKey = state.presenting ? .desktopIconWindow : .desktopWindow
        win.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(key)) + (state.presenting ? 1 : 0))
        win.ignoresMouseEvents = !state.presenting
    }

    private func applyPresenting() {
        windows.forEach { place($0.0) }
        statusItem?.button?.image = NSImage(systemSymbolName: state.presenting ? "sun.horizon.fill" : "sun.horizon",
                                            accessibilityDescription: "Dayshade")
    }

    private func buildWindows() {
        occlusionObservers.removeAll()
        windows.forEach { $0.0.orderOut(nil); $0.0.close() }
        previewWindow.update(from: NSScreen.screens.first ?? NSScreen.main!)
        windows = NSScreen.screens.map { screen in
            let win = NSPanel(contentRect: screen.frame, styleMask: [.borderless, .nonactivatingPanel],
                              backing: .buffered, defer: false)
            win.hidesOnDeactivate = false
            win.setFrame(screen.frame, display: false)
            win.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle, .fullScreenNone]
            place(win)
            win.isOpaque = true
            win.hasShadow = false
            win.backgroundColor = .black
            win.isReleasedWhenClosed = false
            let ws = WindowState(screen: screen)
            win.contentView = NSHostingView(rootView: WallpaperView(state: state, window: ws))
            occlusionObservers.observe(win, name: NSWindow.didChangeOcclusionStateNotification) { [weak win] _ in
                Task { @MainActor in ws.visible = win?.occlusionState.contains(.visible) ?? true }
            }
            win.orderFront(nil)
            return (win, ws)
        }
    }

    private func buildMenu() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.menu = NSMenu()
        statusItem.menu?.delegate = self
        applyPresenting()
    }

    // MARK: Settings window

    @objc func openSettings() {
        if settingsWindow == nil {
            let host = NSHostingController(rootView: SettingsView(state: state, preview: previewWindow, location: location,
                                                                  updates: updates, navigator: settingsNavigator, exportFrame: { [weak self] in self?.exportFrame() }))
            let win = NSWindow(contentViewController: host)
            win.styleMask = [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView]
            win.setContentSize(NSSize(width: 860, height: 760))
            win.minSize = NSSize(width: 720, height: 520)
            win.isReleasedWhenClosed = false
            win.delegate = self
            win.center()
            NotificationCenter.default.addObserver(forName: NSWindow.didChangeOcclusionStateNotification,
                                                   object: win, queue: .main) { [weak self, weak win] _ in
                Task { @MainActor in self?.previewWindow.visible = win?.occlusionState.contains(.visible) ?? false }
            }
            settingsWindow = win
        }
        settingsWindow?.title = settingsNavigator.windowTitle
        NSApp.activate()
        settingsWindow?.makeKeyAndOrderFront(nil)
    }

    func windowWillClose(_ note: Notification) {
        guard (note.object as? NSWindow) == settingsWindow else { return }
        state.scrubHour = nil
    }

    // MARK: Stills

    private func renderStill(for ws: WindowState, scale: CGFloat, hideLogos: Bool = false, hideBars: Bool = false,
                             realTime: Bool = false) -> Data? {
        let view = WallpaperView(state: state, window: ws, fixedDate: Date(), hideLogos: hideLogos, hideBars: hideBars,
                                 realTime: realTime)
            .frame(width: ws.screenSize.width, height: ws.screenSize.height)
        let renderer = ImageRenderer(content: view)
        renderer.scale = scale
        guard let cg = renderer.cgImage else { return nil }
        return NSBitmapImageRep(cgImage: cg).representation(using: .png, properties: [:])
    }

    private func exportFrame() {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.png]
        panel.nameFieldStringValue = "Dayshade \(Date().formatted(.dateTime.year().month().day().hour().minute())).png"
            .replacingOccurrences(of: ":", with: ".").replacingOccurrences(of: "/", with: "-")
        NSApp.activate()
        guard panel.runModal() == .OK, let url = panel.url,
              let png = renderStill(for: previewWindow, scale: NSScreen.screens.first?.backingScaleFactor ?? 2) else { return }
        try? png.write(to: url)
    }

    /// Saves a still per display and sets it as the macOS wallpaper, so the lock screen and Mission Control match.
    /// The still keeps the real time of day even while "Cycle through the day" loops the live wallpaper: it stays
    /// up for ten minutes, so a cycled hour would show night at noon on the lock screen (B-041).
    private func syncSystemWallpaper() {
        let dir = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Dayshade/Stills", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let stamp = Int(Date().timeIntervalSince1970)
        for (win, ws) in windows {
            guard let screen = win.screen,
                  let id = screen.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? NSNumber,
                  let png = renderStill(for: ws, scale: screen.backingScaleFactor,
                                        hideLogos: !state.settings.loginScreenLogos,
                                        hideBars: !state.settings.loginScreenBars, realTime: true) else { continue }
            WallpaperSync(directory: dir).sync(png: png, displayId: id.uint32Value, stamp: stamp) {
                try NSWorkspace.shared.setDesktopImageURL($0, for: screen, options: [:])
            }
        }
    }

    // MARK: Menu actions

    /// Settings › About, not the standard About panel: it also brings an open window to front on About.
    @objc private func showAbout() {
        settingsNavigator.show(.about)
        openSettings()
    }

    /// The menu item: always asks, whatever the automatic setting, and says what it found.
    @objc private func checkForUpdates() {
        updates.checkNow { outcome in
            let alert = NSAlert()
            switch outcome {
            case .available(let release):
                alert.messageText = "Dayshade \(release.version.display) is available"
                alert.informativeText = "You have \(AboutInfo.current.version). The release page has the download."
                alert.addButton(withTitle: "View Release")
                alert.addButton(withTitle: "Later")
            case .upToDate:
                alert.messageText = "Dayshade is up to date"
                alert.informativeText = "Version \(AboutInfo.current.version) is the latest release."
            case .failed:
                alert.messageText = "Could not check for updates"
                alert.informativeText = "GitHub did not answer. Try again later."
            }
            NSApp.activate()
            if alert.runModal() == .alertFirstButtonReturn, case .available(let release) = outcome {
                NSWorkspace.shared.open(release.url)
            }
        }
    }

    @objc private func openRelease() {
        if let url = updates.available?.url { NSWorkspace.shared.open(url) }
    }

    @objc private func sendFeedback() { NSWorkspace.shared.open(Feedback.bugReportURL(for: .current)) }

    @objc private func togglePresenting() { state.presenting.toggle() }
    @objc private func togglePause() { state.userPaused.toggle() }
    @objc private func toggleOverlays() { state.settings.overlaysHidden.toggle() }
    @objc private func previewDay() { state.playDay() }
    @objc private func nextScheme() { state.nextScheme() }
    @objc private func pickScheme(_ sender: NSMenuItem) { state.settings.pickScheme(sender.representedObject as? String ?? "cycle") }
    @objc private func pickThemeCycle(_ sender: NSMenuItem) {
        state.settings.selectTheme(sender.representedObject as? String ?? "classic")
        state.settings.scheme = "cycle"
    }
}

extension AppDelegate: NSMenuDelegate {
    func menuNeedsUpdate(_ menu: NSMenu) {
        menu.removeAllItems()
        func item(_ title: String, _ action: Selector, on: Bool? = nil, key: String = "", to target: NSMenu? = nil,
                  shortcut: ShortcutAction? = nil) -> NSMenuItem {
            let i = NSMenuItem(title: title, action: action, keyEquivalent: key)
            i.target = self
            // A recorded shortcut shows as the item's key equivalent, in place of any local one.
            if let shortcut, case let recorded = state.settings[shortcut: shortcut], recorded.isSet {
                i.keyEquivalent = recorded.menuKeyEquivalent()
                i.keyEquivalentModifierMask = recorded.flags
            }
            if let on { i.state = on ? .on : .off }
            (target ?? menu).addItem(i)
            return i
        }
        _ = item("About Dayshade", #selector(showAbout))
        if let title = updates.menuTitle { _ = item(title, #selector(openRelease)) }
        _ = item("Check for Updates…", #selector(checkForUpdates))
        _ = item("Send Feedback…", #selector(sendFeedback))
        menu.addItem(.separator())
        let sun = state.sun(at: Date())
        let times = sunTimes(on: Date(), latitude: state.settings.latitude, longitude: state.settings.longitude)
        let fmt = { (d: Date?) in d?.formatted(date: .omitted, time: .shortened) ?? "–" }
        let info = NSMenuItem(title: String(format: "Sun at %.0f° · ", sun.elevation) + "rise \(fmt(times.rise)), set \(fmt(times.set))",
                              action: nil, keyEquivalent: "")
        info.isEnabled = false
        menu.addItem(info)
        menu.addItem(.separator())

        _ = item("Hide Desktop Icons", #selector(togglePresenting), on: state.presenting, shortcut: .presenting)
        menu.addItem(.separator())

        let schemes = NSMenu()
        _ = item("Next Colour Scheme", #selector(nextScheme), to: schemes, shortcut: .nextScheme)
        schemes.addItem(.separator())
        // The current theme's schemes and the user's own on top; every theme, with its Day Cycle and seven
        // schemes, one level down in Theme, so the list stays short however many themes there are (B-043).
        let current = state.settings.currentTheme
        for id in state.settings.schemeOrder {
            let name = id == "cycle" ? "Day Cycle (\(current.name))" : state.settings.schemes.first { $0.id == id }?.name ?? id
            item(name, #selector(pickScheme(_:)), on: state.settings.scheme == id, to: schemes).representedObject = id
        }
        schemes.addItem(.separator())
        let themes = NSMenu()
        for theme in Theme.all {
            let sub = NSMenu()
            item("Day Cycle", #selector(pickThemeCycle(_:)), on: current.id == theme.id && state.settings.scheme == "cycle",
                 to: sub).representedObject = theme.id
            sub.addItem(.separator())
            for id in theme.schemeIDs {
                let name = state.settings.schemes.first { $0.id == id }?.name ?? id
                item(name, #selector(pickScheme(_:)), on: state.settings.scheme == id, to: sub).representedObject = id
            }
            let themeItem = NSMenuItem(title: theme.name, action: nil, keyEquivalent: "")
            themeItem.state = current.id == theme.id ? .on : .off
            themeItem.submenu = sub
            themes.addItem(themeItem)
        }
        let themeMenu = NSMenuItem(title: "Theme", action: nil, keyEquivalent: "")
        themeMenu.submenu = themes
        schemes.addItem(themeMenu)
        let schemeItem = NSMenuItem(title: "Colour Scheme", action: nil, keyEquivalent: "")
        schemeItem.submenu = schemes
        menu.addItem(schemeItem)
        _ = item("Pause Animation", #selector(togglePause), on: state.userPaused, shortcut: .pause)
        _ = item("Show Logos and Bars", #selector(toggleOverlays), on: !state.settings.overlaysHidden)
        _ = item("Preview a Whole Day (1 min)", #selector(previewDay))
        menu.addItem(.separator())
        _ = item("Settings…", #selector(openSettings), key: ",", shortcut: .openSettings)
        menu.addItem(NSMenuItem(title: "Quit Dayshade", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
    }
}

/// A system-wide shortcut through Carbon's hot key API, which needs no Accessibility permission.
/// One instance per action, each with its own hot key `id` under the signature "DYSH".
@MainActor
final class HotKey {
    private var ref: EventHotKeyRef?
    private var handler: EventHandlerRef?
    private let id: UInt32
    private let action: () -> Void
    /// The shortcut registered now; `.unset` when none is.
    private(set) var current = Shortcut.unset

    init(id: UInt32, action: @escaping () -> Void) {
        self.id = id
        self.action = action
    }

    /// Registers `shortcut` in place of the current one (`.unset` for none). If macOS refuses it, the current
    /// one is registered again and the error comes back; `noErr` otherwise.
    @discardableResult
    func set(_ shortcut: Shortcut) -> OSStatus {
        guard shortcut != current else { return noErr }
        let previous = current
        unregister()
        guard shortcut.isSet else { return noErr }
        let status = register(shortcut)
        if status != noErr, previous.isSet, previous != shortcut { register(previous) }
        return status
    }

    @discardableResult
    private func register(_ shortcut: Shortcut) -> OSStatus {
        if handler == nil {
            var spec = EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32(kEventHotKeyPressed))
            InstallEventHandler(GetApplicationEventTarget(), { _, event, me in
                var hit = EventHotKeyID()
                GetEventParameter(event, EventParamName(kEventParamDirectObject), EventParamType(typeEventHotKeyID),
                                  nil, MemoryLayout<EventHotKeyID>.size, nil, &hit)
                // Carbon delivers hot keys on the main run loop.
                return MainActor.assumeIsolated {
                    let hotKey = Unmanaged<HotKey>.fromOpaque(me!).takeUnretainedValue()
                    // Every handler sees every Dayshade hot key; act only on our own id.
                    guard hit.signature == HotKey.signature, hit.id == hotKey.id else { return OSStatus(eventNotHandledErr) }
                    hotKey.action()
                    return noErr
                }
            }, 1, &spec, Unmanaged.passUnretained(self).toOpaque(), &handler)
        }
        let status = RegisterEventHotKey(shortcut.keyCode, shortcut.modifiers, EventHotKeyID(signature: Self.signature, id: id),
                                         GetApplicationEventTarget(), 0, &ref)
        if status == noErr { current = shortcut } else { ref = nil }
        return status
    }

    private func unregister() {
        if let ref { UnregisterEventHotKey(ref) }
        ref = nil
        current = .unset
    }

    nonisolated static let signature = OSType(0x4459_5348)  // "DYSH"
}
