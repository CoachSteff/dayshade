import Foundation

@MainActor func vibrantSnapshotTests() {
    func near(_ a: [Float], _ b: [Float]) -> Bool { zip(a, b).allSatisfy { abs($0 - $1) < 0.001 } && a.count == b.count }
    // The selected sidebar row's highlight on macOS 27: a black fill with these compositing matrices.
    let lightHighlight = VibrantMatrix([0.3125, 0, 0, 0, -0.25, 0, 0.3125, 0, 0, -0.25, 0, 0, 0.3125, 0, -0.25, 0, 0, 0, 0.047058824, 0])
    let darkHighlight = VibrantMatrix([0.3125, 0, 0, 0, 0.9375, 0, 0.3125, 0, 0, 0.9375, 0, 0, 0.3125, 0, 0.9375, 0, 0, 0, 0.06666667, 0])
    check(near(lightHighlight.apply([0, 0, 0, 1]), [0, 0, 0, 0.047058824]), "light highlight is a faint black, not a solid block")
    check(near(darkHighlight.apply([0, 0, 0, 1]), [0.9375, 0.9375, 0.9375, 0.06666667]), "dark highlight is a faint white")

    // A label's filter: shifts the text colour and keeps its alpha.
    let darkLabel = VibrantMatrix([1, 0, 0, 0, 0.3, 0, 1, 0, 0, 0.3, 0, 0, 1, 0, 0.3, 0, 0, 0, 1, 0])
    check(near(darkLabel.apply([0.5, 0.5, 0.5, 0.5]), [0.8, 0.8, 0.8, 0.5]), "label matrix shifts colour, keeps alpha")
    check(near(darkLabel.apply([0.9, 0.9, 0.9, 1]), [1, 1, 1, 1]), "results clamp to 1")

    // A label recolours what lies beneath it (macOS 27, Settings window not frontmost): light text is the
    // backdrop minus 0.4, dark the backdrop plus 0.3, as measured in the real window.
    let lightLabel = VibrantMatrix([1, 0, 0, 0, -0.4, 0, 1, 0, 0, -0.4, 0, 0, 1, 0, -0.4, 0, 0, 0, 1, 0])
    let white: [Float] = [1, 1, 1]
    check(near(lightLabel.label(alpha: 1, below: [0, 0, 0, 0], background: white), [0.6, 0.6, 0.6, 1]),
          "light label on the clear sidebar: the background minus 0.4")
    check(near(darkLabel.label(alpha: 1, below: [0, 0, 0, 0], background: [0.12, 0.12, 0.12]), [0.42, 0.42, 0.42, 1]),
          "dark label: the background plus 0.3")
    // On the light highlight (black at 0.047 over white): about 0.95 beneath, so the label is about 0.55.
    let onHighlight = lightLabel.label(alpha: 1, below: [0, 0, 0, 0.047], background: white)
    check(abs(onHighlight[0] - 0.553) < 0.001 && onHighlight[3] == 1, "selected label on its highlight: \(onHighlight)")
    check(near(lightLabel.label(alpha: 0.5, below: [0, 0, 0, 0], background: white), [0.3, 0.3, 0.3, 0.5]),
          "antialiased edge: half the tint, half alpha")
    check(near(lightLabel.label(alpha: 0, below: [0.2, 0.2, 0.2, 0.5], background: white), [0.2, 0.2, 0.2, 0.5]),
          "no text, nothing changes")
    check(VibrantMatrix(filter: nil) == nil, "no filter, no matrix")
}
