import Foundation

/// A valid `--render` request, ready for the renderer.
struct RenderRequest: Equatable {
    var path: String
    var hour: Double?
    var dark: Bool
    var width: Double
    var height: Double
    /// `--theme dune`: renders that theme's day cycle instead of the saved scheme.
    var theme: String? = nil
}

/// Why a `--render` command line was refused. Each case is a usage error (exit 2).
enum RenderArgumentError: Error, Equatable {
    case missingPath
    case missingValue(String)
    case invalidSize(String)
    case invalidHour(String)
    case invalidTheme(String)

    var message: String {
        switch self {
        case .missingPath:
            return "--render needs an output path, for example --render out.png"
        case .missingValue(let flag):
            return "\(flag) needs a value"
        case .invalidSize(let raw):
            return "--size must be WIDTHxHEIGHT with two positive numbers, for example 2560x1600, got '\(raw)'"
        case .invalidHour(let raw):
            return "--hour must be a number, for example 7.5, got '\(raw)'"
        case .invalidTheme(let raw):
            return "--theme must be one of " + Theme.all.map(\.id).joined(separator: ", ") + ", got '\(raw)'"
        }
    }
}

let renderUsage = "usage: Dayshade --render <out.png> [--hour <hours>] [--dark] [--size <width>x<height>] [--theme <theme>]"

/// Reads the `--render` options from the full argument list (including the program name).
/// Returns nil when `--render` is absent, so the app launches as usual.
func parseRenderArguments(_ args: [String]) -> Result<RenderRequest, RenderArgumentError>? {
    guard let i = args.firstIndex(of: "--render") else { return nil }

    func value(_ flag: String) -> String? {
        args.firstIndex(of: flag).flatMap { $0 + 1 < args.count ? args[$0 + 1] : nil }
    }
    // A flag that is present without a value is an error, not a silent default.
    func missing(_ flag: String) -> Bool { args.contains(flag) && value(flag) == nil }

    guard i + 1 < args.count, !args[i + 1].hasPrefix("-") else { return .failure(.missingPath) }
    if missing("--size") { return .failure(.missingValue("--size")) }
    if missing("--hour") { return .failure(.missingValue("--hour")) }
    if missing("--theme") { return .failure(.missingValue("--theme")) }

    var width = 2560.0
    var height = 1600.0
    if let raw = value("--size") {
        guard let size = parseRenderSize(raw) else { return .failure(.invalidSize(raw)) }
        (width, height) = size
    }

    var hour: Double?
    if let raw = value("--hour") {
        guard let h = Double(raw), h.isFinite else { return .failure(.invalidHour(raw)) }
        hour = h
    }

    let theme = value("--theme")
    if let theme, !Theme.all.contains(where: { $0.id == theme }) { return .failure(.invalidTheme(theme)) }

    return .success(RenderRequest(path: args[i + 1], hour: hour, dark: args.contains("--dark"),
                                  width: width, height: height, theme: theme))
}

/// Parses "WIDTHxHEIGHT" into two finite, positive numbers.
func parseRenderSize(_ raw: String) -> (Double, Double)? {
    let parts = raw.split(separator: "x", omittingEmptySubsequences: false)
    guard parts.count == 2,
          let w = Double(parts[0]), let h = Double(parts[1]),
          w.isFinite, h.isFinite, w > 0, h > 0 else { return nil }
    return (w, h)
}
