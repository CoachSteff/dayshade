import Foundation

/// The facts the About panel (menu) and the About pane (Settings) both show, in one place.
/// Version and build come from the bundle's info dictionary, which `build.sh` writes.
struct AboutInfo {
    struct Link: Equatable {
        let title: String
        let display: String
        let url: URL
    }

    let name: String
    let version: String
    let build: String

    init(info: [String: Any]) {
        name = info["CFBundleName"] as? String ?? "Dayshade"
        version = info["CFBundleShortVersionString"] as? String ?? "?"
        build = info["CFBundleVersion"] as? String ?? "?"
    }

    static var current: AboutInfo { AboutInfo(info: Bundle.main.infoDictionary ?? [:]) }

    var versionLine: String { "Version \(version) (\(build))" }

    static let tagline = "A living wallpaper: soft gradients that follow the sun and your light or dark mode."
    static let signaturePrefix = "Designed by"
    static var signature: String { "\(signaturePrefix) \(designer.title)" }
    static let copyright = "© 2026 Steff Vanhaverbeke"
    static let licence = "Copyleft: the code is free software under the GNU Affero General Public License, version 3 or later; the documentation and images under CC BY-SA 4.0. You may use, study, share and change them, as long as what you share stays under the same licence."
    static let logoExclusion = "The CoachSteff and The House of Coaching logos are not covered by these licences."

    static let designer = Link(title: "CoachSteff", display: "coachsteff.live",
                               url: URL(string: "https://coachsteff.live")!)
    static let website = Link(title: "Website", display: "dayshade.coachsteff.live",
                              url: URL(string: "https://dayshade.coachsteff.live")!)
    static let source = Link(title: "Source code", display: "github.com/CoachSteff/dayshade",
                             url: URL(string: "https://github.com/CoachSteff/dayshade")!)
    static let codeLicence = Link(title: "Code licence", display: "AGPL-3.0",
                                  url: URL(string: "https://github.com/CoachSteff/dayshade/blob/main/LICENSE")!)
    static let docsLicence = Link(title: "Docs and images licence", display: "CC BY-SA 4.0",
                                  url: URL(string: "https://github.com/CoachSteff/dayshade/blob/main/LICENSE-DOCS")!)

    /// The credits text of the menu's About panel, paragraph by paragraph.
    static var credits: String {
        """
        \(tagline)

        \(signature). \(copyright).

        \(licence)

        \(logoExclusion)

        \(website.title): \(website.display)

        \(source.title): \(source.display)
        """
    }
}
