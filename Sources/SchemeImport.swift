import Foundation

/// Validates colour scheme files before they are imported. Pure: no UI, no settings.
/// A colour is six hex digits with an optional leading `#`; whitespace is not trimmed (rejected).
/// A scheme is valid with exactly nine valid colours. Stored schemes load through
/// `Palette(hexStrings:)` and are not affected.
enum SchemeImport {
    struct Skip: Equatable {
        let source: String   // file name, optionally with scheme name or position
        let reason: String
        var line: String { "\(source): \(reason)" }
    }

    struct Result {
        var schemes: [SchemeFile] = []
        var skips: [Skip] = []
    }

    /// Normalised (uppercase, no `#`) colour, or nil when not six hex digits.
    static func normalisedHex(_ s: String) -> String? {
        let body = s.hasPrefix("#") ? String(s.dropFirst()) : s
        guard body.utf8.count == 6, body.utf8.allSatisfy({ $0.isASCIIHexDigit }) else { return nil }
        return body.uppercased()
    }

    /// Why these colours do not make a scheme, or nil when they do.
    static func problem(with colors: [String]) -> String? {
        if colors.count != 9 { return "has \(colors.count) colours, needs exactly 9" }
        if let i = colors.firstIndex(where: { normalisedHex($0) == nil }) {
            return "colour \(i + 1) (\"\(colors[i])\") is not a colour, use six hex digits like 00CABF"
        }
        return nil
    }

    /// Reads one file's data: a single scheme object or a list, as written by Export.
    static func parse(_ data: Data, fileName: String) -> Result {
        var result = Result()
        guard let json = try? JSONSerialization.jsonObject(with: data) else {
            result.skips.append(Skip(source: fileName, reason: "not valid JSON"))
            return result
        }
        let isList = json is [Any]
        let items: [Any]
        if let list = json as? [Any] { items = list } else if json is [String: Any] { items = [json] } else {
            result.skips.append(Skip(source: fileName, reason: "not a scheme or a list of schemes"))
            return result
        }
        for (i, item) in items.enumerated() {
            guard let dict = item as? [String: Any], let name = dict["name"] as? String,
                  let colors = dict["colors"] as? [String] else {
                let label = isList ? "\(fileName), scheme \(i + 1)" : fileName
                result.skips.append(Skip(source: label, reason: "needs a \"name\" and a \"colors\" list of strings"))
                continue
            }
            let label = isList ? "\(fileName), scheme \(i + 1) (\(name))" : "\(fileName) (\(name))"
            if let why = problem(with: colors) {
                result.skips.append(Skip(source: label, reason: why))
            } else {
                result.schemes.append(SchemeFile(name: name, colors: colors.compactMap(normalisedHex)))
            }
        }
        return result
    }
}

private extension UInt8 {
    var isASCIIHexDigit: Bool {
        (0x30...0x39).contains(self) || (0x41...0x46).contains(self) || (0x61...0x66).contains(self)
    }
}
