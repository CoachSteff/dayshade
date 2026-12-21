import Foundation

@MainActor func windowObserversTests() {
    let center = NotificationCenter()
    let name = Notification.Name("test.occlusion")
    let observers = WindowObservers(center: center, queue: nil)
    var retired: [NSObject] = []
    var current: [NSObject] = []
    nonisolated(unsafe) var hits: [ObjectIdentifier: Int] = [:]

    func rebuild(_ n: Int) {
        observers.removeAll()
        retired += current
        current = (0..<n).map { _ in NSObject() }
        for w in current {
            let id = ObjectIdentifier(w)
            observers.observe(w, name: name) { _ in hits[id, default: 0] += 1 }
        }
    }

    for n in [2, 1, 3, 3] {
        rebuild(n)
        check(observers.count == n, "\(n) windows -> \(observers.count) observers")
    }
    for w in retired { center.post(name: name, object: w) }
    check(hits.isEmpty, "retired windows no longer reach their handler")
    for w in current { center.post(name: name, object: w) }
    check(current.allSatisfy { hits[ObjectIdentifier($0)] == 1 }, "current windows still reach their handler")

    observers.observe(current[0], name: name) { _ in }
    check(observers.count == 3, "observing the same window twice does not accumulate")
    observers.removeAll()
    check(observers.count == 0, "removeAll leaves no observers")
    center.post(name: name, object: current[1])
    check(hits[ObjectIdentifier(current[1])] == 1, "no delivery after removeAll")
}
