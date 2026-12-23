<p align="center">
  <img src="Resources/icon-1024.png" alt="Dayshade icon: a sun on the horizon over a dusk gradient" width="128">
</p>

<h1 align="center">Dayshade</h1>

<p align="center">
  A calm, branded desktop for every screen you share.
</p>

<p align="center">
  <!-- badges:start -->
  <a href="https://github.com/CoachSteff/dayshade/releases"><img alt="Release" src="https://img.shields.io/github/v/release/CoachSteff/dayshade?label=release"></a>
  <a href="LICENSE"><img alt="Code licence: AGPL-3.0-or-later" src="https://img.shields.io/badge/code-AGPL--3.0--or--later-blue"></a>
  <a href="LICENSE-DOCS"><img alt="Docs licence: CC BY-SA 4.0" src="https://img.shields.io/badge/docs-CC%20BY--SA%204.0-lightgrey"></a>
  <a href="TRADEMARKS.md"><img alt="Brand: all rights reserved" src="https://img.shields.io/badge/brand-all%20rights%20reserved-393939"></a>
  <a href="https://github.com/CoachSteff/feedback"><img alt="Feedback: bugs and ideas welcome" src="https://img.shields.io/badge/feedback-bugs%20and%20ideas%20welcome-393939"></a>
  <a href="CONTRIBUTING.md"><img alt="Authorship: single author" src="https://img.shields.io/badge/authorship-single%20author-393939"></a>
  <br>
  <img alt="macOS 15+" src="https://img.shields.io/badge/macOS-15%2B-000000?logo=apple&logoColor=white">
  <img alt="Swift and SwiftUI" src="https://img.shields.io/badge/Swift-SwiftUI-F05138?logo=swift&logoColor=white">
  <a href="CHANGELOG.md"><img alt="Keep a Changelog" src="https://img.shields.io/badge/changelog-keep%20a%20changelog-393939"></a>
  <!-- badges:end -->
</p>

<p align="center">
  <a href="https://dayshade.coachsteff.live/media/dayshade-demo.mp4"><img src="docs/images/dayshade-demo.gif" alt="Dayshade in ten seconds: a Mac desktop full of files, one click on Hide Desktop Icons in the menu bar and the files are gone, the wallpaper colours run from dawn to night (sped up), and the logo moves across the wallpaper as it is dragged on the grid in Settings" width="720"></a>
</p>

<p align="center">
  <a href="https://dayshade.coachsteff.live/media/dayshade-demo.mp4">Watch the demo video</a> ·
  <a href="https://dayshade.coachsteff.live">Website</a> ·
  <a href="#install">Install</a> ·
  <a href="docs/README.md">Documentation</a>
</p>

| Dawn, light mode | Midday, light mode | Night, dark mode |
|---|---|---|
| ![Dawn in light mode](docs/images/dawn-light.jpg) | ![Midday in light mode](docs/images/midday-light.jpg) | ![Night in dark mode](docs/images/night-dark.jpg) |

## What it does

Dayshade is a living wallpaper for your Mac. Soft gradients drift slowly behind your desktop icons, and their colours follow the sun where you are, from night through dawn and midday to dusk. When your Mac switches to dark mode, they deepen.

Before a meeting or a talk, one click hides the desktop icons on every display. A screen share or a projector shows the wallpaper and your logos instead of forty files and a folder called *temp*.

Make it yours: pick one of eight themes or edit your own colours, place your logo, and add glassy bars under the menu bar, behind the Dock or as zones for files.

It runs as a small menu bar app. Your windows and the Dock stay where they are, and it draws nothing while the screen sleeps or a full-screen app covers it.

## Minimum requirements

- macOS 15 Sequoia or later.
- A Mac with Apple silicon. Intel Macs are not supported.
- About 3.3 MB of disk space.
- Location permission, optional: only if you want your own position.
- No internet connection, except for optional features (see [Privacy](#privacy)).

## Install

**[Download Dayshade for Mac](https://github.com/CoachSteff/dayshade/releases/latest/download/Dayshade.dmg)**, signed and notarized by Apple. Open the disk image, drag Dayshade onto Applications and open it from there. The first time, macOS asks whether to open an app from the internet: click **Open**.

Or use Homebrew:

```bash
brew install --cask coachsteff/tap/dayshade
```

Update it later with `brew upgrade --cask dayshade`. `brew uninstall --cask --zap dayshade` also removes its settings and logos.

Older versions are on the [releases page](https://github.com/CoachSteff/dayshade/releases). To build it from source, see [Building](docs/building.md).

## Using it

On first launch, the wallpaper appears with a placeholder logo, using the main city of your Mac's time zone.

Click the sun-on-the-horizon icon in the menu bar to hide the desktop icons, switch colour schemes, pause the animation or preview a whole day in a minute. Settings has five panes:

- **Colours**: theme, day cycle or one scheme, light and dark, and your place.
- **Logos**: your own marks, each placed on a grid.
- **Bars**: the glassy strips, shelves and zones.
- **General**: open at login, keyboard shortcuts, frame rate, system wallpaper and updates.
- **About**: version and links.

If you hide the menu bar icon, open Dayshade again from Applications to get back to Settings.

[Every setting explained](docs/settings.md)

## Privacy

- No telemetry, analytics or crash reporting, and a fresh install sends nothing by itself.
- Hiding your desktop icons only covers them. Dayshade does not read your desktop files to do it.
- If you use your location or search for a place, Apple's geocoding service gets the position or the search text.
- The update check asks GitHub for the latest release. The daily check is off until you turn it on, and nothing is installed for you.
- Links open in your browser. The feedback link fills in your Dayshade and macOS versions.

[Privacy in full](docs/privacy.md)

## Documentation

- [Documentation index](docs/README.md)
- [Settings](docs/settings.md): the menu and every option
- [Colour scheme files](docs/colour-scheme-files.md): share your own schemes
- [Privacy](docs/privacy.md): what is read, stored and sent
- [FAQ](docs/faq.md): taking part, CPU and battery, how it was built
- [Building](docs/building.md): build, test and release
- [Command line](docs/command-line.md): render pictures and test the app
- [Architecture](docs/ARCHITECTURE.md): how the code fits together
- [Testing in a virtual machine](docs/testing/vm.md): checks on a clean Mac
- [Launch notes and test reports](docs/README.md#launch)
- [Changelog](CHANGELOG.md): what changed in each version

## Take part

[Report a bug](https://github.com/CoachSteff/feedback/issues/new?template=bug-report-dayshade.yml), [suggest an idea](https://github.com/CoachSteff/feedback/issues/new?template=idea-dayshade.yml) or [share a colour scheme](https://github.com/CoachSteff/feedback/issues/new?template=scheme-dayshade.yml). Dayshade is open source with a single author: the code is here to read, copy and adapt, and pull requests are not merged ([how to take part](CONTRIBUTING.md)).

## Licence

The code in this repository is licensed under [AGPL-3.0-or-later](LICENSE).\
The documentation, website and images are licensed under [CC BY-SA 4.0](LICENSE-DOCS).

## Author

Made by Steff Vanhaverbeke, [CoachSteff.live](https://coachsteff.live), who also makes [Agentshade](https://github.com/CoachSteff/agentshade).
