# Re-test of v1.11.1 on a clean macOS 15, 2026-12-22

The public v1.11.1 release, installed from the DMG and from Homebrew in a virtual machine that never had Dayshade. Both installs work. "Send Feedback…" opens the Dayshade bug form with both versions filled in (B-065), and `brew uninstall` now quits a running Dayshade (B-066), which v1.11.0 did not.

## Setup

| | |
|---|---|
| Virtual machine | Tart 2.43.0, fresh clone of `ghcr.io/cirruslabs/macos-sequoia-vanilla:latest`, random MAC address |
| macOS | 15.7.7 (24G720), Apple silicon |
| Dayshade | 1.11.1 (263) |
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
| SHA-256 | `bf42dce73bfa5f875e6ff61069d7dfbcbb119c23f253b24b9136fd119f4efb06`, equal to the GitHub asset |
| Gatekeeper, DMG and app | accepted, `source=Notarized Developer ID` |
| Stapled ticket, DMG and app | `The validate action worked!` |
| Quarantine on the copied app | kept |
| First open | the standard dialog: "Dayshade" is an app downloaded from the Internet, Apple checked it for malicious software and none was detected. **Open** starts it |
| Version in Settings › About | 1.11.1 (263) |
| Logo | the neutral "Your Logo" on the desktop, and the only one in Settings › Logos |

## Send Feedback… (B-065): passed

Choosing **Send Feedback…** in the menu bar menu opened Safari on GitHub's sign-in page, because the VM is not signed in. The address, copied from Safari's address bar and decoded:

```
https://github.com/login?return_to=https://github.com/CoachSteff/feedback/issues/new?template=bug-report-dayshade.yml&app-version=1.11.1&macos-version=15.7.7
```

So the app asks for the Dayshade form and passes its own version and the macOS version.

## From Homebrew (B-066): passed

Run in the same VM, after quitting Dayshade from its menu and deleting the copy above.

```bash
brew install --cask coachsteff/tap/dayshade
open /Applications/Dayshade.app
pgrep -x Dayshade
brew uninstall --cask dayshade
```

| Check | Result |
|---|---|
| Install | exit 0, `brew list --cask --versions` shows `dayshade 1.11.1`, same SHA-256 as above |
| Gatekeeper | accepted, `source=Notarized Developer ID` |
| First open | the same standard dialog, naming Homebrew Cask as the source. **Open** starts it, with "Your Logo" on the desktop |
| Running before the uninstall | yes, one process, wallpaper and menu bar icon visible |
| Uninstall | exit 0, `Quitting application 'io.github.coachsteff.dayshade'...` and `quit successfully` |
| After the uninstall | no process, no wallpaper or menu bar icon, no app in `/Applications` or `~/Applications`, no listed cask |

## Limits of this test

- The quarantine flag was set by hand, in the form Safari uses, and the app was copied with `ditto` instead of dragged in Finder. macOS therefore ran the DMG copy from a temporary read-only location (App Translocation).
- Nobody signed in to GitHub, so the form itself, with its fields filled in, was not seen. The "Report a bug" link in Settings › About was not clicked.
- Settings and About were checked on the DMG copy only.
- The Homebrew install followed the DMG test in the same VM, so it was not the first Dayshade on that system.
- Not tested: location, open at login, dark mode, `brew upgrade` (including from 1.11.0), `brew uninstall --zap`.

The clone was deleted after the test.
