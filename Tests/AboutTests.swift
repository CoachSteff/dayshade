import Foundation

@MainActor func aboutTests() {
    let info = AboutInfo(info: ["CFBundleName": "Dayshade", "CFBundleShortVersionString": "9.8.7", "CFBundleVersion": "321"])
    check(info.version == "9.8.7", "version comes from the info dictionary")
    check(info.build == "321", "build comes from the info dictionary")
    check(info.versionLine == "Version 9.8.7 (321)", "version line shows version and build")
    check(info.name == "Dayshade", "name comes from the info dictionary")
    check(AboutInfo(info: [:]).version == "?", "missing version does not invent one")

    check(AboutInfo.signature == "Designed by CoachSteff", "signature wording")
    check(AboutInfo.copyright == "© 2026 Steff Vanhaverbeke", "copyright wording")
    check(AboutInfo.tagline.hasPrefix("A living wallpaper"), "tagline")
    check(AboutInfo.licence.contains("GNU Affero General Public License, version 3 or later"), "AGPL v3-or-later")
    check(AboutInfo.licence.contains("CC BY-SA 4.0"), "CC BY-SA 4.0")
    check(AboutInfo.logoExclusion == "The CoachSteff and The House of Coaching logos are not covered by these licences.", "logo exclusion")
    // What the standard About panel showed before B-038 (Info.plist copyright included) is in the About pane.
    check(AboutInfo.copyright.contains("Steff Vanhaverbeke") && AboutInfo.licence.contains("GNU Affero"), "Info.plist copyright and licence")
    check(AboutInfo.website.display == "dayshade.coachsteff.live" && AboutInfo.source.display == "github.com/CoachSteff/dayshade",
          "website and source links the panel's credits listed")

    check(AboutInfo.designer.url.absoluteString == "https://coachsteff.live", "designer link")
    check(AboutInfo.website.url.absoluteString == "https://dayshade.coachsteff.live", "website link")
    check(AboutInfo.source.url.absoluteString == "https://github.com/CoachSteff/dayshade", "source link")
    check(AboutInfo.codeLicence.url.absoluteString == "https://github.com/CoachSteff/dayshade/blob/main/LICENSE", "code licence link")
    check(AboutInfo.docsLicence.url.absoluteString == "https://github.com/CoachSteff/dayshade/blob/main/LICENSE-DOCS", "docs licence link")
}
