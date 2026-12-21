import SwiftUI

/// Something drawn on the placement grid. Editable zones can be moved and resized; locked zones
/// (menu bar strip, Dock shelf) follow the system and can only be selected; ghosts are other items, for reference.
struct GridZone: Identifiable {
    enum Kind { case editable, locked, ghost }
    let id: UUID
    var rect: GridRect
    var label: String
    var kind: Kind
    var enabled = true
    var tint: Color = .barTeal
}

/// A miniature screen made of cells, showing every zone as tinted cells.
/// Drag inside a zone to move it, drag its bottom-right cell to resize, drag across empty cells to redraw the
/// selected one. The pointer changes to show which of those a drag will do.
struct ZoneGrid: View {
    let zones: [GridZone]
    @Binding var selected: UUID?
    var aspect: CGFloat
    var onChange: (UUID, GridRect) -> Void

    private let cols = GridRect.cols, rows = GridRect.rows

    private typealias Cells = GridCells
    private enum Drag { case move(UUID, Int, Int, Cells), resize(UUID, Cells), draw(UUID, Int, Int), none }
    private enum Hit { case zone(GridZone, corner: Bool), locked(GridZone), empty }

    @State private var drag: Drag?
    @State private var hover: Hit?
    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            GeometryReader { geo in
                let cw = geo.size.width / CGFloat(cols), ch = geo.size.height / CGFloat(rows)
                Canvas { ctx, _ in
                    for r in 0..<rows {
                        for c in 0..<cols {
                            let cell = CGRect(x: CGFloat(c) * cw, y: CGFloat(r) * ch, width: cw, height: ch).insetBy(dx: 1.5, dy: 1.5)
                            ctx.fill(Path(roundedRect: cell, cornerRadius: min(cw, ch) * 0.2), with: .color(cellColor(c, r)))
                        }
                    }
                }
                .contentShape(Rectangle())
                .onContinuousHover { phase in
                    if case let .active(p) = phase { hover = hit(p, cw, ch) } else { hover = nil }
                }
                .pointerStyle(pointer)
                .gesture(DragGesture(minimumDistance: 0)
                    .onChanged { v in dragChanged(v, cw, ch) }
                    .onEnded { v in
                        drag = nil
                        hover = hit(v.location, cw, ch)
                    })
            }
            .aspectRatio(aspect, contentMode: .fit)
            .focusable()
            .focused($focused)
            .onKeyPress(keys: [.leftArrow, .rightArrow, .upArrow, .downArrow], phases: [.down, .repeat]) { press in
                arrow(press.key, resize: press.modifiers.contains(.shift)) ? .handled : .ignored
            }
            .accessibilityElement()
            .accessibilityLabel(selectedZone.map { "\($0.label), placement grid" } ?? "Placement grid")
            .accessibilityValue(selectedZone.map(GridPlacement.spokenValue) ?? "Nothing selected")
            .accessibilityActions {
                if let z = selectedZone, z.kind == .editable {
                    Button("Move left") { step(dc: -1) }
                    Button("Move right") { step(dc: 1) }
                    Button("Move up") { step(dr: -1) }
                    Button("Move down") { step(dr: 1) }
                    Button("Make wider") { step(dw: 1) }
                    Button("Make narrower") { step(dw: -1) }
                    Button("Make taller") { step(dh: 1) }
                    Button("Make shorter") { step(dh: -1) }
                }
            }

