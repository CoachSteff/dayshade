import Foundation

func motionTests() {
    func load(_ json: String) -> Double { WallSettings.decoded(from: Data(json.utf8)).motion }
    check(WallSettings.maxMotion == 5, "motion tops out at 500%")
    for v in ["0", "0.5", "1", "2.5", "3", "4.2", "5"] {
        check(load("{\"motion\": \(v)}") == Double(v)!, "saved motion \(v) loads unchanged")
    }
    check(load(#"{"motion": 7}"#) == 5, "motion above 5 is clamped to 5")
    check(load(#"{"motion": 1000}"#) == 5, "a huge motion is clamped to 5")
    check(load(#"{"motion": -1}"#) == 0, "negative motion is clamped to 0")
    check(load("{}") == 1, "missing motion keeps the default 100%")
}
