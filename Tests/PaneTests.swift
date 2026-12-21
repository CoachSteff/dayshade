import Foundation

@MainActor func paneTests() {
    check(Pane.parse("colors") == .colors, "colors opens the Colours pane")
    check(Pane.parse("colours") == .colors, "colours is an alias for colors")
    check(Pane.parse("logos") == .logos, "logos parses")
    check(Pane.parse("nope") == nil && Pane.parse(nil) == nil, "unknown names give nil")
    check(Pane.colors.rawValue == "colors", "rawValue stays colors")
    check(Pane.colors.title == "Colours", "title is British")
    check(Pane.logos.title == "Logos", "other titles unchanged")

    check(SettingsNavigator(start: nil).pane == .colors, "Settings opens on Colours by default")
    check(SettingsNavigator(start: "colours").pane == .colors && SettingsNavigator(start: "logos").pane == .logos,
          "-settingsPane picks the first pane")
    let nav = SettingsNavigator(start: "colors")
    nav.show(.about)
    check(nav.pane == .about, "About Dayshade switches an open window to About")
    check(nav.windowTitle == "About", "the window title follows About Dayshade")
    for p in Pane.allCases {
        check(SettingsNavigator(start: p.rawValue).windowTitle == p.title, "window opens titled \(p.title)")
    }
    check(SettingsNavigator(start: nil).windowTitle == "Colours", "a fresh window is titled Colours, not Dayshade")
}
