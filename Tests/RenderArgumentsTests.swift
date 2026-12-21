import Foundation

@MainActor func renderArgumentsTests() {
    func parse(_ args: [String]) -> Result<RenderRequest, RenderArgumentError>? {
        parseRenderArguments(["Dayshade"] + args)
    }
    func request(_ args: [String]) -> RenderRequest? {
        if case .success(let r)? = parse(args) { return r }
        return nil
    }
    func failure(_ args: [String]) -> RenderArgumentError? {
        if case .failure(let e)? = parse(args) { return e }
        return nil
    }

    // Absent --render leaves the normal launch alone.
    check(parse(["--dark", "--size", "640x400"]) == nil, "no --render means no render request")
    check(parse([]) == nil, "empty arguments mean no render request")

    // Valid requests.
    check(request(["--render", "out.png"])
          == RenderRequest(path: "out.png", hour: nil, dark: false, width: 2560, height: 1600),
          "defaults are 2560x1600, light, no hour")
    check(request(["--render", "out.png", "--hour", "7.5", "--dark", "--size", "640x400"])
          == RenderRequest(path: "out.png", hour: 7.5, dark: true, width: 640, height: 400),
          "all options parse")
    check(request(["--size", "640x400", "--render", "a/b.png"])
          == RenderRequest(path: "a/b.png", hour: nil, dark: false, width: 640, height: 400),
          "options may come before --render")
    check(request(["--render", "out.png", "--hour", "0"])?.hour == 0, "hour 0 is a valid hour")
    check(request(["--render", "out.png", "--theme", "dune"])?.theme == "dune", "--theme picks a theme")
    check(request(["--render", "out.png"])?.theme == nil, "no --theme keeps the saved scheme")
    check(failure(["--render", "out.png", "--theme", "lava"]) == .invalidTheme("lava"), "an unknown theme is refused")
    check(failure(["--render", "out.png", "--theme"]) == .missingValue("--theme"), "--theme with no value")

    // Missing path.
    check(failure(["--render"]) == .missingPath, "--render with no path is a missing path")
    check(failure(["--render", "--dark"]) == .missingPath, "--render followed by a flag is a missing path")
    check(failure(["--render", "-x.png"]) == .missingPath, "--render followed by a dash argument is a missing path")

    // Missing values for options.
    check(failure(["--render", "out.png", "--size"]) == .missingValue("--size"), "--size with no value")
    check(failure(["--render", "out.png", "--hour"]) == .missingValue("--hour"), "--hour with no value")

    // Bad --size values.
    for raw in ["abc", "640", "640x", "x400", "0x400", "-5x400", "640x400x3", "640X400", "infx400", "NaNx400", "640x-0"] {
        check(failure(["--render", "out.png", "--size", raw]) == .invalidSize(raw),
              "--size \(raw) is rejected")
    }
    check(failure(["--render", "out.png", "--size", "--dark"]) == .invalidSize("--dark"),
          "--size followed by a flag is rejected")

    // Bad --hour values.
    check(failure(["--render", "out.png", "--hour", "abc"]) == .invalidHour("abc"), "--hour abc is rejected")
    check(failure(["--render", "out.png", "--hour", "--dark"]) == .invalidHour("--dark"),
          "--hour followed by a flag is rejected")
    check(failure(["--render", "out.png", "--hour", "nan"]) == .invalidHour("nan"), "--hour nan is rejected")

    // Messages name the bad input so the stderr line is useful.
    check(RenderArgumentError.invalidSize("640").message.contains("'640'"), "size message quotes the input")
    check(RenderArgumentError.invalidHour("abc").message.contains("'abc'"), "hour message quotes the input")
    check(!RenderArgumentError.missingPath.message.isEmpty, "missing path has a message")
}
