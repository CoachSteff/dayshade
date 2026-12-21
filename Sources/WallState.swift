import AppKit
import Observation
import SwiftUI

@MainActor @Observable
final class WallState {
    var settings: WallSettings {
        didSet { settingsChanged(from: oldValue) }
    }
    var userPaused = false {
        didSet { if userPaused != oldValue { holdCycle(userPaused, at: Date()) } }
    }
    var systemAsleep = false
    var previewStart: Date?
    var scrubHour: Double?           // set while scrubbing the time slider in Settings
    /// Presenting mode: the wallpaper covers the desktop icons. Never saved, so a relaunch starts with it off.
    var presenting = false {
        didSet { if presenting != oldValue { onPresentingChange?() } }
    }
    /// The action whose shortcut Settings records now, nil when none. While it is set every hot key is off, so
    /// pressing a current shortcut records it rather than running its action.
    var recordingShortcut: ShortcutAction? {
        didSet { if recordingShortcut != oldValue { onRecordingChange?() } }
    }
    /// Why the last recorded (or saved) shortcut of an action could not be used; shown under its recorder.
    var shortcutMessages: [ShortcutAction: String] = [:]
    /// Registers a shortcut for an action and returns `RegisterEventHotKey`'s status. On an error the action's
    /// previously registered one must still be registered. Set by the app; tests set their own.
    @ObservationIgnored var registerShortcut: ((ShortcutAction, Shortcut) -> OSStatus)?
    @ObservationIgnored var onRecordingChange: (() -> Void)?
    @ObservationIgnored var onSettingsChange: (() -> Void)?
    @ObservationIgnored var onPresentingChange: (() -> Void)?
    @ObservationIgnored var persist = true

    // For testing: `-simulatedHour 19.5` on the command line pins the clock.
    let simulatedHour: Double?

    private var systemDark = false
    private var darkFrom = 0.0
    private var darkTo = 0.0
    private var darkChanged = Date.distantPast
    private var phaseAnchor = Date().timeIntervalSinceReferenceDate
    private var phaseAnchorTime = Date()
    private var fromPalette: (Palette, Double)?
    private var paletteChanged = Date.distantPast
    /// "Cycle through the day": progress through the cycled day at `cycleAnchor`, which is nil while paused.
    private var cycleProgress = 0.0
    private(set) var cycleAnchor: Date?
    private var pace: (key: PaceKey, pace: DayPace)?

    init() {
        settings = WallSettings.load()
        let d = UserDefaults.standard
        simulatedHour = d.object(forKey: "simulatedHour") != nil ? d.double(forKey: "simulatedHour") : nil
        // Saved on: the loop starts at the current hour, as when it is turned on.
        if settings.dayCycle { cycleSettingsChanged(from: WallSettings(), at: Date()) }
    }

    var fps: Double {
        ProcessInfo.processInfo.isLowPowerModeEnabled ? min(10, settings.frameRate.fps) : settings.frameRate.fps
    }

    private func settingsChanged(from old: WallSettings) {
        let now = Date()
        if old.motion != settings.motion {
            phaseAnchor += now.timeIntervalSince(phaseAnchorTime) * old.motion
            phaseAnchorTime = now
        }
        if old.dayCycle != settings.dayCycle || old.dayCycleSpeed != settings.dayCycleSpeed {
            cycleSettingsChanged(from: old, at: now)
        }
        if old.scheme != settings.scheme || old.latitude != settings.latitude || old.longitude != settings.longitude
            || (old.dayCycle && !settings.dayCycle) {
            fromPalette = basePalette(old, at: now)
            paletteChanged = now
        }
        if old.appearance != settings.appearance { applyDark(animated: true) }
        if persist { settings.save() }
        onSettingsChange?()
    }

    /// Takes a recorded shortcut for `action`. One without ⌘, ⌃ or ⌥, one another action already has, or one macOS
    /// refuses leaves every shortcut as it was and sets the action's message. Returns whether it was taken.
    @discardableResult
    func recordShortcut(_ key: Shortcut, for action: ShortcutAction) -> Bool {
        let problem = key.problem.map { $0.message(for: key.display()) }
            ?? settings.action(holding: key, except: action).map { $0.duplicateMessage(for: key.display()) }
            ?? Shortcut.problem(status: registerShortcut?(action, key) ?? noErr).map { $0.message(for: key.display()) }
        if let problem {
            shortcutMessages[action] = problem
            return false
        }
        shortcutMessages[action] = nil
        settings[shortcut: action] = key
        return true
    }

    func clearShortcut(for action: ShortcutAction) {
        shortcutMessages[action] = nil
        settings[shortcut: action] = .unset
    }

