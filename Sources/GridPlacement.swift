import Foundation

/// A zone's position and size in whole cells on the 24 × 16 grid.
struct GridCells: Equatable {
    var c, r, w, h: Int

    var rect: GridRect { .cells(c, r, w, h) }
}

/// The clamping maths shared by dragging, the snap presets and the keyboard and VoiceOver actions.
/// Everything stays inside the grid; sizes never drop below one cell. Overlap with other zones is allowed,
/// as it always has been for dragging.
enum GridPlacement {
    static let cols = GridRect.cols, rows = GridRect.rows

    static func cells(_ g: GridRect) -> GridCells {
        let c = Int((g.x * Double(cols)).rounded()), r = Int((g.y * Double(rows)).rounded())
        return GridCells(c: c, r: r, w: max(1, Int((g.w * Double(cols)).rounded())), h: max(1, Int((g.h * Double(rows)).rounded())))
    }

    /// Shifts by whole cells, keeping the size and stopping at the grid edges.
    static func moved(_ o: GridCells, dc: Int, dr: Int) -> GridCells {
        GridCells(c: max(0, min(cols - o.w, o.c + dc)), r: max(0, min(rows - o.h, o.r + dr)), w: o.w, h: o.h)
    }

    /// Sets the size, keeping the top-left cell, between one cell and the grid's right and bottom edges.
    static func sized(_ o: GridCells, w: Int, h: Int) -> GridCells {
        GridCells(c: o.c, r: o.r, w: max(1, min(cols - o.c, w)), h: max(1, min(rows - o.r, h)))
    }

    /// Grows or shrinks by whole cells from the bottom-right corner.
    static func resized(_ o: GridCells, dw: Int, dh: Int) -> GridCells { sized(o, w: o.w + dw, h: o.h + dh) }

    /// Places a zone at a fraction of the free space (0 = left or top, 1 = right or bottom, else centre),
    /// keeping its size and a one-cell margin at the edges.
    static func snapped(_ o: GridCells, _ fx: Double, _ fy: Double) -> GridCells {
        func place(_ f: Double, _ free: Int) -> Int { f == 0 ? min(1, free) : f == 1 ? max(0, free - 1) : free / 2 }
        return GridCells(c: place(fx, cols - o.w), r: place(fy, rows - o.h), w: o.w, h: o.h)
    }

    /// The keyboard and VoiceOver step: only editable zones change; locked and ghost zones come back as they were.
    static func step(_ z: GridZone, dc: Int = 0, dr: Int = 0, dw: Int = 0, dh: Int = 0) -> GridRect {
        guard z.kind == .editable else { return z.rect }
        return resized(moved(cells(z.rect), dc: dc, dr: dr), dw: dw, dh: dh).rect
    }

    /// What VoiceOver reads as the zone's value, with columns and rows counted from 1.
    static func spokenValue(_ z: GridZone) -> String {
        switch z.kind {
        case .locked: return "follows the system"
        case .ghost: return ""
        case .editable: break
        }
        let k = cells(z.rect)
        return "column \(k.c + 1), row \(k.r + 1), \(k.w) by \(k.h) cells"
    }
}
