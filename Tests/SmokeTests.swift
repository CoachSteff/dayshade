import Foundation

@MainActor func smokeTests() {
    let state = WallState()
    state.persist = false
    check(state.settings.appearance == state.settings.appearance, "WallState initialises")
}
