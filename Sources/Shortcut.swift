import AppKit
import Carbon.HIToolbox

/// A keyboard shortcut for a system-wide hot key: a virtual key code and Carbon modifier flags, as
/// `RegisterEventHotKey` takes them. `unset` (no modifiers) means the action has no shortcut.
/// Shared by every recordable action (B-037 adds more), each with its own Carbon hot key id.
struct Shortcut: Codable, Equatable {
    var keyCode: UInt32
    var modifiers: UInt32            // Carbon: cmdKey, shiftKey, optionKey, controlKey

    static let unset = Shortcut(keyCode: 0, modifiers: 0)
    /// ⌃⌥⌘P: what the old on/off switch for *Hide desktop icons* registered, and the hint under its recorder.
    static let presentingSuggestion = Shortcut(keyCode: UInt32(kVK_ANSI_P),
                                            modifiers: UInt32(controlKey | optionKey | cmdKey))

    var isSet: Bool { modifiers != 0 }

    /// From a key-down event's key code and Cocoa modifier flags.
    init(keyCode: UInt32, flags: NSEvent.ModifierFlags) {
        var m = 0
        if flags.contains(.control) { m |= controlKey }
        if flags.contains(.option) { m |= optionKey }
        if flags.contains(.shift) { m |= shiftKey }
        if flags.contains(.command) { m |= cmdKey }
        self.init(keyCode: keyCode, modifiers: UInt32(m))
    }

    init(keyCode: UInt32, modifiers: UInt32) {
        self.keyCode = keyCode
        self.modifiers = modifiers
    }

    var flags: NSEvent.ModifierFlags {
        var f: NSEvent.ModifierFlags = []
        if modifiers & UInt32(controlKey) != 0 { f.insert(.control) }
        if modifiers & UInt32(optionKey) != 0 { f.insert(.option) }
        if modifiers & UInt32(shiftKey) != 0 { f.insert(.shift) }
        if modifiers & UInt32(cmdKey) != 0 { f.insert(.command) }
        return f
    }

    /// The modifiers in the order macOS menus show them: ⌃⌥⇧⌘.
    var modifierSymbols: String {
        [(controlKey, "⌃"), (optionKey, "⌥"), (shiftKey, "⇧"), (cmdKey, "⌘")]
            .filter { modifiers & UInt32($0.0) != 0 }.map(\.1).joined()
    }

    /// The key's name: named keys from `Shortcut.named`, character keys from `layout` (the current keyboard
    /// layout in the app, so an AZERTY Mac shows Q where a US one shows A), else the US ANSI table.
    func keyName(layout: (UInt32) -> String? = Shortcut.layoutCharacter) -> String {
        if let named = Self.named[keyCode] { return named.name }
        if let c = layout(keyCode), !c.isEmpty, !c.unicodeScalars.contains(where: { $0.value < 0x20 }) {
            return c.uppercased()
        }
        return Self.ansi[keyCode].map { $0.uppercased() } ?? "Key \(keyCode)"
    }

    /// What the menu and the recorder show, e.g. "⌃⌥⌘P"; empty when unset.
    func display(layout: (UInt32) -> String? = Shortcut.layoutCharacter) -> String {
        isSet ? modifierSymbols + keyName(layout: layout) : ""
    }

    /// The string an `NSMenuItem.keyEquivalent` takes; use with `flags` as its modifier mask.
    func menuKeyEquivalent(layout: (UInt32) -> String? = Shortcut.layoutCharacter) -> String {
        guard isSet else { return "" }
        if let named = Self.named[keyCode] { return named.menu }
        if let c = layout(keyCode), c.count == 1, !c.unicodeScalars.contains(where: { $0.value < 0x20 }) {
            return c.lowercased()
        }
        return Self.ansi[keyCode] ?? ""
    }

    // MARK: Validation

    enum Problem: Equatable {
        case needsModifier           // no ⌘, ⌃ or ⌥: would fire while typing
        case inUse                   // eventHotKeyExistsErr: another app or macOS holds it
        case refused(OSStatus)       // eventHotKeyInvalidErr or any other error

