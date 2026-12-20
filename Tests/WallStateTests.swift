import Foundation

@MainActor func wallStateTests() {
    let state = WallState()
    state.persist = false
    let cal = Calendar.current

    state.playDay()
    check(state.previewStart != nil, "playDay starts a preview")
    state.scrub(to: 6.5)
    check(state.previewStart == nil, "scrub stops the preview")
    let c = cal.dateComponents([.hour, .minute], from: state.clock(at: Date()))
    check(c.hour == 6 && c.minute == 30, "date equals the scrubbed hour")

    state.playDay()
    state.returnToNow()
    check(state.previewStart == nil && state.scrubHour == nil, "Now clears both flags")
    let now = Date()
    if state.simulatedHour == nil {
        check(abs(state.clock(at: now).timeIntervalSince(now)) < 1, "Now returns real time")
    }
}
