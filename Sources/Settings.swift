import Foundation

/// A rectangle on the screen in fractions (0...1) from the top-left, snapped to a 24 x 16 grid in the editor.
struct GridRect: Codable, Equatable {
    static let cols = 24
    static let rows = 16

    var x: Double, y: Double, w: Double, h: Double

    func cg(in size: CGSize) -> CGRect {
        CGRect(x: x * size.width, y: y * size.height, width: w * size.width, height: h * size.height)
    }

    static func cells(_ c: Int, _ r: Int, _ w: Int, _ h: Int) -> GridRect {
        GridRect(x: Double(c) / Double(cols), y: Double(r) / Double(rows),
                 w: Double(w) / Double(cols), h: Double(h) / Double(rows))
    }
}

enum ScreenScope: String, Codable, CaseIterable, Identifiable {
    case all, main
    var id: String { rawValue }
    var label: String { self == .all ? "Every display" : "Main display only" }
}

enum LogoTint: String, Codable, CaseIterable, Identifiable {
    case original, white, black, custom
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
}

struct LogoItem: Codable, Identifiable, Equatable {
    var id = UUID()
    var name: String
    var path: String                 // "builtin:yourlogo" or a file in Application Support
    var rect: GridRect
    var opacity = 0.92
    var tint = LogoTint.original
    var tintHex = "FFFFFF"
    var shadow = true
    var scope = ScreenScope.all
    var enabled = true

    static let yourLogo = LogoItem(name: "Your Logo", path: "builtin:yourlogo", rect: .cells(9, 6, 6, 4))
    /// Built-ins of earlier versions; saved settings that use one load as `yourLogo`.
    static let retiredBuiltins: Set = ["builtin:coachsteff", "builtin:thoc"]
}

enum BarPlacement: String, Codable, CaseIterable, Identifiable {
    case menuBar, dock, custom
    var id: String { rawValue }
    var label: String {
        switch self {
        case .menuBar: "Under the menu bar"
        case .dock: "Behind the Dock"
        case .custom: "Custom area"
        }
    }
}

enum BarStyle: String, Codable, CaseIterable, Identifiable {
    case auto, light, dark, custom
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
}

struct BarItem: Codable, Identifiable, Equatable {
    var id = UUID()
    var name: String
    var placement: BarPlacement
    var rect = GridRect.cells(2, 12, 6, 3)
    var dockWidth = 0.55
    var style = BarStyle.auto
    var tintHex = "FFFFFF"
    var opacity = 0.18
    var cornerRadius = 16.0
    var border = true
    var shadow = false
    var scope = ScreenScope.all
    var enabled = true
}

enum AppearanceMode: String, Codable, CaseIterable, Identifiable {
    case auto, light, dark
    var id: String { rawValue }
}

enum FrameRate: String, Codable, CaseIterable, Identifiable {
    case smooth, gentle, saver
    var id: String { rawValue }
    var fps: Double { switch self { case .smooth: 30; case .gentle: 20; case .saver: 10 } }
    var label: String { switch self { case .smooth: "Smooth"; case .gentle: "Gentle"; case .saver: "Battery saver" } }
}

struct WallSettings: Codable, Equatable {
    var appearance = AppearanceMode.auto
    var theme = "classic"            // the theme whose seven schemes the day cycle blends (B-043)
    var scheme = "cycle"             // "cycle" or the id of one of `schemes`
    var schemes = ColorSchemeItem.builtins
    var motion = 1.0                 // drift speed multiplier, 0...maxMotion (5 = 500%)
    var dayCycle = false             // "Cycle through the day" (B-041): the colours loop through a whole day
    var dayCycleSpeed = DayCycleSpeed.quick
    var vibrance = 1.0
    var depth = 1.0
    var grain = 0.0
    var frameRate = FrameRate.smooth
    var locationMode = LocationMode.manual
    var place = "Brussels, Belgium"
    var latitude = 50.85
    var longitude = 4.35
    var logos = [LogoItem.yourLogo]
    var bars: [BarItem] = []
    var overlaysHidden = false
    var showMenuIcon = true
    var presentingKey = Shortcut.unset   // toggles presenting mode from anywhere; opt-in, so none by default
    var pauseKey = Shortcut.unset        // the other recordable shortcuts (B-037), each opt-in too
    var nextSchemeKey = Shortcut.unset
    var openSettingsKey = Shortcut.unset
    var syncSystemWallpaper = false
    var loginScreenLogos = false     // only used by the system wallpaper sync
    var loginScreenBars = false
    var checkForUpdates = false      // opt-in: once a day, asks GitHub for the latest release; a notice only
    /// Marks which one-time migrations a saved blob has been through. Absent in blobs saved before 1.9.0 (read as 0).
    var schemaVersion = WallSettings.currentSchema
    static let maxMotion = 5.0
    static let currentSchema = 1     // 1: the automatic update check became opt-in and was switched off once

