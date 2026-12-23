# Changelog

Everything that ships in Dayshade, newest first. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions follow [Semantic Versioning](https://semver.org).
Each line since 1.4.0 ends with its backlog item. Entries before that predate the backlog.

## [Unreleased]

### Changed

- Dayshade is open source with a single author, open to input: bug reports, ideas and colour schemes go to the [feedback channel](https://github.com/CoachSteff/feedback) and are credited here when they ship; pull requests are not merged ([CONTRIBUTING.md](CONTRIBUTING.md)). From this release on, lines credit people as "(reported by @handle, feedback #N)" or "(idea by @handle, feedback #N)" (B-080)
- The README is a short introduction with the minimum requirements; settings, privacy, command line, building and the FAQ moved to `docs/`, with [docs/README.md](docs/README.md) as the index (B-071, B-072, B-074, B-075, B-076, B-078)

### Fixed

- Settings snapshots (`-snapshotSettings`) draw toggles and accent buttons in the accent colour even when another app stays in front, instead of grey, in dark (B-025) and light; the sidebar snapshot (`-snapshotSidebar YES`) likewise keeps its blue selected row and full-strength labels (B-069)

## [1.11.1] - 2026-12-22

### Added

- Website: a 37-second demo video recorded from the app on a clean Mac, right under the hero, and a looping GIF near the top of the README (B-055)
- Website and README: questions and answers on contributions, the Windows version, CPU and battery, the network and how Dayshade was built (B-058)
- Website: "How it was built", from THOC Wall to Dayshade, with the release history, the AI coding agents, backlog and sprints, the tests and the notarized download (B-056)
- Website: a press kit page at /press/ with the icon, five screenshots, the demo video, the facts and a single zip; `tools/press-kit.sh` keeps the zip in step and `./test.sh` checks it (B-059)

### Fixed

- *Send Feedback…* opens the Dayshade bug form with the app already chosen (B-065)
- `brew uninstall --cask dayshade` quits a running Dayshade instead of leaving it open; installs from before this version get it after `brew upgrade` or `brew reinstall` (B-066)

## [1.11.0] - 2026-12-22

### Added

- A public feedback channel for bug reports and ideas, [CoachSteff/feedback](https://github.com/CoachSteff/feedback): *Send Feedback…* in the menu and a Feedback link in Settings › About open a new bug report with the Dayshade and macOS versions filled in; README, CONTRIBUTING and the website point there instead of saying "do not open issues" (B-051, B-052)
- `tools/launch-stats.sh` prints stars, forks and downloads per release asset; the first baseline is in `docs/launch/` (B-060)

### Changed

- Website: a greyed-out *Download for Windows* button with "Windows version coming soon" next to every *Download for Mac*; screenshots cast the same soft shadow as on coachsteff.live; Install is grouped by platform, with Download, Homebrew and Build it yourself separated by lines; the site and README say only the macOS version is open source (B-047)
- Website: the *Download for Windows* button has a soft filled background; *Designed by CoachSteff* links to design.coachsteff.live; the footer names the macOS code licence in full, AGPL-3.0-or-later (B-047)
- The one built-in logo is a neutral "Your Logo" placeholder, on by default; saved settings that used the CoachSteff or The House of Coaching logo show it in the same place (B-048)
- The website and README pictures show the neutral logo (B-049)
- The About pane no longer carries a note on the built-in logos; README and TRADEMARKS drop the notes on the old logos and the gradient credit (B-050)
- One tagline everywhere, "A calm, branded desktop for every screen you share": README, website title and link previews, the GitHub description and the Homebrew cask (B-053)
- Website: *Sign in* and *Start free* moved from the header to the footer, and every *Download for Mac* says "No account needed" (B-054)

### Removed

- The CoachSteff and The House of Coaching logos from the app (B-048)

## [1.10.1] - 2026-12-22

### Changed

- Every Settings pane now lays out each setting as its name on the left and its control on the right, with all controls in a card ending on one edge and explanations under their row: segmented and pop-up pickers, sliders, the name field and tint well no longer sit straight after their label; sliders line up in one column with their value at the end; Add, Import, Export and Export Current Frame sit on the right (B-044)
- Colours › Time of day › *Try a time* shows the clock time next to its slider instead of a second "Now" beside the Now button (B-046)
- The website's Settings pictures show the new layout (B-044)

## [1.10.0] - 2026-12-22

### Added

- Themes for the day cycle in Settings › Colours: Classic (today's colours) plus Dune, Monochrome, Ocean, Forest, Mountain, Sunflower and Greenfield, each with its own seven time-of-day schemes that shade with the sun; each scheme can also be kept all day from the *Colour Scheme* menu (*Theme* submenu); saved settings load as Classic and keep edited and own schemes; `--render --theme` (B-043)
- Settings › Feel can *Cycle through the day*: the wallpaper's colours loop through a whole day in 90 s, 10 min or 1 hour, slowing at dawn and dusk like the website; off by default, off fades back to the real time, and the system wallpaper still keeps the real time of day (B-041)

### Changed

- Each theme keeps its own colours after dark instead of turning blue-violet like Classic: Dune plum and wine-rose, Ocean deep sea blue, Forest pine, Mountain moonlit slate, Sunflower dim gold, Greenfield meadow green; Monochrome stays grey and Classic's night is unchanged (B-045)
- Settings › Feel › Motion now goes from Still up to 500% instead of 300%, with the slow end given more room on the slider; saved values up to 300% load unchanged and anything outside 0 to 500% is pulled into range (B-042)
- The website's hero now shows Dayshade simply running: the wallpaper drifts slowly through a day in about 90 seconds, drawn in the browser from the app's own colour schemes, still with reduced motion, with a pause button; a short Hide Desktop Icons demo sits in "The moment everyone knows" (B-039, B-040)

## [1.9.0] - 2026-12-21

### Added

- Install and upgrade with Homebrew from the CoachSteff tap: `brew install --cask coachsteff/tap/dayshade`; `./build.sh release` keeps the tap's cask in step (B-034)
- Settings › General records your own keyboard shortcut for *Hide desktop icons* instead of the fixed ⌃⌥⌘P switch; still off until you record one, and an existing ⌃⌥⌘P is kept; a combination another app holds is refused with a message (B-036)
- Settings › General records system-wide shortcuts for *Pause animation*, *Next colour scheme* and *Open Settings* too, each off until you record one and shown in the menu; a combination another action has is refused with a message that names it; the menu's *Colour Scheme* gains *Next Colour Scheme* (B-037)

### Changed

- The daily automatic update check is now opt-in and off by default; existing users are switched off once, and a choice to turn it on afterwards is kept (B-033)
- *About Dayshade* in the menu opens Settings on its About pane, also when Settings is already open on another pane, instead of the standard About panel (B-038)

### Fixed

- *Reset All Settings* starts from the place of your Mac's time zone, as a fresh install does, instead of always Brussels (B-032)
- The Settings window title shows the pane name, such as *Colours*, from the moment it opens instead of *Dayshade* until the first pane switch (B-031)
- The sidebar snapshot (`-snapshotSidebar YES`) draws the selected row with its name and grey highlight again instead of a solid black block, in light and dark, and its labels in the grey the real window shows (B-030)

## [1.8.0] - 2026-12-21

### Added

- On first launch Dayshade starts from the main city of your Mac's time zone instead of always Brussels, without the network or a location prompt (B-029)

### Changed

- The Colours pane is now spelled the British way in the Settings sidebar and window title; `-settingsPane colours` works too (B-028)

### Fixed

- Switching Settings panes now shows the new pane from its top instead of keeping the previous scroll position (B-027)

## [1.7.0] - 2026-12-21

### Added

- Update notice: once a day (on by default, switch in Settings › General) and from *Check for Updates…* in the menu, Dayshade asks GitHub for the latest release and shows *Update to x.y.z available…* in the menu and in Settings › About when it is newer; it opens the release page and never downloads or installs anything (B-020).

### Changed

- The website and README lead with "Download for Mac" (the notarized DMG of the latest release), with build from source kept below for developers; `tools/deploy-website.sh` publishes the site and checks it shows the current version (B-019).
- The website carries the full "Designed by CoachSteff" signature: the signature link last in the footer and the wordmark block in the maker section, both in the text colour (B-023).

## [1.6.0] - 2026-12-21

### Added

- Dayshade can be downloaded: each release on GitHub carries `Dayshade.dmg`, signed with Developer ID and notarized by Apple, so it opens without a security warning; drag it to Applications (B-018).
- `./build.sh release` builds Dayshade signed with Developer ID and notarized by Apple, as a zip that opens on any Mac without a security warning (B-014).

### Changed

- The website's main picture shows Dayshade under a clean macOS menu bar with its sun icon, in light and dark, instead of a placeholder bar (B-021).
- The website shows the same facts as the README badges (release, licences, brand, purpose, platform, changelog) as quiet outlined pills in the site's own style, kept in step by `tools/badges.swift` and checked by `./test.sh` (B-017).
- The website shows its Settings pictures in light or dark to match your system, taken from version 1.5.0, and mentions moving logos with the keyboard (B-013).

## [1.5.0] - 2026-12-21

### Added

- Settings has an About pane, last in the sidebar, with the version, the "Designed by CoachSteff" signature, the licences and links; the menu's About panel shows the same facts (B-010).
- Logos and custom bars can be moved and resized with the keyboard (arrows, Shift and arrows) and with VoiceOver actions, which also read each item's position and size (B-007).

### Fixed

- Connecting, disconnecting or rearranging displays no longer leaves observers of old wallpaper windows behind (B-008).

## [1.4.1] - 2026-12-20

### Fixed

- A place you choose by hand, or your newest search, is no longer overwritten by an older location fix, lookup, search or error that finishes late (B-003).
- A failed wallpaper sync no longer leaves the lock screen and Mission Control without a picture: the previous still stays until the new one is applied, and failures are logged (B-002).
- While *Play a day* runs, Now is available and returns to live colours at once, and moving the time slider stops the preview and shows the chosen hour (B-004).
- Importing colour schemes accepts only schemes of exactly nine six-digit hex colours and lists every skipped file or scheme with the reason, instead of silently padding, cutting or greying them (B-005).
- `--render` reports a missing path, a malformed `--size` or `--hour` and an unwritable destination on standard error with exit status 2 or 1, instead of crashing or launching the app (B-006).

## [1.4.0] - 2026-12-15

### Added

- `TRADEMARKS.md`: the CoachSteff brand is reserved, the code and docs stay under their licences, the House of Coaching
  logo is marked as not licensed (B-001).
- `CONTRIBUTING.md` and a notice under the README title: an educational example, copy and adapt freely, no issues or
  pull requests (B-001).

### Changed

- README top: icon, link to coachsteff.live, badges for release, licences, brand, purpose and contributions (B-001).
- `CHANGELOG.md` follows Keep a Changelog; `AGENTS.md` points to the release process; GitHub issues and projects are
  switched off (B-001).
- The app reports version 1.4.0 (B-001).

## [1.3.0] - 2026-12-15

First tagged version. It carries what had been merged since 1.2.0 and was not yet in a release.

### Added

- Presenting mode: *Hide Desktop Icons* in the menu bar and in Settings › General covers the desktop icons on every
  display with the wallpaper, for meetings and screen sharing. The menu bar sun turns solid while it's on. An optional
  shortcut, ⌃⌥⌘P, toggles it from anywhere. No Finder restart, no changed macOS settings, no new permissions; quitting
  always brings the icons back.
- A one-page website in `website/`, for dayshade.coachsteff.live.
- New app icon: a sun on the horizon over a dusk gradient. Dayshade no longer presents itself as a House of Coaching
  app.

### Changed

- New licences: the code moves from the GNU GPL to the GNU Affero GPL, version 3 or later; the documentation, website
  and images are now under CC BY-SA 4.0. Versions up to and including 1.2.0 were released under the GNU GPL, version 3 or later.
- The menu bar icon is now a sun on the horizon instead of the figure from The House of Coaching logo.
- The CoachSteff logo is the default logo for new installs. The House of Coaching logo stays available under
  Logos › Add, and existing settings keep the logos they have.
- With *Keep the system wallpaper in step* on, logos and bars are now left off the login and lock screen. Two new
  switches in Settings › General bring them back.

## [1.2.0] - 2026-11-27

### Changed

- Renamed from THOC Wall to Dayshade. Settings, colour schemes and added logos carry over automatically on first
  launch.
- New bundle identifier `io.github.coachsteff.dayshade`. Turn on Open at login and allow location again once, because
  macOS treats it as a new app.

## [1.1.0] - 2026-11-27

### Added

- Settings window with Colours, Logos, Bars and General panes, and a live preview of your main screen.
- Colour schemes are a list: edit the seven built-ins (and reset them), add your own, import and export them as JSON.
- Motion, vibrance, dark mode depth and grain sliders, with a percentage bubble while you drag.
- Location: use your Mac's location or search for any place in the world.
- Logos: add your own SVG, PDF or PNG marks, with colour, opacity, shadow and display options.
- Bars: glassy strips under the menu bar, shelves behind the Dock, and custom zones.
- Placement grid: drag zones to move them, drag the corner to resize; colour shows the selection and the pointer shows
  what a drag will do.
- Open at login, menu bar icon toggle, frame rate choice, frame export, optional system wallpaper sync.
- About panel with version, author and licence. Released under the GNU GPL v3 or later.

## [1.0.0] - 2026-11-27

### Added

- Live mesh gradient wallpaper with The House of Coaching logo, colours following the sun and light or dark mode.

[Unreleased]: https://github.com/CoachSteff/dayshade/compare/v1.11.1...HEAD
[1.11.1]: https://github.com/CoachSteff/dayshade/compare/v1.11.0...v1.11.1
[1.11.0]: https://github.com/CoachSteff/dayshade/compare/v1.10.1...v1.11.0
[1.10.1]: https://github.com/CoachSteff/dayshade/compare/v1.10.0...v1.10.1
[1.10.0]: https://github.com/CoachSteff/dayshade/compare/v1.9.0...v1.10.0
[1.9.0]: https://github.com/CoachSteff/dayshade/compare/v1.7.0...v1.9.0
[1.8.0]: https://github.com/CoachSteff/dayshade/commits/4ad5279
[1.7.0]: https://github.com/CoachSteff/dayshade/compare/v1.6.0...v1.7.0
[1.6.0]: https://github.com/CoachSteff/dayshade/compare/v1.5.0...v1.6.0
[1.5.0]: https://github.com/CoachSteff/dayshade/compare/v1.4.1...v1.5.0
[1.4.1]: https://github.com/CoachSteff/dayshade/compare/v1.4.0...v1.4.1
[1.4.0]: https://github.com/CoachSteff/dayshade/compare/v1.3.0...v1.4.0
[1.3.0]: https://github.com/CoachSteff/dayshade/releases/tag/v1.3.0
[1.2.0]: https://github.com/CoachSteff/dayshade/commits/8e0808f
[1.1.0]: https://github.com/CoachSteff/dayshade/commits/38a742a
[1.0.0]: https://github.com/CoachSteff/dayshade/commits/da34813