    /// Steps to the next colour scheme in menu order, wrapping back to Day Cycle.
    func nextScheme() { settings.scheme = settings.nextScheme }

    /// Which saved shortcut each action should register now: none while Settings records, and none for an action
    /// whose combination an earlier action in the list already has (only a hand-edited blob can hold that).
    func shortcutsToRegister() -> [(ShortcutAction, Shortcut)] {
        ShortcutAction.allCases.map { action in
            (action, recordingShortcut == nil && duplicateOwner(of: action) == nil ? settings[shortcut: action] : .unset)
        }
    }

    /// The text under an action's recorder: why its last recorded or saved shortcut could not be used, or which
    /// earlier action already has its saved combination.
    func shortcutMessage(for action: ShortcutAction) -> String? {
        shortcutMessages[action]
            ?? duplicateOwner(of: action).map { $0.duplicateMessage(for: settings[shortcut: action].display()) }
    }

    private func duplicateOwner(of action: ShortcutAction) -> ShortcutAction? {
        settings.action(holding: settings[shortcut: action]).flatMap { $0 == action ? nil : $0 }
    }

    /// Runs 24 hours of colour in one minute.
    func playDay() {
        scrubHour = nil
        let start = Date()
        previewStart = start
        DispatchQueue.main.asyncAfter(deadline: .now() + 61) { [weak self] in
            if self?.previewStart == start { self?.previewStart = nil }
        }
    }

    /// Moves to a chosen hour; a running day preview stops at once.
    func scrub(to hour: Double) {
        previewStart = nil
        scrubHour = hour
    }

    /// Back to live time; stops a running day preview and any scrubbed hour.
    func returnToNow() {
        previewStart = nil
        scrubHour = nil
    }

    // MARK: Light and dark

    func setSystemDark(_ dark: Bool, animated: Bool) {
        systemDark = dark
        applyDark(animated: animated)
    }

    var isDark: Bool {
        switch settings.appearance {
        case .auto: systemDark
        case .light: false
        case .dark: true
        }
    }

    private func applyDark(animated: Bool) {
        let target = isDark ? 1.0 : 0.0
        guard target != darkTo || !animated else { return }
        darkFrom = animated ? darkness(at: Date()) : target
        darkTo = target
        darkChanged = Date()
    }

    /// 0 = light, 1 = dark, with a slow 4-second crossfade in between.
    func darkness(at now: Date) -> Double {
        let p = min(1, max(0, now.timeIntervalSince(darkChanged) / 4))
        return darkFrom + (darkTo - darkFrom) * p * p * (3 - 2 * p)
    }

    // MARK: Time and colour

    /// Animation time in seconds; runs faster or slower with the Motion slider without jumping.
    func phase(at now: Date) -> Double {
        phaseAnchor + now.timeIntervalSince(phaseAnchorTime) * settings.motion
    }

    /// The time the colours should reflect: real time, a scrubbed or pinned hour, a sped-up preview day, or the
    /// looping day of "Cycle through the day". `realTime` leaves the loop out: the system wallpaper still uses it,
    /// so the lock screen and Mission Control show the real time of day (B-041).
    func clock(at now: Date, realTime: Bool = false) -> Date {
        clock(at: now, settings, realTime: realTime)
    }

    private func clock(at now: Date, _ s: WallSettings, realTime: Bool) -> Date {
        let midnight = Calendar.current.startOfDay(for: now)
        if let start = previewStart, now.timeIntervalSince(start) < 60 {
            let elapsed = now.timeIntervalSince(start)
            let offset = start.timeIntervalSince(midnight) + elapsed / 60 * 86400
            return midnight.addingTimeInterval(offset.truncatingRemainder(dividingBy: 86400))
        }
        if let h = scrubHour { return midnight.addingTimeInterval(h * 3600) }
        if s.dayCycle && !realTime {
            let hour = dayPace(s, midnight).hour(at: cycleProgress(at: now, s))
            return midnight.addingTimeInterval(hour * 3600)
        }
        return steadyClock(at: now)
    }

    /// The clock without preview, scrub or loop: real time, or the pinned `-simulatedHour`.
    private func steadyClock(at now: Date) -> Date {
        guard let h = simulatedHour else { return now }
        return Calendar.current.startOfDay(for: now).addingTimeInterval(h * 3600)
    }

    func sun(at now: Date) -> SunPosition {
        sunPosition(at: clock(at: now), latitude: settings.latitude, longitude: settings.longitude)
    }

    // MARK: Cycle through the day