    private static let key = "settings.v1"

    /// The shortcut stored for `action`; `.unset` when it has none.
    subscript(shortcut action: ShortcutAction) -> Shortcut {
        get {
            switch action {
            case .presenting: presentingKey
            case .pause: pauseKey
            case .nextScheme: nextSchemeKey
            case .openSettings: openSettingsKey
            }
        }
        set {
            switch action {
            case .presenting: presentingKey = newValue
            case .pause: pauseKey = newValue
            case .nextScheme: nextSchemeKey = newValue
            case .openSettings: openSettingsKey = newValue
            }
        }
    }

    /// The action other than `except` that already has `shortcut`, if any. Never matches an unset one.
    func action(holding shortcut: Shortcut, except: ShortcutAction? = nil) -> ShortcutAction? {
        guard shortcut.isSet else { return nil }
        return ShortcutAction.allCases.first { $0 != except && self[shortcut: $0] == shortcut }
    }

    var currentTheme: Theme { Theme.named(theme) }

    /// The user's own schemes (made, duplicated or imported), in the order they were added.
    var ownSchemes: [ColorSchemeItem] { schemes.filter { !$0.builtin } }

    /// The palette of scheme `id` as the user has it (edited or not), falling back to the built-in one.
    func palette(for id: String) -> Palette? {
        (schemes.first { $0.id == id } ?? ColorSchemeItem.builtins.first { $0.id == id })?.palette
    }

    /// The current theme's palette for a day-cycle slot ("night"), edits included.
    func cyclePalette(_ slot: String) -> Palette {
        palette(for: currentTheme.schemeID(slot)) ?? palette(for: slot)!
    }

    /// The colour schemes in menu order: Day Cycle, the current theme's seven, then the user's own.
    var schemeOrder: [String] { ["cycle"] + currentTheme.schemeIDs + ownSchemes.map(\.id) }

    /// Picks a scheme to keep all day (or "cycle"). A built-in one also selects its theme, so Day Cycle
    /// afterwards blends the theme the user was looking at.
    mutating func pickScheme(_ id: String) {
        if let owner = Theme.owner(of: id) { theme = owner.id }
        scheme = id
    }

    /// Switches the day cycle's theme. A built-in scheme kept all day moves to the same time of day in the new
    /// theme (Dune's Golden hour becomes Ocean's); Day Cycle and the user's own schemes stay as they are.
    mutating func selectTheme(_ id: String) {
        let new = Theme.named(id)
        if let slot = Theme.slot(of: scheme) { scheme = new.schemeID(slot) }
        theme = new.id
    }

    /// The scheme after the current one in menu order, wrapping from the last back to Day Cycle.
    /// An id that is no longer in the list counts as Day Cycle, which it falls back to.
    var nextScheme: String {
        let order = schemeOrder
        let index = order.firstIndex(of: scheme) ?? 0
        return order[(index + 1) % order.count]
    }

    /// Stored values are laid over the defaults, so settings saved by an older version still load.
    /// With nothing stored (a fresh install) the place comes from the Mac's time zone.
    static func load() -> WallSettings {
        migrateFromThocWall()
        guard let data = UserDefaults.standard.data(forKey: key) else { return fresh(zone: TimeZone.current.identifier) }
        return decoded(from: data)
    }

    /// The defaults for a fresh install in `zone`. Saved settings never pass through here, so a stored
    /// blob, even an old one without a place, keeps the Brussels default rather than a guessed one.
    static func fresh(zone: String) -> WallSettings {
        var settings = WallSettings()
        let guess = ZonePlace.forZone(zone)
        settings.place = guess.place
        settings.latitude = guess.latitude
        settings.longitude = guess.longitude
        return settings
    }