        func message(for shortcut: String) -> String {
            switch self {
            case .needsModifier: "Use ⌘, ⌃ or ⌥ in a shortcut, so it doesn't fire while you type."
            case .inUse: "\(shortcut) is already used by another app or by macOS. Choose another combination."
            case .refused(let status): "macOS refused \(shortcut) (error \(status)). Choose another combination."
            }
        }
    }

    /// Checked before registering: at least one of ⌘, ⌃ or ⌥ (⇧ alone is not enough).
    var problem: Problem? {
        modifiers & UInt32(cmdKey | controlKey | optionKey) == 0 ? .needsModifier : nil
    }

    /// The problem behind a `RegisterEventHotKey` result, nil for `noErr`.
    static func problem(status: OSStatus) -> Problem? {
        switch Int(status) {
        case Int(noErr): nil
        case eventHotKeyExistsErr: .inUse
        default: .refused(status)
        }
    }

    /// Key codes the recorder never takes as a shortcut: Esc cancels recording.
    static let escape = UInt32(kVK_Escape)

    // MARK: Key names

    /// Keys whose name doesn't depend on the keyboard layout, with their menu key equivalent.
    static let named: [UInt32: (name: String, menu: String)] = {
        func fn(_ c: Int) -> String { String(UnicodeScalar(UInt16(c)).map(Character.init) ?? " ") }
        var t: [UInt32: (name: String, menu: String)] = [
            UInt32(kVK_Return): ("↩", "\r"), UInt32(kVK_Tab): ("⇥", "\t"), UInt32(kVK_Space): ("Space", " "),
            UInt32(kVK_Delete): ("⌫", "\u{8}"), UInt32(kVK_ForwardDelete): ("⌦", "\u{7F}"),
            UInt32(kVK_Escape): ("⎋", "\u{1B}"), UInt32(kVK_ANSI_KeypadEnter): ("⌤", "\u{3}"),
            UInt32(kVK_LeftArrow): ("←", fn(NSLeftArrowFunctionKey)), UInt32(kVK_RightArrow): ("→", fn(NSRightArrowFunctionKey)),
            UInt32(kVK_UpArrow): ("↑", fn(NSUpArrowFunctionKey)), UInt32(kVK_DownArrow): ("↓", fn(NSDownArrowFunctionKey)),
            UInt32(kVK_Home): ("↖", fn(NSHomeFunctionKey)), UInt32(kVK_End): ("↘", fn(NSEndFunctionKey)),
            UInt32(kVK_PageUp): ("⇞", fn(NSPageUpFunctionKey)), UInt32(kVK_PageDown): ("⇟", fn(NSPageDownFunctionKey)),
        ]
        let fKeys = [kVK_F1, kVK_F2, kVK_F3, kVK_F4, kVK_F5, kVK_F6, kVK_F7, kVK_F8, kVK_F9, kVK_F10,
                     kVK_F11, kVK_F12, kVK_F13, kVK_F14, kVK_F15, kVK_F16, kVK_F17, kVK_F18, kVK_F19, kVK_F20]
        for (i, code) in fKeys.enumerated() { t[UInt32(code)] = ("F\(i + 1)", fn(NSF1FunctionKey + i)) }
        return t
    }()

