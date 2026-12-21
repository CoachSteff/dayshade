import Observation

/// Which Settings pane is showing. The window's sidebar binds to `pane`, so the menu can switch an
/// open window to another pane (B-038: "About Dayshade" opens Settings › About).
@MainActor @Observable
final class SettingsNavigator {
    var pane: Pane

    /// Starts on the pane named by `-settingsPane` (or the `settingsPane` default), else Colours.
    init(start: String?) {
        pane = Pane.parse(start) ?? .colors
    }

    func show(_ pane: Pane) { self.pane = pane }
}
