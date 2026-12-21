import Foundation

/// The clamping shared by dragging, snapping and the keyboard and VoiceOver steps.
func gridPlacementTests() {
    typealias P = GridPlacement
    let cols = GridRect.cols, rows = GridRect.rows
    check(cols == 24 && rows == 16, "grid stays 24 × 16")

    // Round trip between GridRect and cells.
    let k = GridCells(c: 3, r: 2, w: 6, h: 4)
    check(P.cells(k.rect) == k, "cells round-trip")

    // Move clamped at each edge.
    check(P.moved(GridCells(c: 0, r: 5, w: 4, h: 2), dc: -1, dr: 0).c == 0, "left edge")
    check(P.moved(GridCells(c: 20, r: 5, w: 4, h: 2), dc: 1, dr: 0).c == 20, "right edge")
    check(P.moved(GridCells(c: 5, r: 0, w: 4, h: 2), dc: 0, dr: -1).r == 0, "top edge")
    check(P.moved(GridCells(c: 5, r: 14, w: 4, h: 2), dc: 0, dr: 1).r == 14, "bottom edge")
    check(P.moved(GridCells(c: 5, r: 5, w: 4, h: 2), dc: 1, dr: -1) == GridCells(c: 6, r: 4, w: 4, h: 2), "one-cell move")
    check(P.moved(GridCells(c: 5, r: 5, w: 4, h: 2), dc: 99, dr: -99) == GridCells(c: 20, r: 0, w: 4, h: 2), "a far drag stops at the edges")

    // Resize clamped at the grid edge and at the minimum size.
    check(P.resized(GridCells(c: 20, r: 14, w: 4, h: 2), dw: 1, dh: 1) == GridCells(c: 20, r: 14, w: 4, h: 2), "resize stops at the edge")
    check(P.resized(GridCells(c: 0, r: 0, w: 24, h: 16), dw: 1, dh: 1) == GridCells(c: 0, r: 0, w: 24, h: 16), "never beyond 24 × 16")
    check(P.resized(GridCells(c: 5, r: 5, w: 1, h: 1), dw: -1, dh: -1) == GridCells(c: 5, r: 5, w: 1, h: 1), "minimum one cell")
    check(P.resized(GridCells(c: 5, r: 5, w: 4, h: 2), dw: 1, dh: -1) == GridCells(c: 5, r: 5, w: 5, h: 1), "one-cell resize")
    check(P.sized(GridCells(c: 5, r: 5, w: 4, h: 2), w: -3, h: 40) == GridCells(c: 5, r: 5, w: 1, h: 11), "drag resize clamps both ways")

    // Snap presets as before: one-cell margin, centred in the free space.
    check(P.snapped(GridCells(c: 7, r: 7, w: 4, h: 2), 0, 0) == GridCells(c: 1, r: 1, w: 4, h: 2), "snap top left")
    check(P.snapped(GridCells(c: 7, r: 7, w: 4, h: 2), 1, 1) == GridCells(c: 19, r: 13, w: 4, h: 2), "snap bottom right")
    check(P.snapped(GridCells(c: 7, r: 7, w: 4, h: 2), 0.5, 0.5) == GridCells(c: 10, r: 7, w: 4, h: 2), "snap centre")
    check(P.snapped(GridCells(c: 0, r: 0, w: 24, h: 16), 1, 1) == GridCells(c: 0, r: 0, w: 24, h: 16), "full-size snap stays put")

    // Zone steps: editable zones change, locked and ghost ones never do.
    let rect = GridCells(c: 3, r: 2, w: 6, h: 4).rect
    let edit = GridZone(id: UUID(), rect: rect, label: "Logo", kind: .editable)
    check(P.cells(P.step(edit, dc: 1)) == GridCells(c: 4, r: 2, w: 6, h: 4), "editable zone moves")
    check(P.cells(P.step(edit, dh: 1)) == GridCells(c: 3, r: 2, w: 6, h: 5), "editable zone resizes")
    let strip = GridRect(x: 0, y: 0, w: 1, h: 0.02)
    let locked = GridZone(id: UUID(), rect: strip, label: "Menu bar strip", kind: .locked)
    check(P.step(locked, dc: 1, dr: 1, dw: 1, dh: 1) == strip, "locked zone unchanged")
    let ghost = GridZone(id: UUID(), rect: rect, label: "Other", kind: .ghost)
    check(P.step(ghost, dc: 1) == rect, "ghost zone unchanged")

    // What VoiceOver reads.
    check(P.spokenValue(edit) == "column 4, row 3, 6 by 4 cells", "spoken position and size")
    check(P.spokenValue(locked) == "follows the system", "locked zone follows the system")
}
