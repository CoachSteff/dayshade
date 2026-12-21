import Foundation

@MainActor func aboutTests() {
    let info = AboutInfo(info: ["CFBundleName": "Dayshade", "CFBundleShortVersionString": "9.8.7", "CFBundleVersion": "321"])
    check(info.version == "9.8.7", "version comes from the info dictionary")
    check(info.build == "321", "build comes from the info dictionary")
    check(info.versionLine == "Version 9.8.7 (321)", "version line shows version and build")
    check(info.name == "Dayshade", "name comes from the info dictionary")
    check(AboutInfo(info: [:]).version == "?", "missing version does not invent one")

    let credits = AboutInfo.credits
    check(AboutInfo.signature == "Designed by CoachSteff", "signature wording")
    check(AboutInfo.copyright == "© 2026 Steff Vanhaverbeke", "copyright wording")
    check(AboutInfo.tagline.hasPrefix("A living wallpaper"), "tagline")
    check(AboutInfo.licence.contains("GNU Affero General Public License, version 3 or later"), "AGPL v3-or-later")
    check(AboutInfo.licence.contains("CC BY-SA 4.0"), "CC BY-SA 4.0")
    check(AboutInfo.logoExclusion == "The CoachSteff and The House of Coaching logos are not covered by these licences.", "logo exclusion")
    for fact in [AboutInfo.tagline, AboutInfo.signature, AboutInfo.copyright, AboutInfo.licence, AboutInfo.logoExclusion,
                 "dayshade.coachsteff.live", "github.com/CoachSteff/dayshade"] {
        check(credits.contains(fact), "menu credits contain: \(fact)")
    }

    check(AboutInfo.designer.url.absoluteString == "https://coachsteff.live", "designer link")
    check(AboutInfo.website.url.absoluteString == "https://dayshade.coachsteff.live", "website link")
    check(AboutInfo.source.url.absoluteString == "https://github.com/CoachSteff/dayshade", "source link")
    check(AboutInfo.codeLicence.url.absoluteString == "https://github.com/CoachSteff/dayshade/blob/main/LICENSE", "code licence link")
    check(AboutInfo.docsLicence.url.absoluteString == "https://github.com/CoachSteff/dayshade/blob/main/LICENSE-DOCS", "docs licence link")
}
