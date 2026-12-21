import Foundation

/// "Cycle through the day" (B-041): the pace, the clock it drives, pause, preview, the still and the load.
@MainActor func dayCycleTests() {
    // The pace: from midnight to midnight, never backwards, and progress(at:) undoes hour(at:).
    let flat = DayPace { _, _ in 1 }
    check(abs(flat.hour(at: 0.5) - 12) < 1e-9 && abs(flat.progress(at: 6) - 0.25) < 1e-9, "an even day runs at an even pace")
    let dawny = DayPace { h, _ in (5...8).contains(h) ? 10 : 1 }
    check(dawny.progress(at: 8) - dawny.progress(at: 5) > 3.0 / 24 * 2, "hours with more colour change take longer")
    check(abs(dawny.hour(at: 1.25) - dawny.hour(at: 0.25)) < 1e-9, "progress past 1 is the next day")
    var monotone = true
    for k in 0..<240 { if dawny.hour(at: Double(k + 1) / 240) < dawny.hour(at: Double(k) / 240) && k < 239 { monotone = false } }
    check(monotone, "the cycled hour never runs backwards within a day")
    var inverse = true
    for h in stride(from: 0.0, to: 24, by: 0.37) where abs(dawny.hour(at: dawny.progress(at: h)) - h) > 1e-6 { inverse = false }
    check(inverse, "progress(at:) is the inverse of hour(at:)")

    // The clock it drives.
    let state = WallState()
    state.persist = false
    state.returnToNow()
    let cal = Calendar.current
    func hour(_ d: Date) -> Double { d.timeIntervalSince(cal.startOfDay(for: d)) / 3600 }
    func hourGap(_ a: Double, _ b: Double) -> Double { let d = abs(a - b).truncatingRemainder(dividingBy: 24); return min(d, 24 - d) }
    check(!state.settings.dayCycle && state.settings.dayCycleSpeed == .quick, "the loop is off by default, 90 s when turned on")
    let t = Date()
    check(state.clock(at: t) == state.clock(at: t, realTime: true), "off: the clock is the real one")
    if state.simulatedHour == nil { check(abs(state.clock(at: t).timeIntervalSince(t)) < 1, "off: real time") }

    state.settings.dayCycle = true
    guard let t0 = state.cycleAnchor else { check(false, "turning the loop on anchors it"); return }
    let real0 = hour(state.clock(at: t0, realTime: true))
    check(hourGap(hour(state.clock(at: t0)), real0) < 0.01, "turning on starts at the real hour, no jump")
    for speed in DayCycleSpeed.allCases {
        state.settings.dayCycleSpeed = speed
        let a = state.cycleAnchor!, start = hour(state.clock(at: a))
        let half = hour(state.clock(at: a.addingTimeInterval(speed.seconds / 2)))
        let whole = hour(state.clock(at: a.addingTimeInterval(speed.seconds)))
        check(hourGap(whole, start) < 0.01, "\(speed.label): a whole day has passed after \(speed.seconds) s")
        check(hourGap(half, start) > 3, "\(speed.label): half way the hour is far from the start")
        let tiny = hour(state.clock(at: a.addingTimeInterval(speed.seconds / 1000)))
        check(hourGap(tiny, start) < 0.25, "\(speed.label): the hour moves smoothly")
        check(abs(state.clock(at: a.addingTimeInterval(speed.seconds / 2), realTime: true).timeIntervalSince(a.addingTimeInterval(speed.seconds / 2))) < 1
              || state.simulatedHour != nil, "\(speed.label): realTime ignores the loop")
    }
    // A new speed carries on from the current cycled hour.
    state.settings.dayCycleSpeed = .quick
    let beforeChange = hour(state.clock(at: Date()))
    state.settings.dayCycleSpeed = .slow
    check(hourGap(hour(state.clock(at: state.cycleAnchor!)), beforeChange) < 0.05, "changing speed keeps the hour")

    // Pause Animation holds the loop; resuming carries on.
    state.settings.dayCycleSpeed = .quick
    state.userPaused = true
    check(state.cycleAnchor == nil, "pause holds the loop")
    let held = hour(state.clock(at: Date()))
    check(hourGap(hour(state.clock(at: Date().addingTimeInterval(45))), held) < 1e-6, "paused: the cycled hour stays")
    state.userPaused = false
    check(state.cycleAnchor != nil && hourGap(hour(state.clock(at: state.cycleAnchor!)), held) < 0.01, "resume carries on")

    // Preview a Whole Day and the time slider still take over.
    state.playDay()
    let p = state.previewStart!
    let previewHour = hour(state.clock(at: p.addingTimeInterval(30)))
    check(hourGap(previewHour, hour(p) + 12) < 0.01, "Preview a Whole Day wins over the loop")
    state.scrub(to: 6.5)
    check(hourGap(hour(state.clock(at: Date())), 6.5) < 0.001, "a scrubbed hour wins over the loop")
    state.returnToNow()

    // Off returns to the real time with a short crossfade, not a jump.
    state.settings.dayCycleSpeed = .quick
    let off = Date()
    let cycledPalette = state.palette(at: off).0
    state.settings.dayCycle = false
    let justAfter = state.palette(at: off).0, later = state.palette(at: off.addingTimeInterval(2)).0
    let realPalette = state.palette(at: off.addingTimeInterval(2), realTime: true).0
    func dist(_ x: Palette, _ y: Palette) -> Double {
        zip(x.colors, y.colors).map { abs($0.L - $1.L) + abs($0.a - $1.a) + abs($0.b - $1.b) }.reduce(0, +)
    }
    check(dist(justAfter, cycledPalette) < 0.05, "turning off starts from the cycled colours")
    check(dist(later, realPalette) < 1e-9, "after the blend the colours are the real time's")
    check(abs(state.clock(at: off).timeIntervalSince(state.clock(at: off, realTime: true))) < 1e-6, "off: back on the real clock")

    // The system wallpaper still uses realTime: with the loop on, its colours are the real hour's.
    state.settings.dayCycle = true
    let later2 = state.cycleAnchor!.addingTimeInterval(40)
    let real = state.palette(at: later2, realTime: true).0
    state.settings.dayCycle = false
    check(dist(real, state.palette(at: later2.addingTimeInterval(3)).0) < 0.02 || state.simulatedHour != nil,
          "realTime colours equal the loop-off colours")

    // Saved on at launch: the loop runs from the current hour (it once sat at midnight). The settings come in
    // through the volatile argument domain, so nothing is written to disk.
    let args = UserDefaults.standard.volatileDomain(forName: UserDefaults.argumentDomain)
    var withLoop = args
    withLoop["settings.v1"] = Data(#"{"dayCycle":true}"#.utf8)
    UserDefaults.standard.setVolatileDomain(withLoop, forName: UserDefaults.argumentDomain)
    let launched = WallState()
    launched.persist = false
    UserDefaults.standard.setVolatileDomain(args, forName: UserDefaults.argumentDomain)
    check(launched.settings.dayCycle, "the saved loop loads on")
    if let la = launched.cycleAnchor {
        check(hourGap(hour(launched.clock(at: la)), hour(launched.clock(at: la, realTime: true))) < 0.01,
              "launched with the loop on: it starts at the real hour")
        check(hourGap(hour(launched.clock(at: la.addingTimeInterval(45))), hour(launched.clock(at: la))) > 3,
              "launched with the loop on: it runs")
    } else { check(false, "launched with the loop on: it has an anchor") }

    // Older settings load with the loop off.
    let old = WallSettings.decoded(from: Data(#"{"motion":2,"schemaVersion":1}"#.utf8))
    check(!old.dayCycle && old.dayCycleSpeed == .quick && old.motion == 2, "a blob without the option loads with it off")
    let saved = WallSettings.decoded(from: Data(#"{"dayCycle":true,"dayCycleSpeed":"calm"}"#.utf8))
    check(saved.dayCycle && saved.dayCycleSpeed == .calm, "a saved loop and speed load back")
}
