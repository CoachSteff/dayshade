# Re-test of v1.11.0 on a clean macOS 15, 2026-12-22

The public v1.11.0 release, installed from the DMG and from Homebrew in a virtual machine that never had Dayshade. Both installs work. One finding: `brew uninstall` leaves a running Dayshade open until you quit it.

## Setup

| | |
|---|---|
| Virtual machine | Tart 2.43.0, fresh clone of `ghcr.io/cirruslabs/macos-sequoia-vanilla:latest` |
| macOS | 15.7.7 (24G720), Apple silicon |
| Dayshade | 1.11.0 (216) |
| Homebrew | 7.0.22, installed in the VM for this test |
| Before the test | no Dayshade app and no Dayshade settings |

The image ships with Gatekeeper off, so it was turned on first:

```bash
sudo spctl --global-enable
spctl --status   # assessments enabled
```

## From the DMG: passed

```bash
curl -fL -o Dayshade.dmg https://github.com/CoachSteff/dayshade/releases/latest/download/Dayshade.dmg
xattr -w com.apple.quarantine "0083;<time>;Safari;<uuid>" Dayshade.dmg
shasum -a 256 Dayshade.dmg
spctl -a -t open --context context:primary-signature -vv Dayshade.dmg
xcrun stapler validate Dayshade.dmg
hdiutil attach -nobrowse Dayshade.dmg
ditto /Volumes/Dayshade/Dayshade.app /Applications/Dayshade.app
open /Applications/Dayshade.app
```

| Check | Result |
|---|---|
| SHA-256 | `beda2a85c7c5bbdf87a1f648f9f87104c9bedb9c357d14574862d25fb84461c5`, equal to the GitHub asset |
| Gatekeeper, DMG and app | accepted, `source=Notarized Developer ID` |
| Stapled ticket, DMG and app | `The validate action worked!` |
| Quarantine on the copied app | kept |
| First open | the standard dialog: "Dayshade" is an app downloaded from the Internet, Apple checked it and found no malicious software. **Open** starts it |
| Version in Settings › About | 1.11.0 (216) |
| Logo | the neutral "Your Logo" on the desktop, and the only one in Settings › Logos. No CoachSteff or THOC logo |

## From Homebrew: passed, with one finding

Run in the same VM, after quitting Dayshade and deleting the copy above.

```bash
brew install --cask coachsteff/tap/dayshade
open /Applications/Dayshade.app
brew uninstall --cask dayshade
```

| Check | Result |
|---|---|
| Install | exit 0, `brew list --cask --versions` shows `dayshade 1.11.0`, same SHA-256 as above |
| Gatekeeper | accepted, `source=Notarized Developer ID` |
| First open | the same standard dialog, naming Homebrew Cask as the source. **Open** starts it, with "Your Logo" on the desktop |
| Uninstall | exit 0, no app in `/Applications` or `~/Applications`, no listed cask |

**Finding:** Dayshade was running during the uninstall and kept running afterwards, wallpaper and menu bar icon included, although the app was gone from disk. Quitting it ended it. The cask has no `uninstall quit:` line; adding `uninstall quit: "io.github.coachsteff.dayshade"` is the likely fix, not tested here.

## Limits of this test

- The quarantine flag was set by hand, in the form Safari uses, and the app was copied with `ditto` instead of dragged in Finder.
- Settings and About were checked on the DMG copy only, after a restart of the VM.
- The Homebrew install followed the DMG test in the same VM, so it was not the first Dayshade on that system.
- Not tested: location, open at login, dark mode, `brew upgrade`, `brew uninstall --zap`.

The clone was deleted after the test.