            HStack {
                Text(footer).font(.callout).foregroundStyle(.secondary).monospacedDigit().lineLimit(1)
                Spacer()
                if let z = selectedZone, z.kind == .editable {
                    Menu("Snap to") {
                        Button("Centre") { snap(z, 0.5, 0.5) }
                        Divider()
                        Button("Top left") { snap(z, 0, 0) }
                        Button("Top centre") { snap(z, 0.5, 0) }
                        Button("Top right") { snap(z, 1, 0) }
                        Button("Bottom left") { snap(z, 0, 1) }
                        Button("Bottom centre") { snap(z, 0.5, 1) }
                        Button("Bottom right") { snap(z, 1, 1) }
                    }
                    .fixedSize()
                }
            }
        }
    }

    // MARK: Drawing

    private var selectedZone: GridZone? { zones.first { $0.id == selected } }

    private var hoveredID: UUID? {
        switch hover {
        case let .zone(z, _): z.id
        case let .locked(z): z.id
        default: nil
        }
    }

    /// Colour alone tells the zones apart: violet is selected, grey is your other items, a tint marks
    /// bars or logos from the other pane. Hovering lightens a zone.
    private func cellColor(_ c: Int, _ r: Int) -> Color {
        if let z = selectedZone, z.kind == .editable, contains(z.rect, c, r) { return .thocViolet }
        if let z = zones.last(where: { $0.kind == .editable && contains($0.rect, c, r) }) {
            let lift = z.id == hoveredID ? 0.15 : 0
            return .gray.opacity((z.enabled ? 0.5 : 0.3) + lift)
        }
        if let z = zones.last(where: { $0.kind == .locked && overlaps($0.rect, c, r) }) {
            let strength = z.id == selected ? 0.85 : z.id == hoveredID ? 0.6 : 0.4
            return z.tint.opacity(z.enabled ? strength : strength * 0.5)
        }
        if let z = zones.last(where: { $0.kind == .ghost && overlaps($0.rect, c, r) }) {
            return z.tint.opacity(z.enabled ? 0.45 : 0.2)
        }
        return .gray.opacity(0.16)
    }

    private var pointer: PointerStyle {
        switch drag {
        case .move: return .grabActive
        case .resize: return .frameResize(position: .bottomTrailing)
        case .draw: return .rectSelection
        default: break
        }
        switch hover {
        case let .zone(_, corner): return corner ? .frameResize(position: .bottomTrailing) : .grabIdle
        case .locked: return .link
        case .empty: return selectedZone?.kind == .editable ? .rectSelection : .default
        case nil: return .default
        }
    }

    private var footer: String {
        if let id = hoveredID, id != selected, let z = zones.first(where: { $0.id == id }) {
            return z.kind == .locked ? "\(z.label) · follows the system" : z.label
        }
        guard let z = selectedZone else { return "Click a zone to select it." }
        switch z.kind {
        case .locked: return "\(z.label) follows the system and can't be moved."
        case .ghost: return ""
        case .editable:
            let c = cells(z.rect)
            return "\(z.label) · \(c.w) × \(c.h) cells"
        }
    }

    // MARK: Interaction

    /// What a press at this point would grab. The selected zone wins when zones overlap, then the topmost.
    private func hit(_ p: CGPoint, _ cw: CGFloat, _ ch: CGFloat) -> Hit {
        let (c, r) = cell(p, cw, ch)
        let editable = zones.filter { $0.kind == .editable }
        if let z = editable.first(where: { $0.id == selected && contains($0.rect, c, r) })
            ?? editable.last(where: { contains($0.rect, c, r) }) {
            let k = cells(z.rect)
            return .zone(z, corner: c == k.c + k.w - 1 && r == k.r + k.h - 1 && (k.w > 1 || k.h > 1))
        }
        if let z = zones.last(where: { $0.kind == .locked && overlaps($0.rect, c, r) }) { return .locked(z) }
        return .empty
    }

    private func dragChanged(_ v: DragGesture.Value, _ cw: CGFloat, _ ch: CGFloat) {
        if drag == nil {
            focused = true
            let (sc, sr) = cell(v.startLocation, cw, ch)
            switch hit(v.startLocation, cw, ch) {
            case let .zone(z, corner):
                selected = z.id
                drag = corner ? .resize(z.id, cells(z.rect)) : .move(z.id, sc, sr, cells(z.rect))
            case let .locked(z):
                selected = z.id
                drag = Drag.none
            case .empty:
                if let z = selectedZone, z.kind == .editable { drag = .draw(z.id, sc, sr) } else { drag = Drag.none }
            }
        }

        let (pc, pr) = cell(v.location, cw, ch)
        switch drag {
        case let .move(id, sc, sr, o):
            onChange(id, GridPlacement.moved(o, dc: pc - sc, dr: pr - sr).rect)
        case let .resize(id, o):
            onChange(id, GridPlacement.sized(o, w: pc - o.c + 1, h: pr - o.r + 1).rect)
        case let .draw(id, sc, sr):
            onChange(id, .cells(min(sc, pc), min(sr, pr), abs(sc - pc) + 1, abs(sr - pr) + 1))
        default:
            break
        }
    }

    /// Moves a zone to an edge or the centre, keeping its size and a one-cell margin.
    private func snap(_ z: GridZone, _ fx: Double, _ fy: Double) {
        onChange(z.id, GridPlacement.snapped(cells(z.rect), fx, fy).rect)
    }

    /// Arrows move the selected zone one cell; Shift-arrows resize it from the bottom-right corner.
    private func arrow(_ key: KeyEquivalent, resize: Bool) -> Bool {
        guard let z = selectedZone, z.kind == .editable else { return false }
        let (dx, dy) = switch key {
        case .leftArrow: (-1, 0)
        case .rightArrow: (1, 0)
        case .upArrow: (0, -1)
        default: (0, 1)
        }
        if resize { step(dw: dx, dh: dy) } else { step(dc: dx, dr: dy) }
        return true
    }

    private func step(dc: Int = 0, dr: Int = 0, dw: Int = 0, dh: Int = 0) {
        guard let z = selectedZone else { return }
        let rect = GridPlacement.step(z, dc: dc, dr: dr, dw: dw, dh: dh)
        if rect != z.rect { onChange(z.id, rect) }
    }

    private func cells(_ g: GridRect) -> Cells { GridPlacement.cells(g) }

    private func cell(_ p: CGPoint, _ cw: CGFloat, _ ch: CGFloat) -> (Int, Int) {
        (max(0, min(cols - 1, Int(p.x / cw))), max(0, min(rows - 1, Int(p.y / ch))))
    }

    private func contains(_ g: GridRect, _ c: Int, _ r: Int) -> Bool {
        let x = (Double(c) + 0.5) / Double(cols), y = (Double(r) + 0.5) / Double(rows)
        return x > g.x && x < g.x + g.w && y > g.y && y < g.y + g.h
    }

    /// For zones that don't line up with the grid, like the menu bar strip: a cell counts once a quarter of it is covered.
    private func overlaps(_ g: GridRect, _ c: Int, _ r: Int) -> Bool {
        let cw = 1 / Double(cols), ch = 1 / Double(rows)
        let x0 = Double(c) * cw, y0 = Double(r) * ch
        let w = max(0, min(x0 + cw, g.x + g.w) - max(x0, g.x)), h = max(0, min(y0 + ch, g.y + g.h) - max(y0, g.y))
        return w * h >= 0.25 * cw * ch
    }
}

extension Color {
    static let thocViolet = Color(hex: "9B5DE5")
    static let barTeal = Color(hex: "00B3A6")
    static let logoBlue = Color(hex: "1894E9")
}
