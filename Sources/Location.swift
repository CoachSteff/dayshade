import CoreLocation
import Observation

/// The Core Location and geocoding calls the service needs, so tests can drive them in any order.
@MainActor
protocol LocationBackend: AnyObject {
    var authorizationStatus: CLAuthorizationStatus { get }
    var onAuthorizationChange: ((CLAuthorizationStatus) -> Void)? { get set }
    var onFix: ((CLLocation) -> Void)? { get set }
    var onFailure: ((Error) -> Void)? { get set }
    func requestAuthorization()
    func requestFix()
    func geocode(address: String, completion: @escaping @MainActor ([CLPlacemark]) -> Void)
    func reverseGeocode(_ location: CLLocation, completion: @escaping @MainActor ([CLPlacemark]) -> Void)
}

/// Production backend: CLLocationManager and CLGeocoder.
@MainActor
final class CoreLocationBackend: NSObject, LocationBackend, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    private let geocoder = CLGeocoder()
    var onAuthorizationChange: ((CLAuthorizationStatus) -> Void)?
    var onFix: ((CLLocation) -> Void)?
    var onFailure: ((Error) -> Void)?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyKilometer
    }

    var authorizationStatus: CLAuthorizationStatus { manager.authorizationStatus }
    func requestAuthorization() { manager.requestWhenInUseAuthorization() }
    func requestFix() { manager.requestLocation() }

    func geocode(address: String, completion: @escaping @MainActor ([CLPlacemark]) -> Void) {
        geocoder.geocodeAddressString(address) { marks, _ in
            Task { @MainActor in completion(marks ?? []) }
        }
    }

    func reverseGeocode(_ location: CLLocation, completion: @escaping @MainActor ([CLPlacemark]) -> Void) {
        geocoder.reverseGeocodeLocation(location) { marks, _ in
            Task { @MainActor in completion(marks ?? []) }
        }
    }

    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let s = manager.authorizationStatus
        Task { @MainActor in self.onAuthorizationChange?(s) }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let loc = locations.last else { return }
        Task { @MainActor in self.onFix?(loc) }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        Task { @MainActor in self.onFailure?(error) }
    }
}

/// Finds where you are (with permission) or looks up any place by name, and writes it into the settings.
///
/// Every request is tied to a generation. A mode change, a manual choice and each new search start a
/// new generation, so a fix, lookup, search result or error that finishes late changes nothing.
@MainActor @Observable
final class LocationService {
    var status: CLAuthorizationStatus
    var busy = false
    var message: String?
    var results: [CLPlacemark] = []

    @ObservationIgnored private let backend: LocationBackend
    @ObservationIgnored private let state: WallState
    @ObservationIgnored private var wantsFix = false
    @ObservationIgnored private var generation = 0

    init(state: WallState, backend: LocationBackend? = nil) {
        self.state = state
        let backend = backend ?? CoreLocationBackend()
        self.backend = backend
        status = backend.authorizationStatus
        backend.onAuthorizationChange = { [weak self] in self?.authorizationChanged($0) }
        backend.onFix = { [weak self] in self?.didGetFix($0) }
        backend.onFailure = { [weak self] in self?.didFail($0) }
    }

    var authorized: Bool { status == .authorizedAlways }
    var denied: Bool { status == .denied || status == .restricted }

    /// Starts a new generation: everything still in flight becomes stale.
    private func invalidate() {
        generation += 1
        wantsFix = false
        busy = false
    }

    /// Switches between automatic and manual location, dropping anything still in flight.
    func setMode(_ mode: LocationMode) {
        state.settings.locationMode = mode
        invalidate()
        message = nil
        results = []
        if mode == .auto { locate() }
    }

    /// Asks for permission the first time, then takes a single, city-level fix.
    func locate() {
        message = nil
        wantsFix = true
        busy = true
        if status == .notDetermined {
            backend.requestAuthorization()
        } else if authorized {
            backend.requestFix()
        } else {
            wantsFix = false
            busy = false
            message = "Location access is off for Dayshade. Turn it on in System Settings › Privacy & Security › Location Services, or search for a place instead."
        }
    }

    /// Refreshes the position after waking, in case you have travelled. Never prompts.
    func refreshIfAuto() {
        if state.settings.locationMode == .auto && authorized { locate() }
    }

    func search(_ query: String) {
        invalidate()
        let q = query.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { results = []; return }
        let token = generation
        busy = true
        message = nil
        backend.geocode(address: q) { [weak self] marks in
            guard let self, token == self.generation else { return }
            self.busy = false
            self.results = Array(marks.filter { $0.location != nil }.prefix(6))
            if self.results.isEmpty { self.message = "No place found for “\(q)”." }
        }
    }

    func choose(_ mark: CLPlacemark) {
        guard let loc = mark.location else { return }
        invalidate()
        message = nil
        state.settings.locationMode = .manual
        apply(loc.coordinate, name: Self.name(of: mark))
        results = []
    }

    static func name(of mark: CLPlacemark) -> String {
        [mark.locality ?? mark.name, mark.country].compactMap { $0 }.joined(separator: ", ")
    }

    private func apply(_ c: CLLocationCoordinate2D, name: String) {
        state.settings.latitude = (c.latitude * 100).rounded() / 100
        state.settings.longitude = (c.longitude * 100).rounded() / 100
        state.settings.place = name
    }

    // MARK: Backend callbacks (internal so tests can reach them)

    func authorizationChanged(_ s: CLAuthorizationStatus) {
        status = s
        guard wantsFix else { return }
        if authorized { backend.requestFix() } else if s != .notDetermined { locate() }
    }

    func didGetFix(_ loc: CLLocation) {
        guard wantsFix else { return }
        wantsFix = false
        let token = generation
        apply(loc.coordinate, name: state.settings.place)
        backend.reverseGeocode(loc) { [weak self] marks in
            guard let self, token == self.generation else { return }
            self.busy = false
            if let m = marks.first { self.state.settings.place = Self.name(of: m) }
        }
    }

    func didFail(_ error: Error) {
        guard wantsFix else { return }
        wantsFix = false
        busy = false
        message = "Couldn't find your location: \(error.localizedDescription)"
    }
}
