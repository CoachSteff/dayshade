import Foundation

func zonePlaceTests() {
    func at(_ zone: String) -> ZonePlace { ZonePlace.forZone(zone) }
    check(at("Europe/Brussels") == .brussels, "Brussels zone gives Brussels")
    check(at("Europe/London").place == "London, United Kingdom" && at("Europe/London").latitude == 51.51,
          "London zone gives London")
    check(at("America/New_York").place == "New York, United States" && at("America/New_York").longitude == -74.01,
          "New York zone gives New York")
    check(at("Asia/Tokyo").place == "Tokyo, Japan" && at("Asia/Tokyo").latitude == 35.68, "Tokyo zone gives Tokyo")
    check(at("Australia/Sydney").place == "Sydney, Australia" && at("Australia/Sydney").latitude == -33.87,
          "Sydney zone gives Sydney, south of the equator")
    for zone in ["UTC", "GMT", "Etc/UTC", "Etc/GMT+5", "Mars/Olympus_Mons", ""] {
        check(at(zone) == .brussels, "\(zone.isEmpty ? "empty" : zone) falls back to Brussels")
    }
    // Every zone macOS knows that the table covers has plausible coordinates.
    var covered = 0
    for zone in TimeZone.knownTimeZoneIdentifiers where at(zone) != .brussels || zone == "Europe/Brussels" {
        covered += 1
        let p = at(zone)
        check(abs(p.latitude) <= 90 && abs(p.longitude) <= 180 && p.place.count > 2, "\(zone) has a sane place")
    }
    check(covered >= 200, "the table covers the common zones (\(covered))")

    // A fresh install takes the zone's place, as a manual place.
    let fresh = WallSettings.fresh(zone: "America/New_York")
    check(fresh.place == "New York, United States" && fresh.latitude == 40.71 && fresh.longitude == -74.01
          && fresh.locationMode == .manual, "fresh install in New York starts in New York, manual")
    var others = fresh; others.place = WallSettings().place
    others.latitude = WallSettings().latitude; others.longitude = WallSettings().longitude
    check(others == WallSettings(), "only the place differs from the plain defaults")
    check(WallSettings.fresh(zone: "UTC") == WallSettings(), "fresh install in UTC is the Brussels default")
    // Reset All Settings (SettingsView) uses the same path as a fresh install, with the Mac's current zone.
    let reset = WallSettings.fresh(zone: TimeZone.current.identifier)
    check(reset.place == ZonePlace.forZone(TimeZone.current.identifier).place, "reset takes the current zone's place")
    check(WallSettings.fresh(zone: "America/New_York").place == "New York, United States", "reset in New York gives New York")
    check(WallSettings.fresh(zone: "UTC").place == "Brussels, Belgium", "reset in UTC gives Brussels")

    // Saved settings keep their place, whatever the zone; an old blob without a place keeps Brussels.
    var ghent = WallSettings(); ghent.place = "Ghent, Belgium"; ghent.latitude = 51.05; ghent.longitude = 3.72
    let kept = WallSettings.decoded(from: try! JSONEncoder().encode(ghent))
    check(kept.place == "Ghent, Belgium" && kept.latitude == 51.05 && kept.longitude == 3.72, "saved place is kept")
    let old = WallSettings.decoded(from: Data(#"{"motion": 0.5}"#.utf8))
    check(old.place == "Brussels, Belgium" && old.latitude == 50.85 && old.motion == 0.5,
          "an old blob without a place keeps the Brussels default, not a guess")
}
