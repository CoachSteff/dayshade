import Foundation

@MainActor func feedbackTests() {
    check(Feedback.bugReportURL(appVersion: "1.11.0", macOSVersion: "27.0.1").absoluteString
          == "https://github.com/CoachSteff/feedback/issues/new?template=bug-report.yml&labels=bug,dayshade&app-version=1.11.0&macos-version=27.0.1",
          "bug report URL for a version pair")
    check(Feedback.bugReportURL(appVersion: "2.0 beta&x=1", macOSVersion: "?").absoluteString
          .hasSuffix("&app-version=2.0%20beta%26x%3D1&macos-version=%3F"), "values are percent-encoded")
    check(Feedback.versionString(OperatingSystemVersion(majorVersion: 27, minorVersion: 0, patchVersion: 1)) == "27.0.1",
          "patch version shown")
    check(Feedback.versionString(OperatingSystemVersion(majorVersion: 15, minorVersion: 0, patchVersion: 0)) == "15.0",
          "a zero patch version is left out")
}
