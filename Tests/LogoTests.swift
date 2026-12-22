import AppKit

@MainActor func logoTests() {
    let neutral = LogoItem.yourLogo

    check(WallSettings().logos.map(\.path) == ["builtin:yourlogo"], "the neutral logo is the one default logo")
    check(WallSettings.decoded(from: nil).logos.map(\.path) == [neutral.path], "nothing stored gives the neutral logo")

    // Saved settings that use a retired built-in load as the neutral logo, where and how the user had it.
    var old = WallSettings()
    old.logos = [
        LogoItem(name: "CoachSteff", path: "builtin:coachsteff", rect: .cells(1, 2, 3, 4), opacity: 0.5, tint: .black),
        LogoItem(name: "The House of Coaching", path: "builtin:thoc", rect: .cells(5, 6, 7, 2), enabled: false),
        LogoItem(name: "Mine", path: "/tmp/mine.png", rect: .cells(19, 13, 4, 2)),
    ]
    let loaded = WallSettings.decoded(from: try? JSONEncoder().encode(old)).logos
    check(loaded.count == 3, "no logo is added or dropped")
    if loaded.count == 3 {
        for i in 0..<2 {
            var expected = old.logos[i]
            expected.name = neutral.name
            expected.path = neutral.path
            check(loaded[i] == expected, "\(old.logos[i].path) loads as the neutral logo, same rect and look")
        }
        check(loaded[2] == old.logos[2], "a user's own logo is left alone")
    }
}
