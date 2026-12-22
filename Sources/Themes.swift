import Foundation

/// A theme is seven time-of-day schemes (dawn to night) that the day cycle blends with the sun (B-043).
/// Classic keeps the original ids ("dawn", "morning", ...), so saved settings and edits carry over;
/// the other themes prefix theirs ("dune.dawn").
struct Theme: Identifiable {
    let id: String
    let name: String
    /// Seven schemes in `slots` order.
    let presets: [SchemePreset]
    /// Dark mode keeps each colour's hue (sand stays sand, moss stays moss) instead of Classic's jewel shift,
    /// which turns warm hues wine-rose and greens teal.
    let naturalNight: Bool

    /// The day cycle's positions, in the order every theme lists its schemes.
    static let slots = ["dawn", "morning", "midday", "afternoon", "golden", "dusk", "night"]
    static let slotNames = ["Dawn", "Morning", "Midday", "Afternoon", "Golden hour", "Dusk", "Night"]

    init(id: String, name: String, naturalNight: Bool = true, _ palettes: [[UInt32]]) {
        precondition(palettes.count == 7 && palettes.allSatisfy { $0.count == 9 }, "a theme is seven 3x3 schemes")
        self.id = id
        self.name = name
        self.naturalNight = naturalNight
        presets = zip(Self.slots, zip(Self.slotNames, palettes)).map { slot, named in
            SchemePreset(id: id == "classic" ? slot : "\(id).\(slot)", name: named.0, palette: Palette(named.1))
        }
    }

    private init(classic: [SchemePreset]) {
        id = "classic"; name = "Classic"; naturalNight = false; presets = classic
    }

    /// The id of this theme's scheme for a day-cycle slot ("night" in Dune is "dune.night").
    func schemeID(_ slot: String) -> String { id == "classic" ? slot : "\(id).\(slot)" }
    var schemeIDs: [String] { presets.map(\.id) }

    /// The slot ("golden") a built-in scheme id stands for, in whichever theme.
    static func slot(of schemeID: String) -> String? {
        let slot = schemeID.split(separator: ".").last.map(String.init) ?? schemeID
        return slots.contains(slot) && owner(of: schemeID) != nil ? slot : nil
    }

    /// The theme a built-in scheme belongs to; nil for a scheme of the user's own.
    static func owner(of schemeID: String) -> Theme? { all.first { $0.schemeIDs.contains(schemeID) } }

    /// The theme with `id`, or Classic for an unknown one.
    static func named(_ id: String) -> Theme { all.first { $0.id == id } ?? classic }

    static let classic = Theme(classic: Palette.presets)

