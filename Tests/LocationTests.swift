import CoreLocation
import Contacts
import MapKit

@MainActor private final class FakeBackend: LocationBackend {
    var authorizationStatus: CLAuthorizationStatus = .authorizedAlways
    var onAuthorizationChange: ((CLAuthorizationStatus) -> Void)?
    var onFix: ((CLLocation) -> Void)?
    var onFailure: ((Error) -> Void)?
    var geocodes: [@MainActor ([CLPlacemark]) -> Void] = []
    var reverses: [@MainActor ([CLPlacemark]) -> Void] = []
    var fixRequests = 0
    func requestAuthorization() {}
    func requestFix() { fixRequests += 1 }
    func geocode(address: String, completion: @escaping @MainActor ([CLPlacemark]) -> Void) { geocodes.append(completion) }
    func reverseGeocode(_ location: CLLocation, completion: @escaping @MainActor ([CLPlacemark]) -> Void) { reverses.append(completion) }
}

@MainActor private func mark(_ lat: Double, _ lon: Double, _ city: String) -> CLPlacemark {
    MKPlacemark(coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                addressDictionary: [CNPostalAddressCityKey: city, CNPostalAddressCountryKey: "Belgium"])
}

@MainActor private func make() -> (LocationService, FakeBackend, WallState) {
    let state = WallState()
    state.persist = false
    let backend = FakeBackend()
    return (LocationService(state: state, backend: backend), backend, state)
}

@MainActor func locationTests() {
    let ghent = mark(51.05, 3.72, "Ghent")
    let fix = CLLocation(latitude: 10, longitude: 20)

    // In-order flow still works.
    do {
        let (svc, b, state) = make()
        svc.setMode(.auto)
        check(b.fixRequests == 1 && svc.busy, "auto mode requests a fix")
        b.onFix?(fix)
        check(state.settings.latitude == 10 && state.settings.longitude == 20, "fix sets coordinate")
        b.reverses[0]([ghent])
        check(state.settings.place == "Ghent, Belgium" && !svc.busy, "reverse lookup sets name, spinner off")
    }

    // Fix after a manual choice.
    do {
        let (svc, b, state) = make()
        svc.setMode(.auto)
        svc.choose(ghent)
        b.onFix?(fix)
        check(state.settings.latitude == 51.05 && state.settings.place == "Ghent, Belgium", "late fix ignored after choose")
        check(b.reverses.isEmpty && !svc.busy && state.settings.locationMode == .manual, "no reverse lookup started")
    }

    // Reverse lookup after a manual choice.
    do {
        let (svc, b, state) = make()
        svc.setMode(.auto)
        b.onFix?(fix)
        svc.choose(ghent)
        b.reverses[0]([mark(0, 0, "Elsewhere")])
        check(state.settings.place == "Ghent, Belgium" && state.settings.latitude == 51.05, "late reverse lookup ignored after choose")
        check(!svc.busy, "spinner stays off")
    }

    // Error after a manual choice.
    do {
        let (svc, b, state) = make()
        svc.setMode(.auto)
        svc.choose(ghent)
        b.onFailure?(NSError(domain: "x", code: 1))
        check(svc.message == nil && !svc.busy && state.settings.place == "Ghent, Belgium", "late error ignored after choose")
    }

    // Mode switch to manual while a fix is pending.
    do {
        let (svc, b, state) = make()
        svc.setMode(.auto)
        svc.setMode(.manual)
        let place = state.settings.place
        b.onFix?(fix)
        b.onFailure?(NSError(domain: "x", code: 1))
        check(state.settings.place == place && state.settings.latitude != 10 && svc.message == nil && !svc.busy, "fix and error ignored after mode switch")
    }

    // Two overlapping searches, the first finishes last.
    do {
        let (svc, b, _) = make()
        svc.search("a")
        svc.search("b")
        b.geocodes[1]([ghent])
        check(svc.results.count == 1 && !svc.busy, "newest search result shown")
        b.geocodes[0]([mark(1, 1, "Old"), mark(2, 2, "Old2")])
        check(svc.results.count == 1 && !svc.busy && svc.message == nil, "older search finishing last changes nothing")
    }

    // Older search finishing first must not clear the spinner of the newest.
    do {
        let (svc, b, _) = make()
        svc.search("a")
        svc.search("b")
        b.geocodes[0]([ghent])
        check(svc.results.isEmpty && svc.busy, "older search finishing first ignored, newest still pending")
    }

    // Search result after a manual choice, mode switch with search pending, empty query, six results.
    do {
        let (svc, b, state) = make()
        svc.search("a")
        svc.choose(ghent)
        b.geocodes[0]([mark(1, 1, "Old")])
        check(svc.results.isEmpty && state.settings.place == "Ghent, Belgium", "search result after choose ignored")
        svc.search("b")
        svc.setMode(.auto)
        b.geocodes[1]([mark(1, 1, "Old")])
        check(svc.results.isEmpty, "search result after mode switch ignored")
        svc.search("c")
        svc.search("   ")
        b.geocodes[2]([mark(1, 1, "Old")])
        check(svc.results.isEmpty && !svc.busy, "empty query clears and invalidates")
        svc.search("d")
        b.geocodes[3]((0..<8).map { mark(Double($0), 0, "C\($0)") })
        check(svc.results.count == 6, "search keeps up to 6 places")
    }
}
