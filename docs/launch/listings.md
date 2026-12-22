# Directory and list submissions (B-062)

All rules were read on 22 December 2026 from the place itself, unless a line says otherwise.

## Status

| Place | Status | Link or next step |
|---|---|---|
| awesome-mac | Pull request opened | https://github.com/jaywcjlove/awesome-mac/pull/6467 |
| open-source-mac-os-apps | Not opened: not eligible today | Needs 5 stars on the repository (0 today) |
| AlternativeTo | Stopped | Cloudflare bot check, then account with e-mail verification |
| MacUpdate | Stopped | Sign-in or new account |
| MacBase | Stopped | Sign-in; the first sign-in creates an account |
| Mac App Supply | Stopped | Sign-in or sign-up |
| MacNative | Stopped | Sign-in |

No directory form was filled in or sent. No account was created. The Yab browser was not reachable from this session, so the pages were read in a browser that is not signed in anywhere. Whether Yab is already signed in to one of these places is therefore unknown.

## Facts used

Checked against [README.md](../../README.md), https://dayshade.coachsteff.live, the GitHub release list and the Homebrew cask.

- Name: Dayshade, version 1.11.0, free, AGPL-3.0-or-later (documentation and images CC BY-SA 4.0)
- macOS 15 or later, Apple silicon, Swift and SwiftUI, signed and notarized
- Website: https://dayshade.coachsteff.live
- Repository: https://github.com/CoachSteff/dayshade
- Download: https://github.com/CoachSteff/dayshade/releases/latest/download/Dayshade.dmg (answers 200, serves v1.11.0)
- Homebrew: `brew install --cask coachsteff/tap/dayshade`
- Developer: Steff Vanhaverbeke (CoachSteff)
- Price: free. No in-app purchases.

## Listing texts

Use these for every directory. None of the pages read today states a character limit; check the form's own counters when signed in.

**Name:** Dayshade

**Tagline (50 characters):** A calm, branded desktop for every screen you share

**One sentence:** Dayshade is a free, open-source menu bar app that draws a calm wallpaper that follows the sun, shows your own logo and hides your desktop icons before you share your screen.

**Description:**

Dayshade is a calm, branded desktop for every screen you share. Soft mesh gradients drift slowly behind your desktop icons, their colours follow the sun where you are, and they deepen when your Mac switches to dark mode.

- One click hides the desktop icons on every display, so a screen share or projector shows the wallpaper and your logos instead of your files.
- Place your own logos (SVG, PDF or PNG) on a grid.
- Eight themes with seven colour schemes each, plus your own schemes.
- Glassy bars and zones for the files on your desktop.
- It draws nothing while the screen sleeps or a full-screen app covers it, and slows down in Low Power Mode.

Free and open source (AGPL-3.0-or-later). For macOS 15 or later on Apple silicon. Signed and notarized.

**What makes it native:** written in Swift and SwiftUI, a menu bar app that sits at desktop level, with no third-party dependencies.

**Category:** Utilities, or Customization / Wallpaper where the place has it.

**Tags:** wallpaper, menu bar, screen sharing, presentation, desktop icons, open source

**Alternative to (AlternativeTo, MacBase):** to be chosen on the form from what the place lists. Candidates: Plash, 24 Hour Wallpaper.

## Screenshots

All show the neutral "Your Logo". Checked by looking at them.

| Use | File |
|---|---|
| Icon (square) | `Resources/icon-1024.png` |
| 1 | `docs/images/midday-light.jpg` |
| 2 | `docs/images/dawn-light.jpg` |
| 3 | `docs/images/night-dark.jpg` |
| 4 | `website/img/settings-colours-light.webp` |
| 5 | `website/img/settings-logos-light.webp` |

The two Settings pictures are WebP and portrait. If a form refuses WebP, convert a copy with `sips -s format png`.

## awesome-mac