    /// Lays the stored JSON over the defaults; missing or unreadable data gives the defaults.
    static func decoded(from data: Data?) -> WallSettings {
        let fallback = WallSettings()
        guard let data,
              let stored = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let defaultsData = try? JSONEncoder().encode(fallback),
              var merged = try? JSONSerialization.jsonObject(with: defaultsData) as? [String: Any]
        else { return fallback }
        merged.merge(stored) { _, new in new }
        // One-time switch-off (B-033): a blob without a schema version predates the opt-in, so the check goes off
        // once. The version is stamped here, so a later choice to turn it on is kept.
        if stored["schemaVersion"] == nil { merged["checkForUpdates"] = false; merged["schemaVersion"] = currentSchema }
        // Before schemes became a list there was one "custom" palette; keep it.
        if stored["schemes"] == nil, let old = stored["custom"] as? [String],
           var list = merged["schemes"] as? [[String: Any]] {
            list.append(["id": "custom", "name": "Custom", "colors": old, "builtin": false])
            merged["schemes"] = list
        }
        // Before the shortcut could be recorded, ⌃⌥⌘P was an on/off switch (off by default). Keep that choice:
        // on gives ⌃⌥⌘P, off or never set gives no shortcut, so nobody gets a hot key they had turned off.
        if stored["presentingKey"] == nil {
            let on = stored["presentingShortcut"] as? Bool ?? false
            let key = on ? Shortcut.presentingSuggestion : .unset
            merged["presentingKey"] = ["keyCode": key.keyCode, "modifiers": key.modifiers]
        }
        guard let mergedData = try? JSONSerialization.data(withJSONObject: merged),
              var settings = try? JSONDecoder().decode(WallSettings.self, from: mergedData)
        else { return fallback }
        // A stored list predates the themes (or a newer theme): add the built-ins it lacks, keeping the user's
        // edits and own schemes. Built-ins come first in theme order, then the user's own in their order.
        settings.schemes = ColorSchemeItem.builtins.map { b in settings.schemes.first { $0.id == b.id } ?? b }
            + settings.schemes.filter { s in !ColorSchemeItem.builtins.contains { $0.id == s.id } }
        settings.theme = Theme.named(settings.theme).id
        // The CoachSteff and House of Coaching logos are no longer built in: the neutral logo takes their place,
        // keeping where and how the user had them.
        for i in settings.logos.indices where LogoItem.retiredBuiltins.contains(settings.logos[i].path) {
            settings.logos[i].name = LogoItem.yourLogo.name
            settings.logos[i].path = LogoItem.yourLogo.path
        }
        // Motion runs from Still (0) to 500%; a hand-edited or newer value outside that is pulled in.
        settings.motion = min(max(settings.motion, 0), maxMotion)
        return settings
    }

    /// Dayshade was called THOC Wall, with its own settings and logo folder. Bring both across once.
    private static func migrateFromThocWall() {
        let d = UserDefaults.standard
        guard d.data(forKey: key) == nil,
              var data = UserDefaults(suiteName: "be.thehouseofcoaching.wall")?.data(forKey: key) else { return }
        let fm = FileManager.default
        let support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let old = support.appendingPathComponent("THOC Wall"), new = support.appendingPathComponent("Dayshade")
        if fm.fileExists(atPath: old.path) && !fm.fileExists(atPath: new.path) {
            try? fm.moveItem(at: old, to: new)
        }
        // Logo paths are stored in full, so point them at the moved folder. JSON escapes slashes.
        if var text = String(data: data, encoding: .utf8) {
            text = text.replacingOccurrences(of: "\\/THOC Wall\\/", with: "\\/Dayshade\\/")
                .replacingOccurrences(of: "/THOC Wall/", with: "/Dayshade/")
            data = Data(text.utf8)
        }
        d.set(data, forKey: key)
    }

    func save() {
        if let data = try? JSONEncoder().encode(self) { UserDefaults.standard.set(data, forKey: Self.key) }
    }
}


enum LocationMode: String, Codable, CaseIterable, Identifiable {
    case auto, manual
    var id: String { rawValue }
}

/// A 3 x 3 palette. The built-ins (seven per theme) drive the day cycle and can be edited or reset, but not deleted.
struct ColorSchemeItem: Codable, Identifiable, Equatable {
    var id: String
    var name: String
    var colors: [String]
    var builtin = false

    var palette: Palette { Palette(hexStrings: colors) }

    static let builtins = Theme.all.flatMap(\.presets).map {
        ColorSchemeItem(id: $0.id, name: $0.name, colors: $0.palette.hexStrings, builtin: true)
    }

    var original: ColorSchemeItem? { Self.builtins.first { $0.id == id } }
}

/// The shape of an exported scheme file: `{"name": "...", "colors": ["RRGGBB", ...9]}`, or a list of them.
struct SchemeFile: Codable {
    var name: String
    var colors: [String]
}
