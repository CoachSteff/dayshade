import Foundation

@MainActor func importTests() {
    let nine = ["00CABF", "0EB6D6", "1894E9", "49F2C7", "AAE6DA", "8F88F1", "A1FCFE", "BBA0FB", "BD5EFA"]
    let enc = JSONEncoder()
    enc.outputFormatting = [.prettyPrinted, .sortedKeys]
    func encode<T: Encodable>(_ v: T) -> Data { (try? enc.encode(v)) ?? Data() }

    let one = SchemeFile(name: "Sea", colors: nine)
    let r1 = SchemeImport.parse(encode(one), fileName: "a.json")
    check(r1.schemes.count == 1 && r1.skips.isEmpty, "single exported file imports")
    check(r1.schemes.first?.name == "Sea" && r1.schemes.first?.colors == nine, "single file unchanged")

    let list = [one, SchemeFile(name: "Two", colors: nine.reversed())]
    let r2 = SchemeImport.parse(encode(list), fileName: "b.json")
    check(r2.skips.isEmpty && r2.schemes.map(\.name) == ["Sea", "Two"], "list file imports")
    check(r2.schemes[1].colors == Array(nine.reversed()), "list file unchanged")

    func skipped(_ colors: [String]) -> Bool {
        let r = SchemeImport.parse(encode(SchemeFile(name: "X", colors: colors)), fileName: "x.json")
        return r.schemes.isEmpty && r.skips.count == 1
    }
    check(skipped(Array(nine.prefix(8))), "8 colours rejected")
    check(skipped(nine + ["112233"]), "10 colours rejected")
    check(skipped(Array(nine.prefix(8)) + ["GGGGGG"]), "GGGGGG rejected")
    check(skipped(Array(nine.prefix(8)) + ["12345"]), "12345 rejected")
    check(skipped(Array(nine.prefix(8)) + ["#1234567"]), "#1234567 rejected")
    check(skipped(Array(nine.prefix(8)) + [" 123456"]), "whitespace rejected")
    check(skipped([]), "empty colours rejected")

    let loose = SchemeImport.parse(encode(SchemeFile(name: "L", colors: nine.map { "#" + $0.lowercased() })), fileName: "l.json")
    check(loose.schemes.first?.colors == nine, "# and lowercase accepted, normalised")

    let mixed = [one, SchemeFile(name: "Short", colors: Array(nine.prefix(8))),
                 SchemeFile(name: "Bad", colors: Array(nine.prefix(8)) + ["GGGGGG"]), SchemeFile(name: "Ok", colors: nine)]
    let r3 = SchemeImport.parse(encode(mixed), fileName: "m.json")
    check(r3.schemes.map(\.name) == ["Sea", "Ok"], "mixed list imports only valid schemes")
    check(r3.skips.count == 2 && r3.skips[0].line.contains("scheme 2 (Short)") && r3.skips[0].line.contains("8 colours"), "skip names position and count")
    check(r3.skips[1].line.contains("scheme 3 (Bad)") && r3.skips[1].line.contains("colour 9"), "skip names bad entry")

    let junk = SchemeImport.parse(Data("nope".utf8), fileName: "j.json")
    check(junk.schemes.isEmpty && junk.skips.first?.line == "j.json: not valid JSON", "invalid JSON named as skipped")
    let empty = SchemeImport.parse(Data("[]".utf8), fileName: "e.json")
    check(empty.schemes.isEmpty && empty.skips.isEmpty, "empty list: nothing, no skips")
    let noName = SchemeImport.parse(Data("{\"colors\": []}".utf8), fileName: "n.json")
    check(noName.schemes.isEmpty && noName.skips.count == 1, "missing name skipped")
    let blankName = SchemeImport.parse(encode(SchemeFile(name: "", colors: nine)), fileName: "q.json")
    check(blankName.schemes.count == 1, "empty name kept")
}
