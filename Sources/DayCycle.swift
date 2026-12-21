import Foundation

/// How long one cycled day lasts when "Cycle through the day" is on (B-041).
enum DayCycleSpeed: String, Codable, CaseIterable, Identifiable {
    case quick, calm, slow
    var id: String { rawValue }
    var seconds: Double { switch self { case .quick: 90; case .calm: 600; case .slow: 3600 } }
    var label: String { switch self { case .quick: "90 s"; case .calm: "10 min"; case .slow: "1 hour" } }
}

/// The pace of a cycled day, as on the website hero: the clock slows where the colours change most (dawn and
/// dusk) and hurries through steady hours, so the wallpaper shades at one calm, even rate. Progress runs 0...1
/// from midnight to midnight; whole numbers are added on, so 1.25 is 25 % into the next day.
struct DayPace {
    /// Share of the day's colour change reached at each step from midnight; first 0, last 1, never decreasing.
    let cumulative: [Double]

    /// `change(h1, h2)` measures how much the colours move from hour h1 to h2.
    init(steps: Int = 288, change: (Double, Double) -> Double) {
        let lengths = (0..<steps).map { k in change(24 * Double(k) / Double(steps), 24 * Double(k + 1) / Double(steps)) }
        let floor = lengths.reduce(0, +) / Double(steps) * 0.35   // steady hours still pass, just faster
        var acc = [0.0]
        for len in lengths { acc.append(acc.last! + max(0, len) + floor) }
        let total = max(1e-12, acc.last!)
        cumulative = acc.map { $0 / total }
    }

    /// Hour of day (0..<24) at `progress`.
    func hour(at progress: Double) -> Double {
        let p = progress - progress.rounded(.down)
        var lo = 0, hi = cumulative.count - 1
        while hi - lo > 1 { let mid = (lo + hi) / 2; if cumulative[mid] < p { lo = mid } else { hi = mid } }
        let f = (p - cumulative[lo]) / max(1e-12, cumulative[hi] - cumulative[lo])
        return 24 * (Double(lo) + min(1, max(0, f))) / Double(cumulative.count - 1)
    }

    /// Progress (0..<1) at `hour`; the inverse of `hour(at:)`.
    func progress(at hour: Double) -> Double {
        let steps = Double(cumulative.count - 1)
        let x = (hour / 24 - (hour / 24).rounded(.down)) * steps
        let k = min(cumulative.count - 2, Int(x))
        return cumulative[k] + (cumulative[k + 1] - cumulative[k]) * (x - Double(k))
    }
}
