# Building

Dayshade is plain Swift and SwiftUI with no packages, compiled by `swiftc` from `build.sh`. There are no dependencies to download. How the code fits together is in [Architecture](ARCHITECTURE.md).

You need the Xcode command line tools (`xcode-select --install`) and a Mac that meets the [requirements](../README.md#minimum-requirements).

## Build and install

```bash
git clone https://github.com/CoachSteff/dayshade.git
cd dayshade && ./build.sh install
```

`./build.sh` compiles the app into `build/Dayshade.app` and signs it ad hoc, so it needs no credentials. With `install` it also copies the app to `~/Applications` and starts it.

The version number lives in `build.sh`. What changed per version is in the [changelog](../CHANGELOG.md).

## Tests

```bash
./test.sh
```

This compiles the sources without `main.swift` together with `Tests/*.swift` and runs the checks. It also checks the [badges](#badges), the [press kit](#press-kit) and the tap update, and exits non-zero when any check fails.

Each `Tests/<Area>Tests.swift` holds one function that calls `check`, listed in `Tests/main.swift`. Keep logic that can be tested out of the views and out of `main.swift`, so the tests reach it.

For checks by eye, see the [command line](command-line.md).

## Release build

`./build.sh release` builds the same app, signed and notarized with a Developer ID you supply. It needs two values:

| Variable | Value |
|---|---|
| `DAYSHADE_SIGN_IDENTITY` | The name of your Developer ID signing identity, as `security find-identity -v -p codesigning` lists it |
| `DAYSHADE_NOTARY_PROFILE` | The name of a notarytool profile in your keychain |

Set them in the environment, or in a git-ignored file `.release.env` in the repository root:

```bash
DAYSHADE_SIGN_IDENTITY="<your signing identity>"
DAYSHADE_NOTARY_PROFILE="<your profile name>"
```

When one is missing, the release build stops with a message that names it and points to this page. You make a notarytool profile once, from an App Store Connect API key:

```bash
xcrun notarytool store-credentials <profile name> --key <AuthKey.p8> --key-id <key id> --issuer <issuer id>
```

**What it does.** It signs the app with the hardened runtime, has Apple notarize it and staples the ticket. It stops at the first step that fails. Add `install` to install that copy too. The result is:

- `build/Dayshade-<version>.dmg`: the app and an Applications shortcut, itself signed, notarized and stapled
- `build/Dayshade-<version>.zip`

**Entitlements.** `Resources/Dayshade.entitlements` grants the hardened runtime access to Location Services. Without it the location prompt never appears.

**To check a result.** `spctl` should say `source=Notarized Developer ID`, and `stapler` should pass:

```bash
spctl --assess --type execute -vv build/Dayshade.app
xcrun stapler validate build/Dayshade.app
```

## Publishing a release

1. Raise `VERSION` in `build.sh`. Before the release commit, run `swift tools/badges.swift` and then `tools/press-kit.sh`.
2. Run `./build.sh release`, then tag the release.
3. Run `gh release create vX.Y.Z` with three files: `Dayshade.dmg`, `Dayshade-X.Y.Z.dmg` and `Dayshade-X.Y.Z.zip`. The first needs exactly that name: the download link on the website and in the README, `releases/latest/download/Dayshade.dmg`, depends on it.
4. Push the [Homebrew tap](#homebrew-cask), after the release is public.
5. Deploy the [website](#website).

## Homebrew cask

`./build.sh release` also writes the new version and the DMG's sha256 into `Casks/dayshade.rb` of the Homebrew tap and commits it there (`tools/update-tap.sh`). The tap is the checkout of `CoachSteff/homebrew-tap` next to this repository (`../homebrew-tap`; `DAYSHADE_TAP_DIR` overrides it). The release fails early when that checkout is missing, fails at the end when the update fails, and never pushes.

Push it with `git -C ../homebrew-tap push`. The cask points at the release's DMG, so the tap must not go live first.

## Website

`website/` is the site at [dayshade.coachsteff.live](https://dayshade.coachsteff.live). `tools/deploy-website.sh` publishes it and checks that the live site matches `website/`, shows the version and has the download link. Run it after every release and every change in `website/`. `tools/deploy-website.sh --check` only checks.

## Badges

The badges at the top of the README and the pills on the website come from one list in `tools/badges.swift`. The release pill takes its version from `build.sh`. After changing either, run:

```bash
swift tools/badges.swift
```

It also writes the version into the press page. `./test.sh` fails while they are out of step.

## Press kit

`tools/press-kit.sh` builds the press kit zip from the page in `website/press/`. Run it after `tools/badges.swift` or a change to that page. `./test.sh` fails while the zip is out of step.
