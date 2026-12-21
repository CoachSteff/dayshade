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

    // Storage of the other actions (B-037): opt-in, kept through a save, and absent from every older blob.
    let others: [ShortcutAction] = [.pause, .nextScheme, .openSettings]
    check(ShortcutAction.allCases.map(\.hotKeyID) == [1, 2, 3, 4], "one Carbon id per action; Hide desktop icons keeps 1")
    check(others.allSatisfy { WallSettings()[shortcut: $0] == .unset }, "a fresh install has none of the new shortcuts")
    check(others.allSatisfy { WallSettings.fresh(zone: "America/New_York")[shortcut: $0] == .unset }, "first launch registers none")
    for json in [#"{"place": "Gent"}"#, #"{"presentingShortcut": true}"#,
                 #"{"presentingKey": {"keyCode": 35, "modifiers": 6400}, "schemaVersion": 1}"#] {
        let old = WallSettings.decoded(from: Data(json.utf8))
        check(others.allSatisfy { old[shortcut: $0] == .unset }, "older settings load without the new shortcuts: \(json)")
    }
    check(load(#"{"presentingKey": {"keyCode": 35, "modifiers": 6400}, "schemaVersion": 1}"#) == p,
          "settings saved by B-036 keep their Hide desktop icons shortcut")
    var four = WallSettings()
    let keys = [p, a, Shortcut(keyCode: UInt32(kVK_ANSI_N), flags: [.control, .option]),
                Shortcut(keyCode: UInt32(kVK_ANSI_Comma), flags: [.control, .option])]
    for (action, key) in zip(ShortcutAction.allCases, keys) { four[shortcut: action] = key }
    check(four.presentingKey == p && four.pauseKey == a && four.nextSchemeKey == keys[2] && four.openSettingsKey == keys[3],
          "each action has its own field")
    let reloaded = WallSettings.decoded(from: try? JSONEncoder().encode(four))
    check(ShortcutAction.allCases.map { reloaded[shortcut: $0] } == keys, "all four survive a save and load")
    check(four.action(holding: a) == .pause && four.action(holding: a, except: .pause) == nil
          && four.action(holding: .unset) == nil, "finds the action holding a combination")

    // Next colour scheme: Day Cycle, then each scheme in menu order, then back to Day Cycle.
    var order = WallSettings()
    let ids = ["cycle"] + order.schemes.map(\.id)
    check(order.schemeOrder == ids && ids.count > 2, "menu order is Day Cycle, then the schemes")
    var seen: [String] = []
    for _ in ids { seen.append(order.scheme); order.scheme = order.nextScheme }
    check(seen == ids && order.scheme == "cycle", "steps through every scheme in order and wraps to Day Cycle")
    order.scheme = "deleted-scheme"
    check(order.nextScheme == ids[1], "an unknown scheme counts as Day Cycle")
    order.schemes.append(ColorSchemeItem(id: "mine", name: "Mine", colors: order.schemes[0].colors))
    order.scheme = order.schemes[order.schemes.count - 2].id
    check(order.nextScheme == "mine", "a scheme of your own comes after the built-ins")
    order.scheme = "mine"
    check(order.nextScheme == "cycle", "after the last scheme comes Day Cycle")

    // Recording through WallState: rejected combinations leave the old one in place with a message.
    let state = WallState()
    state.persist = false
    state.settings.presentingKey = p
    var status = noErr
    var asked: [(ShortcutAction, Shortcut)] = []
    state.registerShortcut = { asked.append(($0, $1)); return status }
    check(!state.recordShortcut(Shortcut(keyCode: UInt32(kVK_ANSI_P), flags: [.shift]), for: .presenting), "shift-only is refused")
    check(state.settings.presentingKey == p && asked.isEmpty && state.shortcutMessage(for: .presenting) != nil,
          "shift-only keeps the old one and is never registered")
    status = OSStatus(eventHotKeyExistsErr)
    check(!state.recordShortcut(a, for: .presenting), "a combination in use is refused")
    check(state.settings.presentingKey == p && state.shortcutMessage(for: .presenting)?.contains("already used") == true,
          "in use keeps the old one, with a message")
    status = noErr
    check(state.recordShortcut(a, for: .presenting) && state.settings.presentingKey == a
          && state.shortcutMessage(for: .presenting) == nil, "a free combination is taken")
    check(asked.last.map { $0.0 == .presenting && $0.1 == a } == true, "registered under its own action")
    state.clearShortcut(for: .presenting)
    check(state.settings.presentingKey == .unset, "clear leaves it unset")

    // The duplicate check: a combination another action has is refused, names that action, and changes nothing.
    state.settings.presentingKey = p
    state.settings.pauseKey = a
    asked = []
    let before = state.settings
    check(!state.recordShortcut(p, for: .nextScheme), "a combination another action has is refused")
    check(state.settings == before && asked.isEmpty, "nothing changes and nothing is registered")
    check(state.shortcutMessage(for: .nextScheme)?.contains("Hide desktop icons") == true
          && state.shortcutMessage(for: .nextScheme)?.contains("⌃⌥⌘P") == true, "the message names the action that has it")
    check(state.shortcutMessage(for: .presenting) == nil, "the action that has it shows no message")
    check(state.recordShortcut(a, for: .pause) && state.settings.pauseKey == a, "an action may record its own combination again")
    state.clearShortcut(for: .presenting)
    check(state.recordShortcut(p, for: .nextScheme) && state.settings.nextSchemeKey == p && state.shortcutMessage(for: .nextScheme) == nil,
          "once cleared there, it can be given to another action")
    check(state.settings.pauseKey == a && state.settings.presentingKey == .unset, "clearing one leaves the others")

    // What the app registers: each action its own, none while recording, never a saved duplicate twice.
    state.settings.openSettingsKey = p                       // hand-edited: same as Next colour scheme
    let wanted = state.shortcutsToRegister()
    check(wanted.map(\.0) == ShortcutAction.allCases, "one entry per action")
    check(wanted.map(\.1) == [.unset, a, p, .unset], "a saved duplicate is registered once, for the first action")
    check(state.shortcutMessage(for: .openSettings)?.contains("Next colour scheme") == true, "and the later one says why")
    state.recordingShortcut = .pause
    check(state.shortcutsToRegister().allSatisfy { !$0.1.isSet }, "nothing is registered while Settings records")
    state.recordingShortcut = nil
    state.clearShortcut(for: .openSettings)
    check(state.shortcutMessage(for: .openSettings) == nil, "the message goes once the duplicate is cleared")

    // Next colour scheme through WallState.
    state.settings.scheme = "cycle"
    state.nextScheme()
    check(state.settings.scheme == state.settings.schemes[0].id, "Next colour scheme moves on from Day Cycle")
}