- Upstream: https://github.com/jaywcjlove/awesome-mac (not a fork, not archived, pushed 22 December 2026)
- Rules: https://github.com/jaywcjlove/awesome-mac/blob/master/docs/CONTRIBUTING.md , https://github.com/jaywcjlove/awesome-mac/blob/master/docs/PULL_REQUEST_TEMPLATE.md and `.codex/skills/awesome-mac-maintainer/SKILL.md` in the repository
- Eligibility: eligible. No minimum stars or age. AI-assisted contributions are welcome under the same rules.
- Duplicate check: no "Dayshade" in the README, in issues or in pull requests before this one.
- Screenshots: none.
- Listing (Utilities > General Tools, English):
  `* [Dayshade](https://dayshade.coachsteff.live) - Menu bar app that draws a slow mesh gradient wallpaper that follows the sun, with your own logos and one-click hiding of desktop icons. [![][OSS]](https://github.com/CoachSteff/dayshade) ![][FREE] ![][NAT]`
- Status: opened as https://github.com/jaywcjlove/awesome-mac/pull/6467 (mergeable; the repository runs no checks on pull requests).

| Rule | Check |
|---|---|
| Search for duplicates | Done, none |
| Item is useful | Yes, explained in the pull request |
| One pull request per suggestion | Yes |
| Title-cased `[List Name](link)` | `[Dayshade](...)` |
| Alphabetical order in the category | Placed by each file's own order |
| New category | Not needed; Contents unchanged |
| Spelling, no trailing whitespace | `git diff --check` clean |
| Useful pull request and commit title | "Add Dayshade to General Tools" |
| One sentence, concise | Yes |
| All language files in step | README, zh, ja, ko and pt (translations are machine-made and the pull request says so) |
| Icons | OSS with repository link, FREE, NAT, as neighbouring entries do |
| Pull request template | Filled in, "New addition to list" ticked |

## open-source-mac-os-apps

- Upstream: https://github.com/serhii-londar/open-source-mac-os-apps (not a fork, not archived, pushed 22 December 2026)
- Rules: https://github.com/serhii-londar/open-source-mac-os-apps/blob/master/CONTRIBUTING.md , https://github.com/serhii-londar/open-source-mac-os-apps/blob/master/PULL_REQUEST_TEMPLATE.md and `Dangerfile`
- Eligibility: **not eligible today.** The pull request checklist requires "The repository has at least 5 stars". Dayshade has 0. No fork or pull request was made.
- Duplicate check: no "Dayshade" in `applications.json`, the README, issues or pull requests.
- Next step: when the repository has 5 stars, open the pull request below.

Entry for `applications.json`, sorted by title between "DAWN" and "Dayside":

```json
        {
            "categories": [
                "wallpaper",
                "menubar",
                "utilities"
            ],
            "icon_url": "https://raw.githubusercontent.com/CoachSteff/dayshade/main/Resources/icon-1024.png",
            "languages": [
                "swift"
            ],
            "official_site": "https://dayshade.coachsteff.live",
            "repo_url": "https://github.com/CoachSteff/dayshade",
            "screenshots": [
                "https://raw.githubusercontent.com/CoachSteff/dayshade/main/docs/images/midday-light.jpg",
                "https://raw.githubusercontent.com/CoachSteff/dayshade/main/docs/images/night-dark.jpg",
                "https://raw.githubusercontent.com/CoachSteff/dayshade/main/website/img/settings-colours-light.webp"
            ],
            "short_description": "Menu bar app with a calm wallpaper that follows the sun, your own logo and one-click hiding of desktop icons.",
            "title": "Dayshade"
        }
```

Pull request title: `Add Dayshade`

```markdown
## Project URL
https://github.com/CoachSteff/dayshade

## Category
wallpaper, menubar, utilities

## Description
Dayshade is a free, open-source menu bar app for macOS 15 or later on Apple silicon. It draws a calm mesh gradient wallpaper that follows the sun, shows your own logo and hides the desktop icons before you share your screen.

## Why it should be included to `Awesome macOS open source applications ` (optional)
It gives people who present or share their screen a tidy desktop, and its Swift and SwiftUI code is published as an example to learn from. I am the author.

## Checklist
- [x] Edit [applications.json](https://github.com/serhii-londar/open-source-mac-os-apps/blob/master/applications.json) instead of [README.md](https://github.com/serhii-londar/open-source-mac-os-apps/blob/master/README.md).
- [x] Only one project/change is in this pull request
- [x] Screenshots(s) added if any
- [x] Has a commit from less than 2 years ago
- [x] Has a **clear** README in English
- [x] The repository has at least 5 stars
- [x] List stays sorted by title
```