    private func cycleProgress(at now: Date, _ s: WallSettings) -> Double {
        cycleProgress + (cycleAnchor.map { now.timeIntervalSince($0) } ?? 0) / s.dayCycleSpeed.seconds
    }

    /// Turning the loop on starts it at the current hour, so nothing jumps; a new speed carries on from where the
    /// loop is. Turning it off crossfades back to the real hour (see `settingsChanged`).
    private func cycleSettingsChanged(from old: WallSettings, at now: Date) {
        if settings.dayCycle && !old.dayCycle {
            let midnight = Calendar.current.startOfDay(for: now)
            let hour = steadyClock(at: now).timeIntervalSince(midnight) / 3600
            cycleProgress = dayPace(settings, midnight).progress(at: hour)
        } else if old.dayCycle {
            cycleProgress = cycleProgress(at: now, old)
        }
        cycleAnchor = userPaused ? nil : now
    }

    /// Pause Animation holds the looping day where it is, as it holds the mesh; resuming carries on from there.
    private func holdCycle(_ hold: Bool, at now: Date) {
        if hold { cycleProgress = cycleProgress(at: now, settings); cycleAnchor = nil } else { cycleAnchor = now }
    }

    private struct PaceKey: Equatable {
        var midnight: Date, latitude: Double, longitude: Double, schemes: [ColorSchemeItem]
    }

    /// The pace of today's cycled day, from how much the Day cycle colours move hour by hour; worked out once
    /// per day, place and scheme edit.
    private func dayPace(_ s: WallSettings, _ midnight: Date) -> DayPace {
        let key = PaceKey(midnight: midnight, latitude: s.latitude, longitude: s.longitude, schemes: s.schemes)
        if let pace, pace.key == key { return pace.pace }
        let lookup = { (id: String) in
            s.schemes.first { $0.id == id }?.palette ?? ColorSchemeItem.builtins.first { $0.id == id }!.palette
        }
        let colours = { (h: Double) in
            paletteForSun(sunPosition(at: midnight.addingTimeInterval(h * 3600), latitude: s.latitude,
                                      longitude: s.longitude), lookup)
        }
        let made = DayPace { h1, h2 in
            let (a, na) = colours(h1), (b, nb) = colours(h2)
            var d = abs(na - nb) * 0.3
            for (x, y) in zip(a.colors, b.colors) {
                d += ((x.L - y.L) * (x.L - y.L) + (x.a - y.a) * (x.a - y.a) + (x.b - y.b) * (x.b - y.b)).squareRoot()
            }
            return d
        }
        pace = (key, made)
        return made
    }

    // MARK: Palette

    private func basePalette(_ s: WallSettings, at now: Date, realTime: Bool = false) -> (Palette, Double) {
        let sun = sunPosition(at: clock(at: now, s, realTime: realTime), latitude: s.latitude, longitude: s.longitude)
        let lookup = { (id: String) in
            s.schemes.first { $0.id == id }?.palette ?? ColorSchemeItem.builtins.first { $0.id == id }!.palette
        }
        let (cycle, night) = paletteForSun(sun, lookup)
        if s.scheme == "cycle" { return (cycle, night) }
        return (s.schemes.first { $0.id == s.scheme }?.palette ?? cycle, night)
    }

    /// The palette to draw now, crossfading for 1.5 s after the scheme changes.
    func palette(at now: Date, realTime: Bool = false) -> (Palette, Double) {
        let target = basePalette(settings, at: now, realTime: realTime)
        guard let from = fromPalette, !realTime else { return target }
        let p = min(1, max(0, now.timeIntervalSince(paletteChanged) / 1.5))
        if p >= 1 { return target }
        let s = p * p * (3 - 2 * p)
        return (Palette.mix(from.0, target.0, s), from.1 + (target.1 - from.1) * s)
    }
}

/// What a wallpaper window knows about its display, so bars can line up with the menu bar and Dock.
@MainActor @Observable
final class WindowState {
    var visible = true
    var isMain = true
    var screenSize = CGSize(width: 1512, height: 982)
    var menuBarHeight = 33.0
    var dockInsets = NSEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)

    init(screen: NSScreen? = nil) {
        guard let screen else { return }
        update(from: screen)
    }

    func update(from screen: NSScreen) {
        let f = screen.frame, v = screen.visibleFrame
        isMain = screen == NSScreen.screens.first
        screenSize = f.size
        menuBarHeight = max(f.maxY - v.maxY, screen.safeAreaInsets.top, NSStatusBar.system.thickness)
        dockInsets = NSEdgeInsets(top: 0, left: v.minX - f.minX, bottom: v.minY - f.minY, right: f.maxX - v.maxX)
    }
}
