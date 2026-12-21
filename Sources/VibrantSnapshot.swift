import AppKit
import QuartzCore

/// A Core Animation vibrant colour matrix: four rows (red, green, blue, alpha), each with weights for
/// red, green, blue and alpha plus an offset, applied to a straight (not premultiplied) colour.
struct VibrantMatrix: Equatable {
    var values: [Float]   // 20 numbers, row by row

    init(_ values: [Float]) {
        precondition(values.count == 20)
        self.values = values
    }

    /// Reads the matrix of a `vibrantColorMatrix` filter or a `vibrantColorMatrixSourceOver` compositing
    /// filter; nil for any other filter.
    init?(filter: Any?) {
        guard let filter = filter as? NSObject,
              let name = filter.value(forKey: "name") as? String, name.hasPrefix("vibrantColorMatrix"),
              let value = filter.value(forKey: "inputColorMatrix") as? NSValue else { return nil }
        var m = [Float](repeating: 0, count: 20)
        m.withUnsafeMutableBytes { value.getValue($0.baseAddress!, size: $0.count) }
        self.init(m)
    }

    /// The colour the window server would draw for `rgba`, each part clamped to 0...1.
    func apply(_ rgba: [Float]) -> [Float] {
        (0..<4).map { row in
            let m = values[row * 5..<row * 5 + 5].map { $0 }
            return min(1, max(0, m[0] * rgba[0] + m[1] * rgba[1] + m[2] * rgba[2] + m[3] * rgba[3] + m[4]))
        }
    }

    /// A vibrant label pixel: on screen the matrix recolours what lies beneath the text, and the text's alpha
    /// decides how much of that shows. `below` is the picture's premultiplied pixel, `background` the opaque
    /// colour it is finally laid on; the result is premultiplied, ready to lay on that background in turn.
    func label(alpha a: Float, below: [Float], background: [Float]) -> [Float] {
        guard a > 0 else { return below }
        let backdrop = (0..<3).map { below[$0] + background[$0] * (1 - below[3]) }
        let tinted = apply(backdrop + [1])
        return (0..<3).map { tinted[$0] * a + below[$0] * (1 - a) } + [a + below[3] * (1 - a)]
    }
}

/// `cacheDisplay` skips the vibrant colour matrices the window server applies to the sidebar on screen
/// (B-012, B-030). The selected row's highlight is a black fill whose compositing matrix turns it into a faint
/// grey; a label's matrix recolours what lies beneath its text, masked by the text. So this takes two pictures:
/// everything but the labels, with the highlight's colour baked in; and the labels alone, for their masks.
/// Each label pixel is then worked out from the first picture, and every layer is put back as it was.
@MainActor
enum VibrantSnapshot {
    static func cacheDisplay(_ view: NSView, to rep: NSBitmapImageRep, scale: Int) {
        guard let root = view.layer, let labelRep = rep.copy() as? NSBitmapImageRep else {
            view.cacheDisplay(in: view.bounds, to: rep)
            return
        }
        // cacheDisplay can refresh the rows' layers, so look them up again before each picture.
        func walk(_ layer: CALayer) -> [CALayer] { [layer] + (layer.sublayers ?? []).flatMap(walk) }
        func highlights() -> [(CALayer, VibrantMatrix)] {
            walk(root).compactMap { layer in VibrantMatrix(filter: layer.compositingFilter).map { (layer, $0) } }
        }
        func labels() -> [(CALayer, VibrantMatrix)] {
            walk(root).compactMap { layer in VibrantMatrix(filter: layer.filters?.first).map { (layer, $0) } }
        }

        // Everything but the labels, with each highlight a plain fill of the colour its matrix gives.
        var restore: [() -> Void] = []
        changing {
            for (layer, _) in labels() {
                layer.isHidden = true
                restore.append { layer.isHidden = false }
            }
            for (layer, matrix) in highlights() {
                guard let color = layer.backgroundColor,
                      let rgba = color.converted(to: CGColorSpaceCreateDeviceRGB(), intent: .defaultIntent, options: nil)?.components,
                      rgba.count == 4 else { continue }
                let filter = layer.compositingFilter
                let out = matrix.apply(rgba.map { Float($0) })
                layer.compositingFilter = nil
                layer.backgroundColor = CGColor(red: CGFloat(out[0]), green: CGFloat(out[1]), blue: CGFloat(out[2]),
                                                alpha: CGFloat(out[3]))
                restore.append { layer.compositingFilter = filter; layer.backgroundColor = color }
            }
        }
        view.cacheDisplay(in: view.bounds, to: rep)
        changing { restore.forEach { $0() } }
        restore = []

        // The labels alone, on nothing.
        changing {
            for (layer, _) in highlights() {
                layer.isHidden = true
                restore.append { layer.isHidden = false }
            }
        }
        view.cacheDisplay(in: view.bounds, to: labelRep)
        changing { restore.forEach { $0() } }

        // Each label: the matrix applied to what is beneath, where the text covers it (both premultiplied RGBA).
        // Beneath is this picture laid on the window background, as the snapshot is laid on it afterwards.
        var background: [Float] = [1, 1, 1]
        view.effectiveAppearance.performAsCurrentDrawingAppearance {
            if let c = NSColor.windowBackgroundColor.usingColorSpace(.deviceRGB) {
                background = [c.redComponent, c.greenComponent, c.blueComponent].map { Float($0) }
            }
        }
        guard let mask = labelRep.bitmapData, let target = rep.bitmapData else { return }
        for (layer, matrix) in labels() {
            let rect = layer.convert(layer.bounds, to: root).insetBy(dx: -2, dy: -2)
            let top = view.isFlipped ? rect.minY : view.bounds.height - rect.maxY
            let rows = max(0, Int(top) * scale)..<min(rep.pixelsHigh, Int((top + rect.height).rounded(.up)) * scale)
            let cols = max(0, Int(rect.minX) * scale)..<min(rep.pixelsWide, Int(rect.maxX.rounded(.up)) * scale)
            for y in rows { for x in cols {
                let a = Float(mask[y * labelRep.bytesPerRow + x * 4 + 3]) / 255
                guard a > 0 else { continue }
                let t = target + y * rep.bytesPerRow + x * 4
                let out = matrix.label(alpha: a, below: (0..<4).map { Float(t[$0]) / 255 }, background: background)
                for c in 0..<4 { t[c] = UInt8((min(1, max(0, out[c])) * 255).rounded()) }
            } }
        }
    }

    /// Layer changes without implicit animations.
    private static func changing(_ body: () -> Void) {
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        body()
        CATransaction.commit()
    }
}
