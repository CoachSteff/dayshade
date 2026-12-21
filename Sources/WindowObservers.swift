import Foundation

/// Keeps the occlusion observer tokens of the wallpaper windows, so a rebuild
/// can remove the observers of the windows it retires.
@MainActor
final class WindowObservers {
    private let center: NotificationCenter
    private let queue: OperationQueue?
    private var tokens: [ObjectIdentifier: NSObjectProtocol] = [:]

    /// Number of live observers.
    var count: Int { tokens.count }

    init(center: NotificationCenter = .default, queue: OperationQueue? = .main) {
        self.center = center
        self.queue = queue
    }

    /// Observes `name` on `window`. A second call for the same window replaces the first.
    func observe(_ window: AnyObject, name: Notification.Name, handler: @escaping @Sendable (Notification) -> Void) {
        let id = ObjectIdentifier(window)
        if let old = tokens[id] { center.removeObserver(old) }
        tokens[id] = center.addObserver(forName: name, object: window, queue: queue, using: handler)
    }

    /// Removes every observer.
    func removeAll() {
        tokens.values.forEach { center.removeObserver($0) }
        tokens.removeAll()
    }
}
