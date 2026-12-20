import AppKit
import os

/// Writes a display's new still, applies it, and only then removes the older stills for that display,
/// so a failed sync never leaves the display without its current still.
struct WallpaperSync {
    static let logger = Logger(subsystem: "io.github.coachsteff.dayshade", category: "wallpaper")

    var directory: URL
    var write: (Data, URL) throws -> Void = { try $0.write(to: $1) }
    var list: (URL) -> [String] = { (try? FileManager.default.contentsOfDirectory(atPath: $0.path)) ?? [] }
    var remove: (URL) -> Void = { try? FileManager.default.removeItem(at: $0) }

    /// The name carries a timestamp, because macOS caches wallpapers by path.
    func stillURL(displayId: UInt32, stamp: Int) -> URL {
        directory.appendingPathComponent("\(displayId)-\(stamp).png")
    }

    /// Returns true when the new still is written and applied. On failure the previous still stays and one line is logged.
    @discardableResult
    func sync(png: Data, displayId: UInt32, stamp: Int, apply: (URL) throws -> Void) -> Bool {
        let url = stillURL(displayId: displayId, stamp: stamp)
        let older = list(directory).filter { $0.hasPrefix("\(displayId)-") && $0 != url.lastPathComponent }
        do {
            try write(png, url)
        } catch {
            Self.logger.error("Display \(displayId): writing the still failed: \(error.localizedDescription, privacy: .public)")
            return false
        }
        do {
            try apply(url)
        } catch {
            Self.logger.error("Display \(displayId): applying the still failed: \(error.localizedDescription, privacy: .public)")
            remove(url)
            return false
        }
        for f in older { remove(directory.appendingPathComponent(f)) }
        return true
    }
}
