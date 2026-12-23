<p align="center">
  <img src="Resources/icon-1024.png" alt="Dayshade icon: a sun on the horizon over a dusk gradient" width="128">
</p>

<h1 align="center">Dayshade</h1>

<p align="center">
  A calm, branded desktop for every screen you share. By Steff Vanhaverbeke, <a href="https://coachsteff.live">CoachSteff.live</a>.
</p>

<p align="center">
  <!-- badges:start -->
  <a href="https://github.com/CoachSteff/dayshade/releases"><img alt="Release" src="https://img.shields.io/github/v/release/CoachSteff/dayshade?label=release"></a>
  <a href="LICENSE"><img alt="Code licence: AGPL-3.0-or-later" src="https://img.shields.io/badge/code-AGPL--3.0--or--later-blue"></a>
  <a href="LICENSE-DOCS"><img alt="Docs licence: CC BY-SA 4.0" src="https://img.shields.io/badge/docs-CC%20BY--SA%204.0-lightgrey"></a>
  <a href="TRADEMARKS.md"><img alt="Brand: all rights reserved" src="https://img.shields.io/badge/brand-all%20rights%20reserved-393939"></a>
  <a href="CONTRIBUTING.md"><img alt="Purpose: educational example" src="https://img.shields.io/badge/purpose-educational%20example-393939"></a>
  <a href="CONTRIBUTING.md"><img alt="Contributions: not accepted" src="https://img.shields.io/badge/contributions-not%20accepted-393939"></a>
  <br>
  <img alt="macOS 15+" src="https://img.shields.io/badge/macOS-15%2B-000000?logo=apple&logoColor=white">
  <img alt="Swift and SwiftUI" src="https://img.shields.io/badge/Swift-SwiftUI-F05138?logo=swift&logoColor=white">
  <a href="CHANGELOG.md"><img alt="Keep a Changelog" src="https://img.shields.io/badge/changelog-keep%20a%20changelog-393939"></a>
  <!-- badges:end -->
</p>

