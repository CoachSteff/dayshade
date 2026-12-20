import Foundation

private struct Boom: Error {}

@MainActor func wallpaperSyncTests() {
    let fm = FileManager.default
    let dir = fm.temporaryDirectory.appendingPathComponent("dayshade-wallpaper-\(UUID().uuidString)")
    try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
    defer { try? fm.removeItem(at: dir) }
    func names() -> [String] { ((try? fm.contentsOfDirectory(atPath: dir.path)) ?? []).sorted() }
    let old = dir.appendingPathComponent("7-100.png")
    let other = dir.appendingPathComponent("8-100.png")
    func reset() {
        for f in names() { try? fm.removeItem(at: dir.appendingPathComponent(f)) }
        try? Data("old".utf8).write(to: old)
        try? Data("other".utf8).write(to: other)
    }
    let png = Data("new".utf8)

    // Failed write: previous still stays, apply is never called.
    reset()
    var applied: [URL] = []
    var sync = WallpaperSync(directory: dir)
    sync.write = { _, _ in throw Boom() }
    var ok = sync.sync(png: png, displayId: 7, stamp: 200) { applied.append($0) }
    check(!ok, "failed write reports failure")
    check(names() == ["7-100.png", "8-100.png"], "failed write keeps the previous still")
    check(applied.isEmpty, "failed write never applies")

    // Failed apply: previous still stays, the new file may go.
    reset()
    sync = WallpaperSync(directory: dir)
    ok = sync.sync(png: png, displayId: 7, stamp: 200) { _ in throw Boom() }
    check(!ok, "failed apply reports failure")
    check(names().contains("7-100.png"), "failed apply keeps the previous still")
    check(names().contains("8-100.png"), "failed apply leaves other displays alone")

    // Success: apply first, then cleanup.
    reset()
    var oldExistedAtApply = false
    var newExistedAtApply = false
    ok = sync.sync(png: png, displayId: 7, stamp: 200) {
        oldExistedAtApply = fm.fileExists(atPath: old.path)
        newExistedAtApply = fm.fileExists(atPath: $0.path)
        applied.append($0)
    }
    check(ok, "success reports success")
    check(oldExistedAtApply && newExistedAtApply, "apply runs before the previous still is removed")
    check(names() == ["7-200.png", "8-100.png"], "success leaves one still per display")
}