    /// Character keys on a US ANSI keyboard, the fallback when the layout gives nothing.
    static let ansi: [UInt32: String] = {
        let keys: [(Int, String)] = [
            (kVK_ANSI_A, "a"), (kVK_ANSI_B, "b"), (kVK_ANSI_C, "c"), (kVK_ANSI_D, "d"), (kVK_ANSI_E, "e"),
            (kVK_ANSI_F, "f"), (kVK_ANSI_G, "g"), (kVK_ANSI_H, "h"), (kVK_ANSI_I, "i"), (kVK_ANSI_J, "j"),
            (kVK_ANSI_K, "k"), (kVK_ANSI_L, "l"), (kVK_ANSI_M, "m"), (kVK_ANSI_N, "n"), (kVK_ANSI_O, "o"),
            (kVK_ANSI_P, "p"), (kVK_ANSI_Q, "q"), (kVK_ANSI_R, "r"), (kVK_ANSI_S, "s"), (kVK_ANSI_T, "t"),
            (kVK_ANSI_U, "u"), (kVK_ANSI_V, "v"), (kVK_ANSI_W, "w"), (kVK_ANSI_X, "x"), (kVK_ANSI_Y, "y"),
            (kVK_ANSI_Z, "z"), (kVK_ANSI_0, "0"), (kVK_ANSI_1, "1"), (kVK_ANSI_2, "2"), (kVK_ANSI_3, "3"),
            (kVK_ANSI_4, "4"), (kVK_ANSI_5, "5"), (kVK_ANSI_6, "6"), (kVK_ANSI_7, "7"), (kVK_ANSI_8, "8"),
            (kVK_ANSI_9, "9"), (kVK_ANSI_Minus, "-"), (kVK_ANSI_Equal, "="), (kVK_ANSI_LeftBracket, "["),
            (kVK_ANSI_RightBracket, "]"), (kVK_ANSI_Backslash, "\\"), (kVK_ANSI_Semicolon, ";"),
            (kVK_ANSI_Quote, "'"), (kVK_ANSI_Comma, ","), (kVK_ANSI_Period, "."), (kVK_ANSI_Slash, "/"),
            (kVK_ANSI_Grave, "`"),
        ]
        return Dictionary(uniqueKeysWithValues: keys.map { (UInt32($0.0), $0.1) })
    }()

    /// The character a key types without modifiers in the current keyboard layout, if any.
    static func layoutCharacter(_ keyCode: UInt32) -> String? {
        guard let source = TISCopyCurrentKeyboardLayoutInputSource()?.takeRetainedValue(),
              let raw = TISGetInputSourceProperty(source, kTISPropertyUnicodeKeyLayoutData) else { return nil }
        let data = Unmanaged<CFData>.fromOpaque(raw).takeUnretainedValue() as Data
        var dead: UInt32 = 0
        var chars = [UniChar](repeating: 0, count: 4)
        var length = 0
        let status = data.withUnsafeBytes { bytes -> OSStatus in
            guard let layout = bytes.bindMemory(to: UCKeyboardLayout.self).baseAddress else { return -1 }
            return UCKeyTranslate(layout, UInt16(keyCode), UInt16(kUCKeyActionDisplay), 0, UInt32(LMGetKbdType()),
                                  OptionBits(kUCKeyTranslateNoDeadKeysBit), &dead, chars.count, &length, &chars)
        }
        guard status == noErr, length > 0 else { return nil }
        return String(utf16CodeUnits: chars, count: length)
    }
}

/// The actions that can have a recorded system-wide shortcut, in the order Settings lists them. Each has its own
/// Carbon hot key id; `presenting` keeps id 1 from before B-037.
enum ShortcutAction: String, CaseIterable, Identifiable {
    case presenting, pause, nextScheme, openSettings
    var id: String { rawValue }

    var hotKeyID: UInt32 {
        switch self {
        case .presenting: 1
        case .pause: 2
        case .nextScheme: 3
        case .openSettings: 4
        }
    }

    /// The name Settings shows beside the recorder, and the one a duplicate message names.
    var title: String {
        switch self {
        case .presenting: "Hide desktop icons"
        case .pause: "Pause animation"
        case .nextScheme: "Next colour scheme"
        case .openSettings: "Open Settings"
        }
    }

    /// Only *Hide desktop icons* has a hint: it used to be the fixed ⌃⌥⌘P switch.
    var suggestion: Shortcut? { self == .presenting ? .presentingSuggestion : nil }

    /// What Settings says when `shortcut` is recorded for one action while `self` already has it.
    func duplicateMessage(for shortcut: String) -> String {
        "\(shortcut) is already the shortcut for \(title). Clear it there first, or choose another combination."
    }
}