> **An educational example, not a project to contribute to.** Dayshade is published so you can read it, copy it and adapt it under its licences, without the CoachSteff brand ([TRADEMARKS.md](TRADEMARKS.md)). [Report a bug](https://github.com/CoachSteff/feedback/issues/new?template=bug-report-dayshade.yml) or [suggest an idea](https://github.com/CoachSteff/feedback/issues/new?template=idea-dayshade.yml) in the feedback channel. Please do not open pull requests; they are closed without review. See [CONTRIBUTING.md](CONTRIBUTING.md).

Dayshade is a calm, branded desktop for every screen you share: a living wallpaper for macOS. Soft mesh gradients drift slowly behind your desktop icons, their colours follow the sun where you are, and they deepen when your Mac switches to dark mode.

![Dayshade in ten seconds: a Mac desktop full of files, one click on Hide Desktop Icons in the menu bar and the files are gone, the wallpaper colours run from dawn to night (sped up), and the logo moves across the wallpaper as it is dragged on the grid in Settings](docs/images/dayshade-demo.gif)

| Dawn, light mode | Midday, light mode |
|---|---|
| ![Dawn in light mode](docs/images/dawn-light.jpg) | ![Midday in light mode](docs/images/midday-light.jpg) |
| **Dusk, dark mode** | **Night, dark mode** |
| ![Dusk in dark mode](docs/images/dusk-dark.jpg) | ![Night in dark mode](docs/images/night-dark.jpg) |

## What it does

- **Follows the day.** The colours move through seven schemes with the real position of the sun: night, dawn, morning, midday, afternoon, golden hour and dusk. A winter day in Belgium looks softer than a summer one, because the sun stays lower.
- **Themes for the day.** Eight themes each bring their own seven schemes: Classic (the original colours), Dune (sand, ochre and dusk violet), Monochrome (neutral greys only), Ocean (teals and deep blues), Forest (greens and moss), Mountain (slate, snow and alpine dusk), Sunflower (yellows and warm greens) and Greenfield (fresh greens and sky). Whichever you pick still shades with the sun.
- **Follows light and dark mode.** Dark mode uses deep versions of every scheme (jewel tones for Classic; the other themes keep their own hues, and Monochrome stays grey) and crossfades when macOS switches.
- **Your colour schemes.** Edit the built-in schemes, add as many of your own as you like, and share them as small JSON files.
- **Logos.** A neutral "Your Logo" placeholder is in by default. Add your own marks (SVG, PDF or PNG) and place each one on a grid.
- **Bars and shelves.** Glassy panels on the wallpaper: a strip under the menu bar, a shelf behind the Dock, or zones for files on your desktop.
- **A clean screen for presenting.** One click hides the desktop icons on every display, so a screen share or a projector shows the wallpaper and your logos instead of forty files and a folder called *temp*.
- **Light on your Mac.** It draws nothing while the screen sleeps or a full-screen app covers it, and slows down in Low Power Mode. On an M2 Max with two displays it used about 5% of one CPU core ([FAQ](#faq)).

It runs as a small menu bar app. It sits at desktop level, so your desktop icons, Finder and every window stay on top, and clicks go straight through to the desktop. Turn on *Hide Desktop Icons* and it covers the icons too, until you turn it off or quit.

## Requirements

- macOS 15 Sequoia or later, on Apple silicon
- Xcode command line tools, only to build it yourself (`xcode-select --install`)

## Install

**[Download Dayshade for Mac](https://github.com/CoachSteff/dayshade/releases/latest/download/Dayshade.dmg)** (always the latest version, signed and notarized by Apple). Open `Dayshade.dmg`, drag Dayshade onto Applications and open it from there. The first time, macOS asks whether to open an app downloaded from the internet; click **Open**. Older versions are on the [releases page](https://github.com/CoachSteff/dayshade/releases).

### Install with Homebrew

```bash
brew tap coachsteff/tap
```

```bash
brew install --cask coachsteff/tap/dayshade
```

Later, `brew upgrade --cask dayshade` moves you to the newest release. It installs the same signed and notarized app as the download above, on macOS 15 or later with Apple silicon. `brew uninstall --cask --zap dayshade` also removes its settings and logos.

### Build it yourself

```bash
git clone https://github.com/CoachSteff/dayshade.git
```

```bash
cd dayshade && ./build.sh install
```

`build.sh` compiles the app into `build/Dayshade.app`. With `install` it also copies it to `~/Applications` and starts it. There are no dependencies to download.

To start it with your Mac, open Settings › General and turn on **Open at login**. macOS may ask you to confirm in System Settings › General › Login Items.

## Using it

Click the sun-on-the-horizon icon in the menu bar for:

- **About Dayshade**: opens Settings on its About pane: version, author, licence and links
- **Update to x.y.z available…**: shown only when a newer release is out; opens its release page
- **Check for Updates…**: asks GitHub now and tells you whether a newer release is out
- **Send Feedback…**: opens a new bug report in the [feedback channel](https://github.com/CoachSteff/feedback) in your browser, with your Dayshade and macOS versions filled in (Settings › About has the same link)
- today's sunrise and sunset, and where the sun is now
- **Hide Desktop Icons**: presenting mode. The wallpaper, logos and bars cover the files on your desktop, on every display, including one you plug in while it's on. Clicks on the desktop do nothing, so the hidden files can't be opened by accident; windows, the menu bar and the Dock work as usual. The menu bar sun turns solid while it's on. Turn it off, or quit Dayshade, and the icons are back. It never touches Finder or your macOS settings, and it always starts off.
- **Colour Scheme**: switch schemes without opening Settings: Day Cycle, the current theme's seven schemes and your own; *Theme* below them holds every theme's Day Cycle and schemes. *Next Colour Scheme* at its top steps to the next one
- **Pause Animation**, **Show Logos and Bars**
- **Preview a Whole Day**: 24 hours of colour in one minute
- **Settings…** (⌘, unless you record another shortcut for it)

A shortcut recorded in Settings › General › Keyboard shortcuts shows next to its item.

If you hide the menu bar icon, open Dayshade again from Applications to get back to Settings.

### Settings

The live preview at the top shows every change as you make it.

**Colours**
- *Appearance*: Auto follows macOS. Light or Dark pins one.
- *Colour schemes*: pick a *Theme* (Classic, Dune, Monochrome, Ocean, Forest, Mountain, Sunflower or Greenfield), then Day cycle, which blends that theme's seven schemes with the sun, or any single scheme kept all day. Switching theme while a built-in scheme is kept all day moves to the same time of day in the new theme. Select a scheme to edit its name and its nine colours. The built-in schemes can be reset to their originals; your own can be duplicated, exported and deleted. Changing a built-in scheme also changes that part of the day cycle.
- *Feel*: motion from Still up to 500% (the slider gives the slow end more room), vibrance, dark mode depth and a paper-like grain. *Cycle through the day* (off by default) plays the colours through a whole day in a loop, a day in 90 s, 10 min or 1 hour, lingering at dawn and dusk like the website; Pause Animation holds it, turning it off fades back to the real time of day, and *Keep the system wallpaper in step* always saves the real time of day.
- *Time of day*: use your location (approximate, city level, refreshed when your Mac wakes) or search for any place. On first launch the place is the main city of your Mac's time zone (Brussels when the zone is UTC or unknown), found without the network or a location prompt. *Try a time* scrubs through the day; *Play a day* runs through it in a minute.

**Logos** and **Bars**
Every item is a zone on a 24 × 16 grid that stands for your main screen. Violet is the selected item, grey your other items, and a tint marks items from the other pane (teal for bars, blue for logos), so you can line them up.

- Drag a zone to move it.
- Drag its bottom-right corner to resize it.
- Drag across empty cells to redraw the selected zone.
- The pointer shows which of these a drag will do.
- With the keyboard, select an item in the list (Tab with Full Keyboard Access, then Space or Return), Tab to the grid, and use the arrow keys to move it one cell or Shift and the arrow keys to resize it one cell; VoiceOver offers the same moves as actions and reads each position and size.

Menu bar strips and Dock shelves follow the real menu bar and Dock, so they can be selected but not moved. A Dock shelf hides while the Dock hides itself.

**General**
Open at login, menu bar icon, *Hide desktop icons*, optional global keyboard shortcuts you record yourself for *Hide desktop icons*, *Pause animation*, *Next colour scheme* and *Open Settings* (each off by default, ⌃⌥⌘P suggested for the first; no extra permissions needed), pause, frame rate, an *Export Current Frame* button, and *Keep the system wallpaper in step*. That last option saves a still every ten minutes and sets it as your macOS wallpaper, so the lock screen and Mission Control match. It replaces your current wallpaper, so it is off by default. Logos and bars are left off that still unless you turn on *Show logos on the login screen* or *Show bars on the login screen*, so the login and lock screen stay a clean gradient.

To set or change a shortcut, click its button under *Keyboard shortcuts* and press the new combination; Esc keeps the old one, and ✕ removes it. A shortcut needs ⌘, ⌃ or ⌥, so it can't fire while you type. If another app or macOS already uses the combination, Settings says so and the old shortcut stays. A combination can belong to one action only: recording one that another action has names that action and changes nothing, so clear it there first. *Next colour scheme* steps through Day Cycle, the current theme's schemes and then your own, in the order of the *Colour Scheme* menu, and wraps back to Day Cycle. The menu shows each recorded shortcut next to its item (*Hide Desktop Icons*, *Pause Animation*, *Colour Scheme › Next Colour Scheme*, *Settings…*; Settings… keeps ⌘, when it has none). If you had the old ⌃⌥⌘P switch on, you keep ⌃⌥⌘P for *Hide desktop icons*; if it was off, there is still no shortcut until you record one.

**Updates**
*Check for updates automatically* is off by default; turn it on if you want the daily check. Existing users were switched off once when this changed. See [Update check](#update-check) below for what it asks and why.

### Update check

Dayshade tells you when a newer release is out; it never downloads or installs anything. The automatic check is opt-in and off by default, so a fresh install sends nothing on its own. Once a day at most, while *Check for updates automatically* is on, and whenever you choose *Check for Updates…*, it sends one request: `GET https://api.github.com/repos/CoachSteff/dayshade/releases/latest`, with the header `User-Agent: Dayshade/<version>` because GitHub refuses API requests without one. Nothing else is sent: no cookies, no account, no settings. From the answer it reads only the release number (`tag_name`) and the release page (`html_url`). When the release is newer than the one you run, the menu shows *Update to x.y.z available…* and Settings › About shows the same line with a *View Release* button; both open the release page, where you download it yourself. When you are offline or GitHub answers with an error, nothing changes. The time of the last check is kept in the app's user defaults (`updateLastCheck`), so a restart does not ask again. Leave the option off, as it is by default, and Dayshade only asks when you choose *Check for Updates…*.

### Colour scheme files

Export and Import use plain JSON. One scheme:

```json
{
  "name": "Sea",
  "colors": ["00CABF", "0EB6D6", "1894E9",
             "49F2C7", "AAE6DA", "8F88F1",
             "A1FCFE", "BBA0FB", "BD5EFA"]
}
```

or a list of them, as written by *Export All*. The nine colours are a 3 × 3 grid read row by row from the top left: the top row is the top edge of the screen, the middle colour sits behind the logo. Each colour is six hex digits (`00CABF`, upper or lower case) with an optional leading `#`; spaces are not trimmed. A scheme needs exactly nine colours. Anything else is skipped, not padded or corrected, and one message afterwards names each skipped file or scheme and why. Imported schemes are always added as new ones and never overwrite yours.

## Command line

The app binary doubles as a renderer, handy for previews or a matching lock-screen picture:

```bash
"build/Dayshade.app/Contents/MacOS/Dayshade" --render out.png --hour 7.5 --size 3024x1964
```

Add `--dark` for dark mode. It uses your saved settings; `--theme dune` (or any theme: `classic`, `dune`, `monochrome`, `ocean`, `forest`, `mountain`, `sunflower`, `greenfield`) renders that theme's day cycle instead of your saved scheme. `--size` takes `WIDTHxHEIGHT` (default `2560x1600`) and `--hour` takes a number. Bad input prints the problem and a usage line to standard error and exits with status 2. A path that cannot be written prints the path and the reason and exits with status 1. These options help when testing:

| Option | Effect |
|---|---|
| `-simulatedHour 19.5` | Pins the clock to that hour |
| `-forceAppearance dark` | Ignores the system appearance (`dark` or `light`), for the wallpaper and for the Settings window and menus |
| `-presenting YES` | Starts with the desktop icons hidden |
| `-openSettings YES -settingsPane colors` | Opens Settings at launch, on that pane (`colors` or `colours`, `logos`, `bars`, `general` or `about`) |
| `-simulatedAppVersion 1.5.0` | Compares releases as if this version were running (the request itself still names the real version) |
| `-simulatedLatestVersion 9.9.9` | Answers the update check with this release instead of asking GitHub: no network, nothing stored. With `-snapshotSettings` it is the only way an update notice appears in the picture |
| `-snapshotSettings out.png -settingsPane logos` | Saves a picture of a Settings pane (`colors`, `logos`, `bars`, `general`, `about`) and quits; it follows `-forceAppearance`, `-snapshotSidebar YES` saves the sidebar instead, and `-snapshotScale 2` renders at twice the size for Retina screens |

### Checking the running app without a mouse

For an agent, or anyone scripting a check, this drives the real app on the real desktop and saves pictures of Dayshade's own windows. **Never capture the full screen** (no plain `screencapture`, no `-m`, no region): it shows every other window on the Mac. Capture only Dayshade's windows with `-l <window id>`, as below.

You need: a build (`./build.sh`), Accessibility permission for the app that runs `osascript` (System Settings › Privacy & Security › Accessibility), and Screen Recording permission for the app that runs `screencapture`. If a Dayshade is already running, for example the installed copy in `~/Applications`, do not quit it: wait until it is closed, because two instances draw over each other's wallpaper.

1. **Take the desktop lock.** Agents that share this Mac take the same lock before they touch the desktop, and release it in every exit path, including after a failure.

   ```bash
   lock=/tmp/dayshade-desktop.lock; until mkdir "$lock" 2>/dev/null; do sleep 15; done
   echo "my-task $(date -Iseconds)" > "$lock/owner"
   ```

2. **Back up the settings.** Testing can change them, so save the defaults domain first. This works even when the domain is empty.

   ```bash
   defaults export io.github.coachsteff.dayshade /tmp/dayshade-defaults.plist
   ```

3. **Open Settings on a pane** with launch arguments. Start the binary directly so you know which process is yours:

   ```bash
   build/Dayshade.app/Contents/MacOS/Dayshade -openSettings YES -settingsPane colors >/tmp/dayshade-run.log 2>&1 &
   pid=$!; sleep 4
   ```

4. **Find and press controls with System Events.** SwiftUI buttons carry no accessibility name, so find controls by role and order. On the Colours pane the *Time of day* slider is the last `AXSlider` in the window, and the two `AXButton`s right after it are *Now* and *Play a day*. Save this script once:

   ```bash
   cat > /tmp/dayshade-time.applescript <<'EOF'
   -- osascript /tmp/dayshade-time.applescript <pid> play|now|state|<hour>
   on run {pid, cmd}
     tell application "System Events" to tell (first process whose unix id is (pid as integer))
       set els to entire contents of (first window whose subrole is "AXStandardWindow")
       set sliderIdx to 0
       repeat with i from 1 to count of els
         try
           if role of item i of els is "AXSlider" then set sliderIdx to i
         end try
       end repeat
       set btns to {}
       repeat with i from (sliderIdx + 1) to count of els
         try
           if role of item i of els is "AXButton" then set end of btns to item i of els
         end try
         if (count of btns) = 2 then exit repeat
       end repeat
       set timeSlider to item sliderIdx of els
       set nowButton to item 1 of btns
       set playButton to item 2 of btns
       if cmd is "play" then
         click playButton
       else if cmd is "now" then
         click nowButton
       else if cmd is not "state" then
         set value of timeSlider to (cmd as real)
       end if
       delay 1
       return "slider=" & (value of timeSlider as text) & " now-enabled=" & (enabled of nowButton as text)
     end tell
   end run
   EOF
   osascript /tmp/dayshade-time.applescript $pid play   # Play a day; prints now-enabled=true
   osascript /tmp/dayshade-time.applescript $pid now    # back to live; prints now-enabled=false
   osascript /tmp/dayshade-time.applescript $pid 13     # slider to 13:00; stops playback, prints slider=13
   ```

   Give whole hours: a fraction like `13.5` depends on the Mac's decimal separator. Do not call the parameter `action`, which is a reserved word inside a System Events block. Pick a daylight hour such as 13 to see a change: in winter both 06:30 and 18:00 are night colours.

5. **Capture only Dayshade's windows.** List them with their window ids:

   ```bash
   cat > /tmp/dayshade-windows.swift <<'EOF'
   import CoreGraphics
   // swift /tmp/dayshade-windows.swift <pid>: only the windows of that process
   let pid = CommandLine.arguments.count > 1 ? Int(CommandLine.arguments[1]) : nil
   let list = CGWindowListCopyWindowInfo([.optionAll], kCGNullWindowID) as! [[String: Any]]
   for w in list where (w[kCGWindowOwnerName as String] as? String) == "Dayshade"
       && (pid == nil || (w[kCGWindowOwnerPID as String] as? Int) == pid) {
       let b = w[kCGWindowBounds as String] as! [String: Any]
       print(w[kCGWindowNumber as String]!, w[kCGWindowLayer as String]!, b["Width"]!, b["Height"]!, w[kCGWindowName as String] ?? "")
   }
   EOF
   swift /tmp/dayshade-windows.swift $pid   # id, layer, width, height, title
   ```

   The Settings window has layer 0 and the name of its pane as title (`Colours`, `About`, …), so find it by layer and by your own pid, not by title or owner name (a `-snapshotSettings` run elsewhere makes layer-0 Dayshade windows too); each wallpaper window has a large negative layer and the size of its screen. Then:

   ```bash
   settings=$(swift /tmp/dayshade-windows.swift $pid | awk '$2==0 && $5!="" {print $1; exit}')
   wallpaper=$(swift /tmp/dayshade-windows.swift $pid | awk '$2<0 {print $1; exit}')
   screencapture -x -o -l "$settings" /tmp/settings.png
   screencapture -x -o -l "$wallpaper" /tmp/desktop.png
   ```

   Open the pictures and compare the colours: live time against the hour you set.

6. **Clean up, in every exit path.** Quit the instance you started (never `quit app "Dayshade"`, which can reach someone else's copy). Then restore the settings: delete the domain first, because `defaults import` merges and would keep any key the run added (a normal launch writes `settings.v1` even when the backup is empty). Compare the parsed exports, not the files, because two exports of the same settings can differ byte for byte. Then release the lock.

   ```bash
   kill $pid; sleep 2; pgrep -x Dayshade   # must no longer list $pid
   defaults delete io.github.coachsteff.dayshade   # "Domain not found" is fine: the run wrote nothing
   defaults import io.github.coachsteff.dayshade /tmp/dayshade-defaults.plist
   defaults export io.github.coachsteff.dayshade /tmp/dayshade-after.plist
   python3 -c 'import plistlib,sys; a,b=(plistlib.load(open(f,"rb")) for f in sys.argv[1:]); print("settings restored" if a==b else "SETTINGS DIFFER")' /tmp/dayshade-defaults.plist /tmp/dayshade-after.plist
   rm -rf "$lock"
   ```

## Building and changing it

The code is plain Swift and SwiftUI with no packages, built by `swiftc` from `build.sh`. The version number lives in `build.sh`. See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for how the pieces fit together, and [CHANGELOG.md](CHANGELOG.md) for what changed.

The badges at the top of this README and the pills on the website come from one list in `tools/badges.swift`; the release pill takes its version from `build.sh`. After changing either, run `swift tools/badges.swift`. `./test.sh` fails while they are out of step.

`./test.sh` compiles the sources without `main.swift` together with `Tests/*.swift` and runs the checks; it exits non-zero when one fails. Each `Tests/<Area>Tests.swift` holds one function that calls `check`, listed in `Tests/main.swift`. Keep logic that can be tested out of the views and out of `main.swift`, so the tests reach it.

### Release build

`./build.sh release` builds the same app, signs it with the Developer ID of CS Workx (BE) with the hardened runtime, has Apple notarize it, staples the ticket and leaves `build/Dayshade-<version>.dmg` (the app and an Applications shortcut, itself signed, notarized and stapled) and `build/Dayshade-<version>.zip` ready to attach to a GitHub release. It stops at the first step that fails. Add `install` to install that copy too. The plain `./build.sh` signs ad hoc and stays the way to build for yourself.

After raising `VERSION` in `build.sh`, and before the release commit, run `swift tools/badges.swift` and then `tools/press-kit.sh`: the first writes the version into the badges and the press page, the second rebuilds the press kit zip from that page. `./test.sh` fails while either is out of step.

It needs two things in the keychain of the Mac that builds:

- the identity "Developer ID Application: CS Workx (BE) (D285U6J897)" (`security find-identity -v -p codesigning`);
- a notarytool profile named `cs-workx-notary`, made once from an App Store Connect API key: `xcrun notarytool store-credentials cs-workx-notary --key <AuthKey.p8> --key-id <key id> --issuer <issuer id>`.

`DAYSHADE_SIGN_IDENTITY` and `DAYSHADE_NOTARY_PROFILE` override both names. `Resources/Dayshade.entitlements` grants the hardened runtime access to Location Services; without it the location prompt never appears. To check a result: `spctl --assess --type execute -vv build/Dayshade.app` says `source=Notarized Developer ID`, and `xcrun stapler validate build/Dayshade.app` passes.

`./build.sh release` also writes the new version and the DMG's sha256 into `Casks/dayshade.rb` of the Homebrew tap and commits it there (`tools/update-tap.sh`). The tap is the checkout of `CoachSteff/homebrew-tap` next to this repository (`../homebrew-tap`; `DAYSHADE_TAP_DIR` overrides it). The release fails early when that checkout is missing and fails at the end when the update fails; it never pushes.

Publishing a release, after the release skill's tag:

1. `gh release create vX.Y.Z` with three files: `Dayshade.dmg` (exactly this name: the website's and README's download link, `releases/latest/download/Dayshade.dmg`, depends on it), `Dayshade-X.Y.Z.dmg` and `Dayshade-X.Y.Z.zip`.
2. `git -C ../homebrew-tap push`, after the release is public: the cask points at the release's DMG, so the tap must not go live first.
3. `tools/deploy-website.sh` publishes `website/` and checks that the live site matches it, shows the new version and has the download link. `tools/deploy-website.sh --check` only checks.

Settings are stored in the user defaults domain `io.github.coachsteff.dayshade`. Logos you add are copied to `~/Library/Application Support/Dayshade/Logos`.

## FAQ

**Why are contributions not accepted?** Dayshade is a working example, published so people can learn from it. Changes come only from Steff's own [backlog](BACKLOG.md), so pull requests are closed without review. You may fork it, copy parts and adapt them under the licences, without the CoachSteff brand ([TRADEMARKS.md](TRADEMARKS.md)). Bug reports and ideas are welcome: [report a bug](https://github.com/CoachSteff/feedback/issues/new?template=bug-report-dayshade.yml) or [suggest an idea](https://github.com/CoachSteff/feedback/issues/new?template=idea-dayshade.yml).

**Why is the Windows version closed?** The open part is the macOS code, released under the AGPL as a learning example you may copy. The Windows version is a separate product and will be closed source. It is coming soon.

**What does it cost in CPU and battery?** It used about 5% of one CPU core in a measurement of version 1.11.0. That was on a Mac with an M2 Max chip and two displays, at the default 30 frames per second. It is the average over two minutes, for the Dayshade process alone. [The method is in the backlog](https://github.com/CoachSteff/dayshade/blob/main/BACKLOG.md), item B-058. The extra work it gives the macOS window server was not measured. Battery life has not been measured, so there is no figure for it. Dayshade stops drawing while the screen sleeps or a full-screen app covers it. In Low Power Mode it draws at most 10 frames per second. In Settings you can choose 30, 20 or 10 frames per second, or pause the animation.

**What does it send over the network?** Dayshade has no telemetry, analytics, crash reporting or account. The app uses the network in these cases:

- **Update check**, off by default. If you turn it on, at most once a day, and whenever you choose *Check for Updates…*, it sends one request to GitHub for the latest release, with the app's name and version. As with any web request, GitHub sees your IP address. Details under [Update check](#update-check).
- **Your location**, only if you choose to use it. macOS finds an approximate position, and Dayshade asks Apple's geocoding service for the name of the place. This happens again at launch and after your Mac wakes.
- **Place search.** The text you search for goes to Apple's geocoding service.
- **Links you click**, such as *Send Feedback…* or *View Release*, open in your browser. The feedback link fills in your Dayshade and macOS versions.

On a fresh install it sends nothing by itself: the first place comes from your Mac's time zone, without the network.

**How was it built?** Steff built it with AI coding agents, working from a written backlog. The full story is in [How it was built](https://dayshade.coachsteff.live/#how-it-was-built).

## Licence

Copyright © 2026 Steff Vanhaverbeke. Dayshade for macOS, the app in this repository, is free software, with two licences:

- **The code** is released under the **GNU Affero General Public License, version 3 or later**. You may use, study, share and change it, as long as anything you distribute, or offer to others over a network, stays under the same licence and keeps its source open. See [LICENSE](LICENSE).
- **The documentation, the website and the images** (this README, everything in `docs/` and `website/`, the renders and the app icon) are released under **Creative Commons Attribution-ShareAlike 4.0 International**. You may share and adapt them, as long as you credit Steff Vanhaverbeke and share your version under the same licence. See [LICENSE-DOCS](LICENSE-DOCS).

Not covered: the CoachSteff brand and the photo of Steff in the press kit, `website/press/steff-vanhaverbeke-portrait.jpg` (press may use it only for stories about Dayshade or about her). See [TRADEMARKS.md](TRADEMARKS.md).

A Windows version of Dayshade is planned. Only the macOS version is open source: the Windows version will not be, and it is not part of this repository.

Versions up to and including 1.2.0 were released under the GNU GPL, version 3 or later.

## Author

Designed by CoachSteff (Steff Vanhaverbeke). Website: [dayshade.coachsteff.live](https://dayshade.coachsteff.live).