| Rule | Check |
|---|---|
| Search for duplicates | Done, none |
| One pull request per suggestion | Yes |
| Edit `applications.json`, not the README | Yes |
| Alphabetical by `title` | "DAWN", "Dayshade", "Dayside" |
| Format | Fields as in CONTRIBUTING; no `app_store_url` |
| Existing categories | `wallpaper`, `menubar`, `utilities` are all in use |
| Short description ending with a full stop | Yes |
| Recent commit, clear English README | Yes |
| At least 5 stars | **Fails today (0)**: tick only once it is true |
| Screenshot links | All answer 200 on `main` |

## AlternativeTo

- Rules: https://alternativeto.net/faq/ and https://alternativeto.net/about/terms/ . The site answered with a Cloudflare bot check (HTTP 403), so the pages were **not read directly**. What follows comes from a web search summary of those pages: adding an app needs an account with a verified e-mail address, then "Suggest new application" in the menu; new listings are reviewed.
- Eligibility: not confirmed from the page itself.
- Duplicate check: a web search found no Dayshade listing; the site's own search could not be opened.
- Listing: the texts above. Screenshots 1 to 5 and the icon.
- Status: **stopped.** Exact step: open https://alternativeto.net/faq/ in your own browser, pass the Cloudflare check, sign in or create an account, confirm the e-mail address, then choose "Suggest new application".

## MacUpdate

- Rules: https://www.macupdate.com/terms/website (terms of service; no separate submission guidelines were visible without signing in). Submit page: https://www.macupdate.com/content/submit
- Eligibility: Mac software; no other submission rule visible without signing in.
- Duplicate check: a web search found no Dayshade listing; the site's search did not keep the query in a signed-out browser, so it is not confirmed on the site.
- Listing: the texts above. Screenshots 1 to 5 and the icon.
- Status: **stopped.** Exact step: https://www.macupdate.com/content/submit goes to the sign-in page ("Continue with Google", e-mail link or password). Sign in or create an account, then submit.

## MacBase

- Rules: https://macbase.app/terms (sections 2 to 5) and https://macbase.app/llms.txt
- Eligibility: eligible on the face of it: a Mac app, downloadable from the developer's site, open source. Listing is free. Each listing is reviewed (AI model and person) before it goes live.
- Duplicate check: https://macbase.app/apps/dayshade does not exist (404).
- Listing: the texts above. The form starts from a website or GitHub link and fills in a draft; use the repository link, then correct the draft.
- Status: **stopped.** Exact step: https://macbase.app/submit goes to sign-in (GitHub, Google or e-mail code). The first sign-in creates an account.

## Mac App Supply

- Rules: https://macapp.supply/guidelines and https://macapp.supply/terms
- Eligibility: eligible on the face of it: a native macOS app with a working public URL. Curated by hand, inclusion not guaranteed. Only the owner or someone with permission may submit.
- Duplicate check: https://macapp.supply/apps/dayshade does not exist (404).
- Listing: the texts above; the icon and screenshots 1, 3 and 4.
- Status: **stopped.** Exact step: https://macapp.supply/submit goes to sign-in (e-mail and password) or "Sign up".

## MacNative

- Rules: https://macnative.io/guidelines and https://macnative.io/submit
- Eligibility: eligible on the face of it: native Swift and SwiftUI, menu bar, light and dark mode, keyboard shortcuts, downloadable and maintained. Needs a square icon and at least one real screenshot, and one honest sentence. Reviewed by hand; the free queue had 185 apps waiting.
- Duplicate check: https://macnative.io/apps/dayshade does not exist (404).
- Listing: the one sentence above plus "What makes it native"; the icon and screenshots 1, 3 and 4.
- Status: **stopped.** Exact step: https://macnative.io/submit shows "Sign in to submit an app". Sign in, then submit on the Free plan (the paid plans are not needed).
