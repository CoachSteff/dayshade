import Foundation

@MainActor func themeTests() {
    // The theme list: eight themes, seven schemes each, every id distinct (B-043).
    let names = Theme.all.map(\.name)
    check(names == ["Classic", "Dune", "Monochrome", "Ocean", "Forest", "Mountain", "Sunflower", "Greenfield"],
          "eight themes in order, got \(names)")
    check(Theme.all.allSatisfy { $0.presets.count == 7 && $0.presets.allSatisfy { $0.palette.colors.count == 9 } },
          "each theme has seven 3x3 schemes")
    let ids = Theme.all.flatMap(\.schemeIDs)
    check(ids.count == 56 && Set(ids).count == 56, "56 distinct scheme ids")
    check(Set(Theme.all.map(\.id)).count == 8, "distinct theme ids")
    check(Theme.classic.schemeIDs == Theme.slots, "Classic keeps the original scheme ids")
    check(ColorSchemeItem.builtins.map(\.id) == ids && ColorSchemeItem.builtins.allSatisfy(\.builtin),
          "the built-in schemes are every theme's seven")
    for theme in Theme.all {
        check(Theme.slots.allSatisfy { theme.schemeIDs.contains(theme.schemeID($0)) }, "\(theme.id) has every slot")
        check(theme.presets.map(\.name) == Theme.slotNames, "\(theme.id) names its schemes by time of day")
    }
    check(Theme.slot(of: "dune.golden") == "golden" && Theme.slot(of: "golden") == "golden"
          && Theme.slot(of: "mine") == nil && Theme.slot(of: "x.golden") == nil, "slot of a scheme id")
    check(Theme.named("nope").id == "classic", "an unknown theme is Classic")

    // Calm enough for behind windows and the logo: no scheme centre goes near black, none clips to pure white,
    // and each theme's night is darker than its midday, so the cycle still shades with the sun.
    for theme in Theme.all {
        let centres = theme.presets.map { $0.palette.colors[4].L }
        // Classic peaks at 0.88 behind the logo and 0.81 over the screen; the themes keep to that.
        check(centres.allSatisfy { $0 > 0.45 && $0 < 0.885 }, "\(theme.id) centres stay mid to light: \(centres)")
        let means = theme.presets.map { $0.palette.colors.map(\.L).reduce(0, +) / 9 }
        check(means.allSatisfy { $0 < 0.815 }, "\(theme.id) schemes are no paler than Classic's: \(means)")
        let mean = { (slot: String) in
            theme.presets.first { $0.id == theme.schemeID(slot) }!.palette.colors.map(\.L).reduce(0, +) / 9
        }
        check(mean("night") + 0.1 < mean("midday"), "\(theme.id) night is darker than midday")
        check(mean("dusk") < mean("midday"), "\(theme.id) dusk is darker than midday")
    }

    // The sun moves each theme through its own schemes.
    let s0 = WallSettings()
    for theme in Theme.all {
        var s = s0
        s.selectTheme(theme.id)
        let noon = paletteForSun(SunPosition(elevation: 60, rising: false, maxElevation: 62), s.cyclePalette).0
        let midnight = paletteForSun(SunPosition(elevation: -30, rising: false, maxElevation: 62), s.cyclePalette).0
        check(noon.hexStrings == theme.presets[2].palette.hexStrings, "\(theme.id) noon is its Midday")
        check(midnight.hexStrings == theme.presets[6].palette.hexStrings, "\(theme.id) midnight is its Night")
    }

    // Monochrome stays grey: its colours and their dark-mode deepening have chroma about 0.
    let mono = Theme.named("monochrome")
    let monoLabs = mono.presets.flatMap(\.palette.colors)
    func chroma(_ l: Lab) -> Double { (l.a * l.a + l.b * l.b).squareRoot() }
    check(monoLabs.allSatisfy { chroma($0) < 1e-4 }, "Monochrome colours are neutral")
    for night in [0.0, 0.5, 1.0] {
        let deep = monoLabs.map { $0.deepened(night: night, natural: mono.naturalNight) }
        check(deep.allSatisfy { chroma($0) < 1e-4 }, "Monochrome deepened at night \(night) has no tint")
        let rgb = deep.map(\.rgb)
        check(rgb.allSatisfy { abs($0.r - $0.g) < 0.003 && abs($0.g - $0.b) < 0.003 }, "Monochrome deepened stays R = G = B")
        let classic = monoLabs.map { $0.deepened(night: night) }
        check(classic.allSatisfy { chroma($0) < 1e-4 }, "the Classic deepening also leaves a grey grey")
    }
    // Every other theme deepens to a darker colour than it starts from; natural keeps the hue.
    let sea = RGB(hex: 0x2290C8).lab, deepSea = sea.deepened(night: 0.5, natural: true)
    check(deepSea.L < sea.L && abs(atan2(deepSea.b, deepSea.a) - atan2(sea.b, sea.a)) < 1e-6,
          "natural deepening darkens a blue and keeps its hue")
    func hue(_ l: Lab) -> Double { (atan2(l.b, l.a) * 180 / .pi + 360).truncatingRemainder(dividingBy: 360) }
    let sand = RGB(hex: 0xF0BF84).lab, deepSand = sand.deepened(night: 0.5, natural: true)
    check(hue(sand) > 50 && hue(deepSand) < 50 && deepSand.L < sand.L, "dark ochre turns copper, not olive-brown")
    check(Theme.all.filter { !$0.naturalNight }.map(\.id) == ["classic"], "only Classic uses the jewel shift")

    // Each theme stays recognisable after dark (B-045): the mean colour of every theme's Night scheme, as shown
    // in light mode and deepened for dark mode at full night, is a clear OKLab distance from every other theme's.
    // Before B-045 the nights converged on blue-violet (closest pair 0.024 light, 0.016 dark).
    func meanLab(_ labs: [Lab]) -> Lab {
        Lab(L: labs.map(\.L).reduce(0, +) / 9, a: labs.map(\.a).reduce(0, +) / 9, b: labs.map(\.b).reduce(0, +) / 9)
    }
    func distance(_ x: Lab, _ y: Lab) -> Double {
        ((x.L - y.L) * (x.L - y.L) + (x.a - y.a) * (x.a - y.a) + (x.b - y.b) * (x.b - y.b)).squareRoot()
    }
    let nights = Theme.all.map { theme -> (id: String, light: Lab, dark: Lab) in
        let night = theme.presets[6].palette.colors
        return (theme.id, meanLab(night), meanLab(night.map { $0.deepened(night: 1, natural: theme.naturalNight) }))
    }
    for (i, x) in nights.enumerated() {
        for y in nights[(i + 1)...] {
            let light = distance(x.light, y.light), dark = distance(x.dark, y.dark)
            check(light >= 0.06, "\(x.id) and \(y.id) nights differ in light mode: \(light)")
            check(dark >= 0.05, "\(x.id) and \(y.id) nights differ in dark mode: \(dark)")
        }
    }
    let monoNight = nights.first { $0.id == "monochrome" }!
    check(chroma(monoNight.light) < 1e-4 && chroma(monoNight.dark) < 1e-4, "Monochrome's night stays grey")

    // Picking: a built-in scheme selects its theme; switching theme keeps the time of day of a kept scheme.
    var pick = WallSettings()
    pick.pickScheme("ocean.dusk")
    check(pick.theme == "ocean" && pick.scheme == "ocean.dusk", "a theme's scheme selects the theme")
    pick.selectTheme("forest")
    check(pick.theme == "forest" && pick.scheme == "forest.dusk", "switching theme keeps the time of day")
    pick.selectTheme("classic")
    check(pick.scheme == "dusk", "back to Classic's own Dusk")
    pick.scheme = "cycle"
    pick.selectTheme("dune")
    check(pick.scheme == "cycle" && pick.theme == "dune", "Day Cycle stays Day Cycle in the new theme")
    pick.schemes.append(ColorSchemeItem(id: "mine", name: "Mine", colors: pick.schemes[0].colors))
    pick.pickScheme("mine")
    check(pick.theme == "dune" && pick.scheme == "mine", "an own scheme keeps the theme")
    pick.selectTheme("monochrome")
    check(pick.scheme == "mine", "an own scheme stays selected across themes")
    check(pick.schemeOrder == ["cycle"] + mono.schemeIDs + ["mine"], "order: Day Cycle, theme's seven, own")
    var walk = pick
    walk.scheme = "cycle"
    var seen: [String] = []
    for _ in 0..<9 { seen.append(walk.scheme); walk.scheme = walk.nextScheme }
    check(seen == walk.schemeOrder && walk.scheme == "cycle", "Next Colour Scheme walks the theme's schemes and wraps")

    // Loading: an older blob has no theme and only Classic's seven, maybe edited, plus schemes of its own.
    var edited = ColorSchemeItem.builtins[0]
    edited.colors[0] = "123456"
    let own = ColorSchemeItem(id: "own-1", name: "Sea", colors: Array(repeating: "00CABF", count: 9))
    var old = try! JSONSerialization.jsonObject(with: JSONEncoder().encode(WallSettings())) as! [String: Any]
    old.removeValue(forKey: "theme")
    let classicList = [edited] + Array(ColorSchemeItem.builtins[1..<7]) + [own]
    old["schemes"] = try! JSONSerialization.jsonObject(with: JSONEncoder().encode(classicList))
    old["scheme"] = "own-1"
    let loaded = WallSettings.decoded(from: try! JSONSerialization.data(withJSONObject: old))
    check(loaded.theme == "classic", "an older blob loads as Classic")
    check(loaded.scheme == "own-1", "the kept scheme survives")
    check(loaded.schemes.first { $0.id == "dawn" }?.colors[0] == "123456", "an edited built-in keeps its edit")
    check(loaded.ownSchemes == [own], "own schemes are kept")
    check(loaded.schemes.count == 57 && Set(loaded.schemes.map(\.id)).count == 57, "the new themes' schemes are added")
    check(loaded.schemes.map(\.id) == ids + ["own-1"], "built-ins in theme order, own schemes after")
    check(loaded.cyclePalette("dawn").hexStrings[0] == "123456", "the cycle uses the edited Dawn")

    // The legacy single "custom" palette still arrives, now next to every theme.
    let legacy = WallSettings.decoded(from: Data(#"{"custom": ["111111","222222","333333","444444","555555","666666","777777","888888","999999"]}"#.utf8))
    check(legacy.theme == "classic" && legacy.ownSchemes.map(\.id) == ["custom"] && legacy.schemes.count == 57,
          "a pre-list blob keeps its custom palette")

    // A saved theme round-trips; an unknown one (a newer version's theme) loads as Classic.
    var saved = WallSettings()
    saved.selectTheme("mountain")
    check(WallSettings.decoded(from: try? JSONEncoder().encode(saved)).theme == "mountain", "a saved theme is kept")
    check(WallSettings.decoded(from: Data(#"{"theme": "lava"}"#.utf8)).theme == "classic", "an unknown theme loads as Classic")
}
