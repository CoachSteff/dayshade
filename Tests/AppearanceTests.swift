import AppKit

/// `-forceAppearance` (B-026): the value given at launch, and no value at all.
func appearanceTests() {
    check(AppDelegate.forcedAppearance("dark") == .darkAqua, "-forceAppearance dark is dark")
    check(AppDelegate.forcedAppearance("light") == .aqua, "-forceAppearance light is light")
    check(AppDelegate.forcedAppearance(nil) == nil, "without the argument the app follows the system")
}