    // Every palette is a 3x3 grid read row by row: the top row is the top edge of the screen, the middle colour
    // sits behind the logo. Like Classic, centres stay light to mid so the logo and its shadow read on top,
    // and night stays a mid tone the dark-mode deepening can take down further. Each Night keeps its theme's own
    // hue family (plum, sea blue, pine, slate, gold, meadow) so the themes stay apart after dark (B-045, tested).
    static let all: [Theme] = [
        classic,
        Theme(id: "dune", name: "Dune", [
            // dawn: lavender sky over rose and apricot sand
            [0x9B88E0, 0xBA93DE, 0xDDA1C8, 0xC9ADE2, 0xF5C1B2, 0xFDB192, 0xF7C88D, 0xFDB776, 0xF19B6C],
            // morning: soft blue over pale warm sand
            [0x76A6E3, 0x97B2DF, 0xBDBAD4, 0xDAC2A2, 0xE7CCA9, 0xE5BA85, 0xE8BE78, 0xE3AC60, 0xD89955],
            // midday: bleached sky, bright sand
            [0x56A8E3, 0x7EB4DE, 0xA7BFD7, 0xDCC59D, 0xE3CDAB, 0xE0BE83, 0xDCB26D, 0xE2BD7B, 0xD6A45B],
            // afternoon: warmer sand, ochre creeping in below
            [0x6FACE1, 0x95B5D8, 0xC4BAC4, 0xE6C48C, 0xECCC9C, 0xE8B268, 0xE0A04F, 0xE8AF5F, 0xD99145],
            // golden hour: ochre and amber under a lilac haze
            [0xBE9CDC, 0xE1A696, 0xF5A961, 0xF7B460, 0xFAC781, 0xF59849, 0xE88A38, 0xF39F4D, 0xDE7D3C],
            // dusk: violet sky above rose dunes
            [0x7F63D9, 0x9F63D3, 0xC66CC2, 0xAA81E0, 0xEE95AA, 0xF89D84, 0xDD8D8B, 0xF6A87C, 0xCA819D],
            // night: plum sky over wine-rose dunes
            [0x513D87, 0x673E8D, 0x7D418A, 0x705296, 0xA268A3, 0xA1568D, 0x934F71, 0xAA6078, 0x87497E],
        ]),
        Theme(id: "monochrome", name: "Monochrome", [
            // Neutral greys only (R = G = B), lighter towards midday, the centre a step lighter than its ring.
            [0x8E8E8E, 0x9C9C9C, 0xABABAB, 0xA4A4A4, 0xC2C2C2, 0xB6B6B6, 0xB8B8B8, 0xCBCBCB, 0xBDBDBD],
            [0x9E9E9E, 0xACACAC, 0xB8B8B8, 0xB1B1B1, 0xCACACA, 0xBEBEBE, 0xBFBFBF, 0xD0D0D0, 0xC3C3C3],
            [0xA2A2A2, 0xB0B0B0, 0xBBBBBB, 0xB3B3B3, 0xC9C9C9, 0xBDBDBD, 0xBFBFBF, 0xCDCDCD, 0xBCBCBC],
            [0xA2A2A2, 0xAFAFAF, 0xBCBCBC, 0xB3B3B3, 0xCACACA, 0xBDBDBD, 0xC0C0C0, 0xCECECE, 0xB9B9B9],
            [0x9A9A9A, 0xAAAAAA, 0xBCBCBC, 0xB0B0B0, 0xCDCDCD, 0xBDBDBD, 0xC2C2C2, 0xD2D2D2, 0xB6B6B6],
            [0x6A6A6A, 0x7A7A7A, 0x8A8A8A, 0x828282, 0x9E9E9E, 0x919191, 0x999999, 0xABABAB, 0x939393],
            [0x3E3E3E, 0x484848, 0x535353, 0x4E4E4E, 0x626262, 0x585858, 0x5C5C5C, 0x6A6A6A, 0x555555],
        ]),
        Theme(id: "ocean", name: "Ocean", [
            // dawn: periwinkle sky, shallows catching peach light
            [0x7990DB, 0x8FA6E3, 0xB2B2E2, 0x78CDD9, 0xB3D6E3, 0xE3BDC8, 0x3DB7C6, 0x7CCFD3, 0xE7C2B5],
            // morning: clear blue over aqua
            [0x5CA8EB, 0x72BCED, 0x99D2F0, 0x45C7D4, 0x9BDFE3, 0x7ACFE2, 0x12A9BE, 0x3ABFC9, 0x2398C3],
            // midday: bright sea, turquoise shallows
            [0x399FEF, 0x4CB5F0, 0x76CBF1, 0x17CACC, 0x8BE4DD, 0x37C0E1, 0x06A5B5, 0x03BBC2, 0x098DC8],
            // afternoon: deeper water, the light lower
            [0x499CE1, 0x5BB2E9, 0x6BC9EC, 0x1EBDCC, 0x77D9DB, 0x32AFD9, 0x0593B6, 0x15ABBE, 0x1A7EC3],
            // golden hour: a warm glow on the water line
            [0x5D90DE, 0x7AA8E1, 0xB4B6D7, 0x36B5C8, 0xA4D7CE, 0xE7C4A0, 0x0B91AC, 0x59B7B9, 0xDEAF8E],
            // dusk: deep blue with a violet edge
            [0x3E5FC4, 0x5963C6, 0x826FC5, 0x2490C3, 0x6A92CB, 0xBD8FB9, 0x0C8E9F, 0x36A1B2, 0x8A8CC2],
            // night: deep sea blue, petrol in the shallows
            [0x234993, 0x17559B, 0x13619D, 0x026C96, 0x2785A9, 0x0570A5, 0x036A79, 0x03758E, 0x02629C],
        ]),
        Theme(id: "forest", name: "Forest", [
            // dawn: misty lilac above, moss and fern below
            [0x8C9ECC, 0xA8AACB, 0xC5AFC1, 0x8BB9A1, 0xC3CEB2, 0xDEC3AD, 0x589D78, 0x82B389, 0xAEB98C],
            // morning: pale green light through the canopy
            [0x98C7C7, 0xB0D3C1, 0xC5DBB3, 0x78C098, 0xB3DFAD, 0x99CB8E, 0x44A46F, 0x65B478, 0x85B363],
            // midday: bright leaf greens
            [0x90D0BA, 0xA9DCB0, 0xC1DFA0, 0x5FC587, 0xA4E4A7, 0x81CC7F, 0x24A763, 0x47B568, 0x6CB053],
            // afternoon: deeper leaves, moss in the corners
            [0x87C9B3, 0xA0D5A5, 0xBAD994, 0x59BA83, 0x95DA9C, 0x7FC478, 0x2B9C63, 0x45AA65, 0x69A753],
            // golden hour: sun through leaves, moss and amber
            [0x99C3A0, 0xC0CD91, 0xDCC483, 0x6EB47A, 0xC3D590, 0xDFBD7D, 0x44945F, 0x82A95B, 0xBA9E51],
            // dusk: blue-violet above dark green
            [0x6C7FBD, 0x8483BC, 0xA58BB2, 0x459B8A, 0x88A7A2, 0xC09DA1, 0x2C816E, 0x578F79, 0x889078],
            // night: pine and dark teal
            [0x1A4D68, 0x15586A, 0x19636B, 0x006566, 0x3A7F7B, 0x1B7269, 0x036152, 0x1D6C5B, 0x035F5C],
        ]),
        Theme(id: "mountain", name: "Mountain", [
            // dawn: alpenglow pink on the snow, slate below
            [0x8389C9, 0xA095D0, 0xC9A0C5, 0xAFB3D6, 0xE9C6D2, 0xE1B8C4, 0x8290AE, 0xA9B0C4, 0x939CBA],
            // morning: cool blue sky, bright snow
            [0x7C9BC8, 0x93A9CD, 0xA7B4CF, 0xB5C2D2, 0xCBD2D9, 0xBDC6D1, 0x6C829D, 0x8496AC, 0x697A95],
            // midday: high blue, white snow, slate rock
            [0x568FD0, 0x72A1D0, 0x91B3D2, 0xB9C4CF, 0xCDD1D6, 0xBDC6D1, 0x70849A, 0x8898A9, 0x6B7C97],
            // afternoon: the snow greying a touch
            [0x6C99CD, 0x85A7CF, 0x9CB3D2, 0xB7C2D0, 0xCBD2D9, 0xB3BECE, 0x6C7E97, 0x8294AA, 0x677893],
            // golden hour: warm light on the peaks
            [0x8FA0D0, 0xB5A5CA, 0xDBB3A5, 0xD3C3CF, 0xE4CBBE, 0xE1BBAD, 0x7A85A2, 0x9D96A8, 0x96869B],
            // dusk: alpine violet
            [0x5C64BA, 0x7965BB, 0x9B6AB9, 0x898BC9, 0xC59EC3, 0xB58EBA, 0x5A6796, 0x7377A1, 0x6B6B9E],
            // night: slate and lavender, the snow faintly moonlit
            [0x3A4B7A, 0x4B5082, 0x5D5589, 0x57608C, 0x8281AB, 0x746998, 0x43507B, 0x5C5F86, 0x524B78],
        ]),
        Theme(id: "sunflower", name: "Sunflower", [
            // dawn: lilac sky, petals still pale
            [0x999BD1, 0xBAA2C8, 0xD8AEB5, 0xD9C396, 0xE9CD9D, 0xE7BA85, 0x97B675, 0xB6BD71, 0xD0B16A],
            // morning: soft blue over butter yellow and leaf green
            [0x7CB3D9, 0x99BFD2, 0xBACBBC, 0xDAC97E, 0xE0D198, 0xDBC166, 0x7FB157, 0x9DB852, 0xD2B84A],
            // midday: full yellow under a clear sky
            [0x69AFDF, 0x8FC1D7, 0xC3D1B0, 0xE6C24A, 0xEDD07C, 0xE6B53A, 0x6FB04A, 0x9CC04C, 0xE0AE30],
            // afternoon: deeper gold
            [0x7DB2DC, 0xA7C4C8, 0xD6CD98, 0xE4C144, 0xE8D07F, 0xE2B321, 0x6CA640, 0x94B444, 0xDCA22C],
            // golden hour: amber petals, darker leaves
            [0xAAB4D3, 0xE0C191, 0xEDB15F, 0xECBC39, 0xF1CD76, 0xEBA227, 0x6E9E48, 0xC89A3A, 0xD88A2C],
            // dusk: violet over burnt orange
            [0x7B75CC, 0xA878C0, 0xCF85AA, 0xD8A67A, 0xEFB87F, 0xE89E68, 0x6A8E56, 0x91905B, 0xB18650],
            // night: dim gold and amber fields under a plum edge
            [0x71497A, 0x935147, 0xA25E2B, 0xA26A07, 0xBA8E1C, 0xB47308, 0x76771A, 0x9E8000, 0xA25F12],
        ]),
        Theme(id: "greenfield", name: "Greenfield", [
            // dawn: soft sky over dewy grass
            [0x8899DA, 0xA4A9DB, 0xCAB2CE, 0xA9CCB4, 0xD5D3B4, 0xE1C2AC, 0x78BE7B, 0x98C682, 0xB8C987],
            // morning: blue sky, fresh grass
            [0x63ACE2, 0x83BAE1, 0xA3C6DC, 0x98CFB3, 0xC0DAB9, 0xABD2A9, 0x5AB360, 0x75BD63, 0x91C566],
            // midday: bright sky, vivid meadow
            [0x339BE3, 0x5DAEE1, 0x86BFE0, 0x89D2AD, 0xB8DBC3, 0x9BD69E, 0x37AF51, 0x58BB53, 0x7BC046],
            // afternoon: slightly warmer grass
            [0x54A8E2, 0x76B6E1, 0x98C6DB, 0x87D0AA, 0xB2DEBD, 0x9BD695, 0x3CAB53, 0x59B756, 0x7BBD4A],
            // golden hour: light gold on the grass
            [0x75A9DB, 0xAEB7CA, 0xDCBEA0, 0x9ECC95, 0xD1D79E, 0xDCC487, 0x56A94B, 0x8BB447, 0xB6B145],
            // dusk: violet sky over cooling green
            [0x6075CF, 0x7C74CF, 0xA384C4, 0x78A6CA, 0xAEA8C4, 0xD5A7B2, 0x3FA07D, 0x67A782, 0x919E86],
            // night: dark meadow greens under a blue-green sky
            [0x01605C, 0x046B53, 0x14764A, 0x287C42, 0x4D9351, 0x448335, 0x1E7729, 0x44842A, 0x40731A],
        ]),
    ]
}
