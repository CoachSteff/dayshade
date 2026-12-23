// logos <out folder>: writes the two made-up brands of the demo film as SVG, with the wordmarks as outlines
// (no fonts needed where they are shown). Northwind Learning and Studio Lumen are invented for the film;
// neither is a real company.
import CoreText
import Foundation

func outline(_ text: String, font name: String, size: CGFloat, x: CGFloat, baseline: CGFloat, tracking: CGFloat = 0) -> (String, CGFloat) {
    let font = CTFontCreateWithName(name as CFString, size, nil)
    var d = "", pen = x
    for ch in text.utf16 {
        var c = ch, g = CGGlyph(0)
        CTFontGetGlyphsForCharacters(font, &c, &g, 1)
        var adv = CGSize.zero
        CTFontGetAdvancesForGlyphs(font, .horizontal, &g, &adv, 1)
        if let p = CTFontCreatePathForGlyph(font, g, nil) {
            // Glyphs are drawn y-up; SVG is y-down.
            var t = CGAffineTransform(a: 1, b: 0, c: 0, d: -1, tx: pen, ty: baseline)
            let moved = p.copy(using: &t)!
            moved.applyWithBlock { e in
                let pt = e.pointee.points
                func f(_ p: CGPoint) -> String { String(format: "%.2f %.2f", p.x, p.y) }
                switch e.pointee.type {
                case .moveToPoint: d += "M\(f(pt[0]))"
                case .addLineToPoint: d += "L\(f(pt[0]))"
                case .addQuadCurveToPoint: d += "Q\(f(pt[0])) \(f(pt[1]))"
                case .addCurveToPoint: d += "C\(f(pt[0])) \(f(pt[1])) \(f(pt[2]))"
                case .closeSubpath: d += "Z"
                @unknown default: break
                }
            }
        }
        pen += adv.width + tracking
    }
    return (d, pen - x - tracking)
}

let out = URL(fileURLWithPath: CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : ".")

// Northwind Learning: a teal compass needle pointing north-east in a ring, white wordmark.
do {
    let (w1, len1) = outline("NORTHWIND", font: "AvenirNext-DemiBold", size: 64, x: 0, baseline: 0, tracking: 6)
    let (w2, len2) = outline("LEARNING", font: "AvenirNext-Medium", size: 30, x: 0, baseline: 0, tracking: 14)
    let left: CGFloat = 170, width = left + max(len1, len2) + 10
    let (a, _) = outline("NORTHWIND", font: "AvenirNext-DemiBold", size: 64, x: left, baseline: 82, tracking: 6)
    let (b, _) = outline("LEARNING", font: "AvenirNext-Medium", size: 30, x: left + 2, baseline: 128, tracking: 14)
    _ = (w1, w2)
    let svg = """
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 \(Int(width)) 150" width="\(Int(width))" height="150">
      <circle cx="72" cy="75" r="62" fill="none" stroke="#3FC1C9" stroke-width="9"/>
      <path d="M112 35 L82 85 L62 65 Z" fill="#3FC1C9"/>
      <path d="M32 115 L82 85 L62 65 Z" fill="#E8F1F2" opacity="0.85"/>
      <circle cx="72" cy="75" r="5" fill="#14233A"/>
      <path fill="#F4F7F8" d="\(a)"/>
      <path fill="#9ED9DD" d="\(b)"/>
    </svg>
    """
    try! svg.write(to: out.appendingPathComponent("northwind-learning.svg"), atomically: true, encoding: .utf8)
}

// Studio Lumen: an amber rounded square holding a white lens, warm white wordmark.
do {
    let (_, len) = outline("Studio Lumen", font: "Futura-Medium", size: 70, x: 0, baseline: 0, tracking: 2)
    let left: CGFloat = 160, width = left + len + 10
    let (t, _) = outline("Studio Lumen", font: "Futura-Medium", size: 70, x: left, baseline: 98, tracking: 2)
    let svg = """
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 \(Int(width)) 150" width="\(Int(width))" height="150">
      <rect x="12" y="17" width="116" height="116" rx="30" fill="#F5A524"/>
      <circle cx="70" cy="75" r="34" fill="#FFF6EA"/>
      <circle cx="80" cy="65" r="12" fill="#F5A524"/>
      <path fill="#FFF6EA" d="\(t)"/>
    </svg>
    """
    try! svg.write(to: out.appendingPathComponent("studio-lumen.svg"), atomically: true, encoding: .utf8)
}
print("wrote", out.path)
