import AppKit
import Carbon.HIToolbox

@MainActor func shortcutTests() {
    let us: (UInt32) -> String? = { Shortcut.ansi[$0] }
    let azerty: (UInt32) -> String? = { $0 == UInt32(kVK_ANSI_A) ? "q" : $0 == UInt32(kVK_ANSI_Q) ? "a" : Shortcut.ansi[$0] }
    let p = Shortcut.presentingSuggestion

    // Encoding: Carbon key code and modifiers, from Cocoa flags and back.
    check(p.keyCode == UInt32(kVK_ANSI_P) && p.modifiers == UInt32(controlKey | optionKey | cmdKey), "suggestion is ⌃⌥⌘P")
    let fromEvent = Shortcut(keyCode: UInt32(kVK_ANSI_P), flags: [.control, .option, .command])
    check(fromEvent == p, "Cocoa flags map to Carbon modifiers")
    check(fromEvent.flags == [.control, .option, .command], "Carbon modifiers map back to Cocoa flags")
    check(Shortcut(keyCode: 1, flags: [.shift, .command, .capsLock, .function]).modifiers == UInt32(shiftKey | cmdKey),
          "caps lock and fn are not part of a shortcut")
    check(!Shortcut.unset.isSet && p.isSet, "unset has no modifiers")
    if let data = try? JSONEncoder().encode(p), let back = try? JSONDecoder().decode(Shortcut.self, from: data) {
        check(back == p, "a shortcut round-trips through JSON")
    } else { check(false, "a shortcut encodes") }

    // Display string and menu key equivalent.
    check(p.display(layout: us) == "⌃⌥⌘P", "suggestion shows as ⌃⌥⌘P")
    let all = Shortcut(keyCode: UInt32(kVK_ANSI_K), flags: [.command, .shift, .option, .control])
    check(all.display(layout: us) == "⌃⌥⇧⌘K", "modifiers in menu order ⌃⌥⇧⌘")
    check(Shortcut(keyCode: UInt32(kVK_F5), flags: [.option]).display(layout: us) == "⌥F5", "function keys by name")
    check(Shortcut(keyCode: UInt32(kVK_Space), flags: [.control]).display(layout: us) == "⌃Space", "space by name")
    check(Shortcut(keyCode: UInt32(kVK_LeftArrow), flags: [.command]).display(layout: us) == "⌘←", "arrows as arrows")
    let a = Shortcut(keyCode: UInt32(kVK_ANSI_A), flags: [.command, .option])
    check(a.display(layout: us) == "⌥⌘A" && a.display(layout: azerty) == "⌥⌘Q", "character keys follow the layout")
    check(a.display(layout: { _ in nil }) == "⌥⌘A", "no layout falls back to US")
    check(Shortcut.unset.display(layout: us) == "" && Shortcut.unset.menuKeyEquivalent(layout: us) == "",
          "unset shows nothing")
    check(p.menuKeyEquivalent(layout: us) == "p", "menu takes the lower-case character")
    check(a.menuKeyEquivalent(layout: azerty) == "q", "menu character follows the layout")
    check(Shortcut(keyCode: UInt32(kVK_F1), flags: [.command]).menuKeyEquivalent(layout: us)
          == String(UnicodeScalar(UInt16(NSF1FunctionKey))!), "menu takes the function-key character")

    // Validation.
    check(p.problem == nil, "⌃⌥⌘P is valid")
    for flags: NSEvent.ModifierFlags in [[], [.shift]] {
        check(Shortcut(keyCode: UInt32(kVK_ANSI_P), flags: flags).problem == .needsModifier, "\(flags) alone is rejected")
    }
    for flags: NSEvent.ModifierFlags in [[.command], [.control], [.option], [.shift, .option]] {
        check(Shortcut(keyCode: UInt32(kVK_ANSI_P), flags: flags).problem == nil, "\(flags) is enough")
    }
    check(Shortcut.problem(status: noErr) == nil, "noErr is no problem")
    check(Shortcut.problem(status: OSStatus(eventHotKeyExistsErr)) == .inUse, "exists means in use")
    check(Shortcut.problem(status: OSStatus(eventHotKeyInvalidErr)) == .refused(OSStatus(eventHotKeyInvalidErr)),
          "invalid is refused")
    check(Shortcut.Problem.inUse.message(for: "⌃⌥⌘P").contains("⌃⌥⌘P"), "the message names the shortcut")

    // Loading: before this version ⌃⌥⌘P was an on/off switch, off by default; that choice is kept.
    func load(_ json: String) -> Shortcut { WallSettings.decoded(from: Data(json.utf8)).presentingKey }
    check(WallSettings().presentingKey == .unset, "a fresh install has no shortcut (opt-in, as before)")
    check(WallSettings.fresh(zone: "Europe/Brussels").presentingKey == .unset, "first launch registers nothing")
    check(load(#"{"presentingShortcut": true}"#) == p, "old settings with the switch on load as ⌃⌥⌘P")
    check(load(#"{"presentingShortcut": false}"#) == .unset, "old settings with the switch off load without one")
    check(load(#"{"place": "Gent"}"#) == .unset, "settings older than the switch load without one")
    var saved = WallSettings(); saved.presentingKey = .unset
    check(WallSettings.decoded(from: try? JSONEncoder().encode(saved)).presentingKey == .unset, "a cleared shortcut stays cleared")
    saved.presentingKey = a
    check(WallSettings.decoded(from: try? JSONEncoder().encode(saved)).presentingKey == a, "a recorded shortcut is kept")
    check(load(#"{"presentingShortcut": true, "presentingKey": {"keyCode": 0, "modifiers": 0}}"#) == .unset,
          "the new key wins over the old switch")

    // Recording through WallState: rejected combinations leave the old one in place with a message.
    let state = WallState()
    state.persist = false
    state.settings.presentingKey = p
    var status = noErr
    var asked: [Shortcut] = []
    state.registerPresentingKey = { asked.append($0); return status }
    check(!state.recordPresentingKey(Shortcut(keyCode: UInt32(kVK_ANSI_P), flags: [.shift])), "shift-only is refused")
    check(state.settings.presentingKey == p && asked.isEmpty && state.shortcutMessage != nil,
          "shift-only keeps the old one and is never registered")
    status = OSStatus(eventHotKeyExistsErr)
    check(!state.recordPresentingKey(a), "a combination in use is refused")
    check(state.settings.presentingKey == p && state.shortcutMessage?.contains("already used") == true,
          "in use keeps the old one, with a message")
    status = noErr
    check(state.recordPresentingKey(a) && state.settings.presentingKey == a && state.shortcutMessage == nil,
          "a free combination is taken")
    state.clearPresentingKey()
    check(state.settings.presentingKey == .unset, "clear leaves it unset")
}
