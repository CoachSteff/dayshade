import Foundation

func paneTests() {
    check(Pane.parse("colors") == .colors, "colors opens the Colours pane")
    check(Pane.parse("colours") == .colors, "colours is an alias for colors")
    check(Pane.parse("logos") == .logos, "logos parses")
    check(Pane.parse("nope") == nil && Pane.parse(nil) == nil, "unknown names give nil")
    check(Pane.colors.rawValue == "colors", "rawValue stays colors")
    check(Pane.colors.title == "Colours", "title is British")
    check(Pane.logos.title == "Logos", "other titles unchanged")
}
