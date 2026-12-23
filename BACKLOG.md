---
title: Backlog — dayshade
project: dayshade
next_id: 82
last_groomed: 2026-12-15
---

## Doing

## Ready

## Open
### B-061 Submit Dayshade to the official Homebrew cask  `P3`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) the gates hold on the day of submitting: CoachSteff/dayshade is older than 30 days and has at least 75 stars (225 if Steff opens the pull request herself, Homebrew's rule for self-submitted casks), checked with `gh repo view CoachSteff/dayshade --json createdAt,stargazerCount`; (2) `brew audit --new --cask dayshade` and `brew style` pass on the cask; (3) a pull request to Homebrew/homebrew-cask is open, and after it merges `brew install --cask dayshade` (without the tap) gives the latest version in a clean macOS 15 VM; (4) README, website and press kit name the official command, and the own tap stays or says how to move.
- Notes: Steff 2026-12-23 08:14 ("7a"): a next round, after the launch. Repo created 2026-11-27, so the age gate opens on 2026-12-27; on 2026-12-23 it has 0 stars, so the star gate decides. Earliest date to try: after the Product Hunt launch of 2027-01-29, once 75 stars are reached. Own tap already works.
- Checked: 2026-12-23

## Blocked
- Sprint: lead 261223-lean-cloud · worker: 261223-alert-vine; lead checks render and merged tests · attempt: 1 · model: claude-sonnet-5-6

### B-062 Prepare directory and list submissions for Dayshade  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) `docs/launch/listings.md` holds, for each of AlternativeTo, MacUpdate, MacBase, Mac App Supply, MacNative, open-source-mac-os-apps and awesome-mac: its rules URL read on the day, an eligibility verdict, a duplicate check, the listing text within that place's limits (English, no em dashes, no income claims) and the screenshots it needs named as existing files; (2) the two awesome-list pull requests follow every contributing rule (checked rule by rule in the file), one entry each, opened under CoachSteff, checks not failing; (3) each directory submitted with its confirmation or listing link recorded here, or stopped at a sign-up, captcha, mail confirmation or payment with that exact step named as a hand-over to Steff; nothing says launch conversations or feedback are handled by AI.
- Notes: Steff (2026-12-22) granted agents to open the pull requests under her GitHub account. Directory sign-ups that need a new account or a captcha: hand that one step to Steff, then continue.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-silent-vista · sprint session 261222-long-cherry (lane C) · worker: 261222-active-elk · attempt: 1 · model: claude-sonnet-5-6 · branch b-062
- Blocked: 2026-12-22 · (1) and (2) pass: `docs/launch/listings.md` merged; awesome-mac PR open under CoachSteff, https://github.com/jaywcjlove/awesome-mac/pull/6467 (MERGEABLE, all five READMEs). Waiting on: (a) open-source-mac-os-apps requires at least 5 stars in its PR template, Dayshade has 0 (checked 2026-12-22): open that PR once it has 5; (b) AlternativeTo, MacUpdate, MacBase, Mac App Supply and MacNative each need Steff to sign in or make an account; nothing filled in. Yab was unreachable for the worker, the lane and the lead, so whether she is already signed in is unknown. Question to Steff via orchestrator 261222-jade-gecko.
- Sprint: lead 261222-silent-vista (night round) · worker: 261222-neat-creek · attempt: 2 · model: claude-sonnet-5-6 · branch b-062n
- Night round 2026-12-22 (worker 261222-neat-creek): 13 more candidates checked, 7 skipped with reasons in listings.md, 6 opened under CoachSteff, all open (lead checked state and author): https://github.com/jaywcjlove/awesome-swift-macos-apps/pull/427, https://github.com/gendotnew/macos-apps/pull/401, https://github.com/jeffreyjackson/mac-apps/pull/202, https://github.com/onmyway133/awesome-swiftui/pull/136, https://github.com/abordage/awesome-mac/pull/122, https://github.com/SKaplanOfficial/Mac-Menubar-Megalist/issues/165. Still blocked on the five sign-in directories (Steff) and open-source-mac-os-apps (5 stars).

## Done

### B-079 PRODUCT.md: what Dayshade is, for whom, and how it is doing  `P1`
- Added: 2026-12-23 · source: Steff (15:19) via orchestrator 261223-steady-tulip, the product line (`product` skill); Product Hunt launch 29 January 2027
- Done when: (1) `PRODUCT.md` in the repo root from `product/PRODUCT.template.md`, under two screens, English; (2) one-liner equals the website hero tagline; audience and problem from the demo film (trainers, coaches, facilitators and speakers who share a screen with a room; "You switch screens or start sharing, and the whole room sees a cluttered desktop, instead of your brand."); three proof points visible in the film; accent colour 9B5DE5; (3) facts drawn from README, website and docs; open fields marked `<Steff>`; (4) AGENTS.md points to it.
- Draft: 2026-12-23 · developer agent 261223-wise-seal; committed locally. Open for Steff: the three metric targets and whether a "Made with" list of forks appears on the site.
- Done: 2026-12-23 · evidence: drafted, then completed with Steff's answers of 15:34 (targets 100 downloads, 3 schemes, 10 bug reports and ideas per month, review after day 30; no "Made with" list yet; launch channels and listing status under Launches); no `<Steff>` fields left; pushed.

### B-080 Community model: open source, single author, open to input  `P1`
- Added: 2026-12-23 · source: Steff's briefing "Briefing dev agents community model for Agentshade and Dayshade" (23 Dec 2026) via orchestrator 261223-steady-tulip; `product-launch/community-model.md`
- Done when: the briefing's outcome for this repo: (1) badges `feedback: bugs and ideas welcome` and `authorship: single author` replace `purpose` and `contributions` in `tools/badges.swift`, README and site regenerated; (2) `CONTRIBUTING.md`, README "Take part", `docs/faq.md` "How can you take part?" and the website FAQ in the briefing's copy, saying the same thing, with one link to `scheme-dayshade.yml` in the site's Open source section; (3) `.github/PULL_REQUEST_TEMPLATE.md`; (4) one CHANGELOG line under Unreleased and the credit format from then on; (5) `docs/colour-scheme-files.md` closes with "Share a scheme"; (6) the briefing's grep hits only history in CHANGELOG.md and BACKLOG.md; badges --check, press kit and `./test.sh` pass; (7) deployed and `--check` passes after Steff's grant, reads well in light and dark. The feedback repo side (templates, labels, README) is Agentshade's agent (261223-pearl-crystal).
- Notes: grant checkbox (CC0 1.0 text as written) confirmed by Steff on 23 Dec 2026. History in CHANGELOG.md and BACKLOG.md left as written.
- Done: 2026-12-23 · evidence: pushed and deployed under Steff's grant (15:34); `--check` passed; `./test.sh` 775 passed, badges in step, press kit rebuilt; the briefing's grep hits only CHANGELOG history. Live in Chrome and Playwright WebKit at 1440 and 390 px, light and dark: pills feedback "bugs and ideas welcome" and authorship "single author", no overflow; links 200 (feedback repo, Discussions, CONTRIBUTING.md, PR template), and bug, idea and scheme-dayshade.yml all exist in CoachSteff/feedback (scheme template published by 261223-pearl-crystal, CC0 checkbox as written; labels scheme, shipped, dayshade).

### B-081 Demo film on the site without an embedded subtitle stream  `P2`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-steady-tulip; `product-demo-video` (site default sound on, captions off)
- Done when: (1) `website/media/dayshade-demo.mp4` is the release file with sha1 25ad5fc6…, video and audio only (the mp4 muxer flags any subtitle stream as default, so Safari could show captions anyway); (2) Steff's site settings stay (sound on, captions off until chosen, `preload="metadata"`, the `.vtt` track); (3) press page and press kit carry the same file; (4) `./test.sh` passes; deployed and checked after Steff's grant.
- Done: 2026-12-23 · evidence: sha1 25ad5fc6 deployed, h264 + aac only; live in Chrome and WebKit, both widths and schemes: plays with sound (muted false), preload metadata, no caption track showing; press kit rebuilt with the same file.

### B-070 Re-film the Dayshade demo for the brand story, in dark mode  `P2`
- Added: 2026-12-23 · source: Studio orchestrator 261223-steady-tulip (creator), Steff approved the split and the new story on 2026-12-23; developer agent 261223-wise-seal
- Done when: (1) clean takes (no titles, captions or end card) of the public Dayshade release in a fresh macOS 15 Tart clone in dark mode, with only dummy files, two made-up brands (Northwind Learning, Studio Lumen; SVGs made for the film) and the neutral app, no user or machine name, no notifications; (2) shots in order: crowded desktop with the pointer heading for the menu bar, Hide Desktop Icons, the calm wallpaper with a logo, Settings › Logos with one brand placed and the other switched on and placed, a brand colour scheme imported (README format) and the day preview, the clean desktop again; (3) a draft cut without titles, `shots.json` (film second, take, take second) and a contact sheet of one frame per second, every frame looked at; (4) the recording tooling kept in `tools/demo-video/` so the film can be rebuilt; (5) everything delivered to the orchestrator's `data/takes/dayshade/`; nothing pushed, released or deployed until the voiced film comes back.
- Notes: replaces the B-055 story (hiding icons) with "your brand on every screen you share" for trainers, coaches, facilitators and speakers. The B-055 recorder lived only in session 261222-nimble-zinc; this item brings it into the repo, modelled on Agentshade's `tools/demo-video/`. The later step (replacing the site video, deploy) follows the orchestrator's message under Steff's grant of 2026-12-23.
- Takes delivered: 2026-12-23 · evidence: fresh Tart clone `dayshade-b070` (macOS 15.7.7, random MAC, dark mode, machine name "Mac", Lisbon), public Dayshade 1.11.1 from the release DMG (spctl: Notarized Developer ID); takes A2 (shots 1 to 3), B1 (shot 4), C1 (shot 5), D1 (shot 6) and E1 (alternative shot 5 with the Ocean theme's Day cycle), 3840x2160 HEVC; draft 75.0 s (1920x1080, 60 fps, no audio) cut by `tools/demo-video/cut.py tools/demo-video/cut-v2.json`, `shots.json` and a one-frame-per-second sheet, all 75 frames viewed (Opus): only dummy files, the two made-up brands and the app; the purple macOS screen-recording indicator is in the menu bar, as in B-055. Clone deleted, lock released. Files in the orchestrator's `data/takes/dayshade/`. Finding: a kept colour scheme hardly changes through a previewed day in dark mode (it only dims), hence take E1.
- Retake delivered: 2026-12-23 · evidence: after Steff's review (voice unchanged), a fresh clone `dayshade-b070` again (macOS 15.7.7, random MAC, dark mode, public 1.11.1, notarized, quarantined): F2 (shots A to C: crowded desktop with no logo, Hide Desktop Icons at 12.28 s, Show Logos and Bars at 13.68 s, Your Logo alone), G1 (shot D: Your Logo listed, Add Logo… 4.14 s, Open 10.77 s, Northwind dragged 14.05 to 16.36 s), H3 (shot E: Northwind scheme imported, Open 11.23 s, Preview a Whole Day 22.66 s), I2 (shot F: Your Logo and Northwind on the brand colours). Draft 69.7 s by `cut.py tools/demo-video/cut-v2-retake.json`, all 70 frames viewed (Opus), no Studio Lumen anywhere. Clone deleted, lock released. Files in the orchestrator's `data/takes/dayshade/v2/`. Findings: no single action hides the icons and shows the logo (two menu clicks, about 1.4 s apart); the first open panel after launch takes about 5 s (H2 lost its clicks, `scenes/h.prep` now warms it up); a zsh quoting slip made the settings undecodable and Dayshade silently fell back to its defaults (H1, I1 discarded).
- Done: 2026-12-23 · evidence: the voiced film approved by Steff (13:01, via 261223-steady-tulip) is live: `website/media/dayshade-demo.mp4` 46.0 s, 1920x1080, 60 fps, h264 + AAC + mov_text captions, faststart, 9.7 MB; new poster; `#demo` and the press page video are `muted` with `controls`, and carry a `<track kind="captions" srclang="en" label="English">` from `dayshade-demo.en.vtt` (converted from the SRT, which ships beside it; browsers do not read SRT in a track); new aria-label and section lead (no more "No sound" or 37 s). README GIF and the 10 s loop untouched. `./test.sh` 775 passed; pushed; `tools/deploy-website.sh` and `--check` passed; live media 200 (video/mp4, image/jpeg, text/vtt). Headless Chrome on the live page at 1440 and 390 px, light and dark: poster 1920x1080 shown, video readyState 4, duration 46, muted, 1 English track with 7 cues, no overflow, no third-party requests.
- Follow-up: 2026-12-23 · captions on by default (Steff via 261223-steady-tulip): `default` on both `<track>`s plus `website/captions.js` (Safari ignores `default` under its Automatic caption setting); the release mp4 was byte-identical to the deployed one (embedded subtitle already flagged default). Live check after play and a seek to 3.2 s, home and press at 1440 and 390 px: Chrome and Playwright WebKit both report the English track `showing` with the first cue active. 775 passed, deployed, `--check` passed.

### B-071 Make the README a short shop window  `P1`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-zesty-frost (sprint lead 261223-lean-cloud kickoff), goal "Dayshade's README is a short shop window; technical material in docs/; nothing private in tracked files; the website links the documentation"
- Done when: (1) README.md follows the App Docs skill section 1 order: tagline, badges, demo GIF and video (existing paths docs/images/dayshade-demo.gif and website/media/dayshade-demo.mp4, not renamed or re-recorded), screenshots, what it does, minimum requirements (B-074), install, basic use with the main Settings in a few lines, privacy in at most five plain bullets, a Documentation list linking every docs/ page, the two feedback forms (bug-report-dayshade.yml, idea-dayshade.yml), licence, author; (2) every fact is stated once (no fact repeated between sections), checked by reading; (3) no FAQ section: the full FAQ is docs/faq.md, linked from the Documentation list; (4) Licence is two lines: the code in this repository is AGPL-3.0-or-later; the documentation, website and images CC BY-SA 4.0; the "up to and including 1.2.0 under the GNU GPL" line moves to docs/ or CHANGELOG, not lost; (5) line count before (344) and after reported; (6) English, short paragraphs, active sentences, no em dashes, no emoji, never "No account needed", nothing saying feedback is handled by AI agents.
- Notes: Reference Agentshade README.md (github.com/CoachSteff/agentshade, its B-053). The demo media are being re-recorded by the Creator agent elsewhere: link them, do not touch them.
- Sprint: lead 261223-lean-cloud · worker: 261223-alert-vine · branch b-071 · attempt: 1 · model: claude-sonnet-5-6
- Done: 2026-12-23 · evidence: README 344 to 124 lines (b-071 76eff97, merge 4797f8b); order per App Docs section 1, five privacy bullets, licence two lines, no FAQ (docs/faq.md), GPL-to-1.2.0 line in CHANGELOG; orchestrator text pass approved 11:21; GitHub render checked (200, 15 images, 0 broken); demo media linked by existing paths, untouched
- Changelog: none, docs and website only

### B-072 Move the technical material into docs/ with an index  `P1`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-zesty-frost (sprint lead 261223-lean-cloud kickoff), goal "Dayshade's README is a short shop window; technical material in docs/; nothing private in tracked files; the website links the documentation"
- Done when: (1) docs/README.md is an index with headings, listing at least settings.md, privacy.md (full text, with headings), command-line.md (including "Checking the running app without a mouse" and its never-capture-the-full-screen rule), building.md (build, tests, release, website deploy, badges, cask, press kit), faq.md, ARCHITECTURE.md and testing/, and docs/launch/ under its own heading; docs/launch/ files stay where they are; (2) a diff of the old README (cdf617f) against README plus docs/ shows nothing useful lost, each old section mapped to its new home in the hand-back; (3) AGENTS.md pointers point at the new docs pages instead of README sections; (4) building.md describes release signing only through DAYSHADE_SIGN_IDENTITY, DAYSHADE_NOTARY_PROFILE and the git-ignored .release.env (B-073 seam), with no identity name, Team ID or profile name.
- Sprint: lead 261223-lean-cloud · worker: 261223-alert-vine · branch b-071 · attempt: 1 · model: claude-sonnet-5-6
- Done: 2026-12-23 · evidence: docs/README.md index plus settings, colour-scheme-files, privacy, command-line (mouse-free check section with the full-screen rule), building, faq; docs/launch/ under its own heading; old-README section map in worker hand-back 261223-alert-vine; AGENTS.md points at docs/; building.md uses only the two variables and .release.env
- Changelog: none, docs and website only

### B-073 Keep private signing details out of tracked files  `P1`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-zesty-frost (sprint lead 261223-lean-cloud kickoff), goal "Dayshade's README is a short shop window; technical material in docs/; nothing private in tracked files; the website links the documentation"
- Done when: (1) with .release.env sourced, `git grep -nIF -e "$DAYSHADE_SIGN_IDENTITY" -e "$DAYSHADE_NOTARY_PROFILE" -e "$TEAM_ID"` plus the identity's fixed prefix (TEAM_ID = the ten characters in brackets at the end of the identity) returns nothing at HEAD (README, build.sh, BACKLOG, CHANGELOG, docs/, website/, CONTRIBUTING, tools/), and no text says the app is signed with Steff's or CS Workx's identity; (2) build.sh release reads DAYSHADE_SIGN_IDENTITY and DAYSHADE_NOTARY_PROFILE from the environment, else sources a git-ignored .release.env in the repo root, and stops with exit 1 and a message naming the missing variable and pointing to docs/building.md; plain ./build.sh needs neither; (3) .release.env is in .gitignore and exists on this Mac in the main checkout with the current values; (4) a real notarized `./build.sh release` works from .release.env (notarytool Accepted, stapler validate, `spctl -a -vv` accepted, Notarized Developer ID) with DAYSHADE_TAP_DIR set to a throwaway clone of homebrew-tap that is deleted after, nothing pushed or published; (5) the same command without .release.env and without the variables fails with that message before any build work; (6) git history is not rewritten; the orchestrator is told the two App Docs section 4.5 notes (Team ID readable with codesign -dv; old README versions stay in history).
- Sprint: lead 261223-lean-cloud · worker: 261223-neat-pine · branch b-073 · attempt: 1 · model: claude-sonnet-5-6
- Done: 2026-12-23 · evidence: build.sh e9d5cf0 (merge 0c8cd04) reads DAYSHADE_SIGN_IDENTITY and DAYSHADE_NOTARY_PROFILE from env or .release.env, else exit 1 naming the missing one (lead re-ran: "A release build needs DAYSHADE_SIGN_IDENTITY and DAYSHADE_NOTARY_PROFILE ... see docs/building.md", exit=1); real release from .release.env: notarytool Accepted 49c045bc and 9c67d517, stapler validate passes, lead re-ran spctl on app and DMG: accepted, source=Notarized Developer ID; throwaway tap clone deleted, nothing published; .release.env (mode 600) in main checkout and b-073 worktree, git-ignored; lead grep at HEAD with the sourced values returns nothing outside this criterion text, which names no value; B-014 lines scrubbed (35b1a7e); no history rewrite
- Changelog: none, docs and website only

### B-074 State the minimum requirements in README and website  `P1`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-zesty-frost (sprint lead 261223-lean-cloud kickoff), goal "Dayshade's README is a short shop window; technical material in docs/; nothing private in tracked files; the website links the documentation"
- Done when: a short list, each value from the build or measured, appears in the README and in the website Install section (like Agentshade's #requirements): macOS 15 Sequoia or later (LSMinimumSystemVersion 15.0, swiftc target arm64-apple-macos15); Apple silicon only (lipo -archs on the public v1.11.1 binary: arm64); disk space about 3.3 MB (du -sh of the public v1.11.1 Dayshade.app; DMG 1.9 MB); Location permission, optional (NSLocationWhenInUseUsageDescription, entitlement personal-information.location); internet only for optional features (update check off by default, place search, feedback links), as verified in B-075. Values measured by the lead 2026-12-23 from the public v1.11.1 DMG.
- Sprint: lead 261223-lean-cloud · worker: 261223-alert-vine (README) + 261223-apt-hawk (website) · attempt: 1 · model: claude-sonnet-5-6
- Done: 2026-12-23 · evidence: README "Minimum requirements" and website Install #requirements: macOS 15 (LSMinimumSystemVersion 15.0), Apple silicon only (lipo arm64), about 3.3 MB (du of public v1.11.1 app), Location optional, internet only for optional features; live after deploy
- Changelog: none, docs and website only

### B-075 Check every public claim against the code  `P1`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-zesty-frost (sprint lead 261223-lean-cloud kickoff), goal "Dayshade's README is a short shop window; technical material in docs/; nothing private in tracked files; the website links the documentation"
- Done when: every privacy and behaviour claim in README, docs/ and website/ is traced to code with a file:line in the hand-back: update check off by default (Sources/Settings.swift:122), location use, place search (CLGeocoder), feedback links (what they carry), anything else that reaches the network; any mismatch is fixed in the text; a code change is not made but raised to the orchestrator; never claims the update check is the only network call; the website's privacy lines match docs/privacy.md in substance.
- Sprint: lead 261223-lean-cloud · worker: 261223-alert-vine (README, docs) + 261223-apt-hawk (website) · attempt: 1 · model: claude-sonnet-5-6
- Done: 2026-12-23 · evidence: claims traced with file:line by both workers (Settings.swift:122, UpdateCheck.swift:110-128, Location.swift:37,43, Feedback.swift:12-13, App.swift:351 and more); fix: privacy.md now shows the Accept header too; website privacy lines match docs/privacy.md (lead compared); no code change needed
- Changelog: none, docs and website only

### B-076 Drop other-platform text from repo docs and open-source lines about Windows from the website  `P1`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-zesty-frost (sprint lead 261223-lean-cloud kickoff), goal "Dayshade's README is a short shop window; technical material in docs/; nothing private in tracked files; the website links the documentation"
- Done when: (1) `git grep -nIi windows -- README.md docs CONTRIBUTING.md` finds no mention of Windows or another platform or its licence (Mac window/Windows-as-UI words excepted, listed in the hand-back), including docs/launch/product-hunt-draft.md, and no badge alt text names one; (2) the website keeps its "Download for Windows" coming-soon buttons and "a Windows version is coming soon" lines but has no sentence about which version is open source: the Open source paragraph loses "the Windows version, when it comes, will not be open source", and the FAQ question "Why is the Windows version closed?" is gone from the website and README.
- Sprint: lead 261223-lean-cloud · worker: 261223-alert-vine (repo docs) + 261223-apt-hawk (website) · attempt: 1 · model: claude-sonnet-5-6
- Done: 2026-12-23 · evidence: git grep windows/linux/android/ios in README, docs, CONTRIBUTING: only Mac window words; product-hunt-draft line removed; website: Windows open-source clause and FAQ "Why is the Windows version closed?" removed, coming-soon buttons and notes kept; live check: 0 matches
- Changelog: none, docs and website only

### B-077 Documentation button and links on the website  `P1`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-zesty-frost (sprint lead 261223-lean-cloud kickoff), goal "Dayshade's README is a short shop window; technical material in docs/; nothing private in tracked files; the website links the documentation"
- Done when: (1) a "Documentation" button is first in the brand bar, before "Report a bug" and "Suggest an idea", same style, linking https://github.com/CoachSteff/dayshade/tree/main/docs; (2) below about 600 px the three show "Docs", "Bug", "Idea" on one row, screen readers keep the full names (Steff approved for Agentshade 23 Dec 07:55); (3) the same link in the Open source section and the footer; (4) `html { scroll-padding-top }` set to the measured sticky bar height plus a margin so anchors land below the bar; (5) checked at 1440, 768, 600, 390 and 320 px, light and dark, no horizontal overflow (scrollWidth equals clientWidth), screenshots named; (6) markup and CSS follow Agentshade's where it fits; (7) deployed with tools/deploy-website.sh and `--check` passes (lead).
- Sprint: lead 261223-lean-cloud · worker: 261223-apt-hawk · branch b-077 · attempt: 1 · model: claude-sonnet-5-6
- Done: 2026-12-23 · evidence: b-077 5e28e0b and 1c17532 (merge c73d112): Documentation first in the brand bar on home and press page, Docs/Bug/Idea below 600 px with full names for screen readers, link in Open source and footer, scroll-padding-top 88px (bar 73 px); 1440/768/600/390/320 light and dark no overflow (worker), lead viewed 320 light, 1440 dark, 390 dark, press 320 dark; deployed 2026-12-23, tools/deploy-website.sh --check passed, live home has 3 docs links, press 1
- Changelog: none, docs and website only

### B-078 Links, render and tests pass after the docs split  `P1`
- Added: 2026-12-23 · source: Steff via orchestrator 261223-zesty-frost (sprint lead 261223-lean-cloud kickoff), goal "Dayshade's README is a short shop window; technical material in docs/; nothing private in tracked files; the website links the documentation"
- Done when: (1) every relative link and image in README.md and docs/**/*.md resolves (count reported, none broken); (2) the GitHub render of README and each docs page looked at after push, no broken images; (3) ./test.sh passes on the merged result, including badges, website pill and press-kit checks (tools/press-kit.sh rerun if website/press changes); (4) no release branch is waiting, or the changes are merged into it.

- Done: 2026-12-23 · evidence: link check 77 relative links in README and docs, 0 broken (lead script; 2 code-span examples in listings.md ignored); GitHub render of README and 14 docs pages 200, 0 broken images; ./test.sh 775 passed on merged main 0c8cd04; no release branch waiting
- Changelog: none, docs and website only


- Update 2026-12-23: Steff made the five directory accounts ("1a"), answered MacNative (upvote only apps she uses, badge yes) and asked for a "Listed on" footer row (live, 7c8b83e: the four merged GitHub lists). Worker 261223-clear-glacier (sonnet, Yab via a stdio client because the harness's yab-browser connection fails): AlternativeTo, MacUpdate, MacBase and Mac App Supply submitted on free plans, pending review (no paid options); MacNative parked (none of 21 to 27 Dec launches is an app she uses), retry from 2026-12-28. Details in `docs/launch/listings.md` (merged f921375). Still open: awesome-mac 6467, gendotnew 401, Megalist issue 165, open-source-mac-os-apps at 5 stars. Add each live listing to the footer row (checklist in listings.md).
### B-068 Add Steff's press photo, location and contact to the press kit once she decides  `P2`
- Added: 2026-12-22 · source: sprint 261222-silent-vista, B-059 (night round: shipped without them)
- Done when: per Steff's answers to (1) which photo, (2) whether the photo stays outside CC BY-SA (then README Licence and TRADEMARKS.md name the file as all rights reserved, press use only), (3) a contact link, and (4) whether the bio names her town: the press page and zip follow them, `tools/press-kit.sh --check` and `./test.sh` pass, live after `tools/deploy-website.sh`.
- Notes: Steff's answers 2026-12-23 08:14 via orchestrator 261222-jade-gecko: (1) her real portrait from Google Drive (CoachSteff - Pictures/Steff-VanHaverbeke.jpeg); (2) "a", outside CC BY-SA, only for stories about Dayshade or about her; (3) "a", https://coachsteff.live/en/contact; (4) yes, her town in her own words; (6) the earlier AI-edited photo must not stay public.
- Done: 2026-12-23 · evidence: (1) `website/press/steff-vanhaverbeke-portrait.jpg` 1200 x 1600, re-encoded with all metadata dropped (only a JFIF header left, no EXIF, GPS or comment), shown beside the bio with a download link and in the zip (9 files, 13.8 MB); (2) "Using the pictures" says the photo is not under the licence and is only for stories about Dayshade or about her; TRADEMARKS.md and README Licence name the file; (3) "For interviews and questions, contact Steff" links to coachsteff.live/en/contact, also in the zip text; (4) bio ends with her town sentence. Old photo: branch b-059 (fully merged into main, nothing unmerged) deleted on GitHub and locally; the file is in no tree of main and not live (404), but stays in main's history at 72088ea (removing it needs a force-push of main, not done). Texts: voice check rhythm warnings only (English: gate decides), gate PASS 81 0 high, brand-voice clean. `./test.sh` 775 passed. Lead viewed the section at 1440 light and 390 dark. Moved 2026-12-23 08:18 (Steff, "c"): photo and town go to coachsteff.live instead; the press page keeps the bio without town or photo, "Photo and full bio: coachsteff.live/en/about" and the contact link; zip 8 files, 13.4 MB; both portraits and the town sentence removed from the whole git history (one approved force-push, backup mirror in ~/Developer/_backups/dayshade-mirror-20261223.git).

### B-069 Keep accent controls in light page snapshots when another app is in front  `P3`
- Added: 2026-12-22 · source: sprint 261222-silent-vista, B-025 worker
- Done when: `-snapshotSettings` of a light page with another app frontmost draws toggles and accent buttons in the accent colour, byte-equal to the frontmost picture; dark output unchanged; `./test.sh` passes.
- Notes: B-025 limited its becomeMain/becomeKey step to dark pages so light output stayed byte-equal; dropping that dark check should fix light too (untested). Today's workaround (project memory): bring the snapshot app to the front via System Events.
- Checked: 2026-12-22
- Sprint: lead 261222-silent-vista (night round, orchestrator 22:46) · worker: 261222-bold-eddy · attempt: 1 · model: claude-opus-5-6 · branch b-069
- Done: 2026-12-22 · evidence: Sources/App.swift:39-44 makes the Settings window main and key before every snapshot (dark-only and no-sidebar conditions removed). Worker's byte comparisons: every light page with Finder in front equals the frontmost picture; every dark page byte-equal before and after; the sidebar, grey when inactive before, now equals the frontmost picture in light and dark. Lead reviewed the general page triptych (Opus): before-inactive grey, after-inactive and after-frontmost violet and identical. `./build.sh` ok, `./test.sh` 775 passed at the merge. Changelog line widened (B-025, B-069). Worker 261222-bold-eddy, attempt 1, claude-opus-5-6.


### B-025 Draw vibrant controls in dark page snapshots  `P3`
- Added: 2026-12-21 · source: sprint 261221-sharp-gem, B-012 worker
- Done when: `-snapshotSettings -settingsPane general -forceAppearance dark` shows toggles and accent buttons in the accent colour like the real dark window (compared with a `screencapture -l`), light page output byte-equal to before; `./test.sh` passes.
- Notes: same cause as B-012 (vibrant layers skipped by `cacheDisplay`); the B-012 fix runs only with `-snapshotSidebar`.
- Checked: 2026-12-21
- Sprint: lead 261222-silent-vista (night round, item 6) · worker: 261222-refined-glass · attempt: 1 · model: claude-opus-5-6 · branch b-025
- Done: 2026-12-22 · evidence: cause was not vibrancy but an inactive window (another app in front draws accent controls grey). Sources/App.swift snapshot branch makes the Settings window main and key 0.5 s before the picture, dark pages only, without taking focus. Lead reviewed (Opus) the dark general page with another app in front: toggles, segmented control and Record Shortcut / Export / Reset buttons in violet; worker: byte-equal to the frontmost picture, light general byte-equal before and after, compared with a window-only capture of the worker's own build launched with `-openSettings YES -forceAppearance dark` (same controls in accent; colour-profile difference only). `./build.sh` ok, `./test.sh` 775 passed at the merge. Follow-up B-069 for light pages. Worker 261222-refined-glass, attempt 1, claude-opus-5-6.


### B-026 Honour -forceAppearance for the Settings window on a normal launch  `P3`
- Added: 2026-12-21 · source: sprint 261221-sharp-gem, B-012 worker
- Done when: `-openSettings YES -forceAppearance dark` opens a dark Settings window while the system is light, so live checks can capture dark without touching the system setting; normal launch without the argument unchanged.
- Notes: macOS 27 ignores `-AppleInterfaceStyle Dark`; `Sources/App.swift` applies `forceAppearance` only to snapshots.
- Checked: 2026-12-21
- Sprint: lead 261222-silent-vista (night round, item 6) · worker: 261222-wise-deer · attempt: 1 · model: claude-opus-5-6 · branch b-026
- Done: 2026-12-22 · evidence: Sources/App.swift:25-29 sets NSApp.appearance from `-forceAppearance` at every launch (helper `forcedAppearance`, App.swift:132), nothing set without it; Tests/AppearanceTests.swift; README line on the option updated; `./build.sh` ok and `./test.sh` 775 passed at the merge (lead). Lead reviewed (Opus): a macOS 15.7.7 VM with the system light and `-forceAppearance dark` shows a dark Settings window; on the host (macOS 27, system dark, Steff's automatic appearance, not changed) `-forceAppearance light` shows a light window and a normal launch follows the system. Not captured: forced dark on a light macOS 27 (the host was dark). Steff's defaults restored (content equal). Changelog: none, internal. Worker 261222-wise-deer, attempt 1, claude-opus-5-6.


### B-024 Move the DMG step from hdiutil to diskutil image  `P3`
- Added: 2026-12-21 · source: session 261221-lean-bamboo, B-018
- Done when: `./build.sh release` builds and mounts no image with `hdiutil` (macOS 27 prints "'hdiutil create' is deprecated, use 'diskutil image create'"), and the resulting DMG still passes B-018's checks 2 and 4.
- Checked: 2026-12-21
- Sprint: lead 261222-silent-vista (night round, item 6) · worker: 261222-deft-cobble · attempt: 1 · model: claude-sonnet-5-6 · branch b-024
- Done: 2026-12-22 · evidence: build.sh:91 `diskutil image create from --format UDZO --volumeName "Dayshade"` (the old DMG is removed first at build.sh:87); `grep -n hdiutil build.sh test.sh tools/*` finds nothing (lead). Worker ran `DAYSHADE_TAP_DIR=/tmp/b024-tap ./build.sh release`: no deprecation line, notarization accepted; B-018 checks 2 and 4 on the quarantined DMG: spctl accepted `Notarized Developer ID`, stapler valid, mounted read-only with the app and the Applications link, app 1.11.1 (264) passes codesign/spctl/stapler. Real tap untouched (head 438e9a3). `./test.sh` 772 passed at the merge. Note: the DMG volume is now APFS (was HFS+); open it in the clean macOS 15 VM at the next release. Changelog: none, internal. Worker 261222-deft-cobble, attempt 1, claude-sonnet-5-6.


### B-066 Quit Dayshade on `brew uninstall`  `P2`
- Added: 2026-12-22 · source: sprint 261222-silent-vista, B-057 (lane C 261222-long-cherry)
- Done when: (1) the tap's `Casks/dayshade.rb` has `uninstall quit: "io.github.coachsteff.dayshade"`, kept by `tools/update-tap.sh` and checked by `./test.sh`; (2) on a clean macOS 15 VM, `brew uninstall --cask dayshade` while Dayshade runs ends the process; (3) tap pushed after the matching GitHub release exists.
- Notes: found in B-057: uninstall removes the app but it keeps running (wallpaper, menu bar icon) until quit. Until fixed, texts that give `brew uninstall` say to quit Dayshade first. Bundle id to verify against Info.plist.
- Checked: 2026-12-22
- Sprint: lead 261222-silent-vista (night round) · worker: 261222-prime-iron · attempt: 1 · model: claude-sonnet-5-6 · branch b-066 (dayshade) and b-066 (homebrew-tap)
- Done: 2026-12-22 · evidence: (1) tools/update-tap.sh writes `uninstall quit: "io.github.coachsteff.dayshade"` after `app`, ./test.sh fails without it (worker showed exit 1 with the old script), 772 passed at merge 98d3c8e; (2) tap main 47aff03 (fix for 1.11.0) then 438e9a3 (1.11.1, line kept; lead checked the raw cask on GitHub); (3) fresh macOS 15.7.7 VM: public cask left pid 1814 running after uninstall; new cask quit it, no process, app or cask left; clone deleted. Existing installs get it after `brew upgrade`/`reinstall` (in the changelog). Worker 261222-prime-iron, attempt 1, claude-sonnet-5-6.
- Released: v1.11.1
- Public v1.11.1 check (2026-12-22, fresh macOS 15.7.7 VM, `docs/launch/vm-retest-v1.11.1.md`): DMG sha256 bf42dce7… equals the release asset, spctl Notarized Developer ID, stapler valid, only Your Logo (lead viewed the Logos screenshot); `brew install --cask coachsteff/tap/dayshade` 1.11.1 ran (pid 1714) and `brew uninstall` printed "Quitting application 'io.github.coachsteff.dayshade'... quit successfully", no process, app or cask left.

### B-065 Open the Dayshade bug form from the app's "Send Feedback…"  `P2`
- Added: 2026-12-22 · source: sprint 261222-long-eddy (B-063)
- Done when: `Sources/Feedback.swift` opens `template=bug-report-dayshade.yml` (App preset to Dayshade) with app-version and macos-version still prefilled; unit test updated; live click shows App, App version and macOS version filled; ships with the next app release.
- Notes: today it opens the shared `bug-report.yml`, whose App dropdown cannot be prefilled from the URL.
- Checked: 2026-12-22
- Sprint: lead 261222-silent-vista (night round, orchestrator 261222-jade-gecko 22:10) · worker: 261222-early-nebula · attempt: 1 · model: claude-sonnet-5-6 · branch b-065 · ships in v1.11.1
- Done: 2026-12-22 · evidence: Sources/Feedback.swift:12 opens `template=bug-report-dayshade.yml&app-version=…&macos-version=…` (the form presets App and sets the labels; field ids confirmed with `gh api`); Tests/FeedbackTests.swift:5 asserts the exact URL; `./test.sh` 772 passed at merge 2e8032b. Live click with the form shown prefilled NOT verified: GitHub requires sign-in and the Yab browser was unreachable; headless Chromium showed the sign-in redirect keeps template and both versions in return_to. Worker 261222-early-nebula, attempt 1, claude-sonnet-5-6.
- Released: v1.11.1
- Public v1.11.1 check (2026-12-22, fresh macOS 15.7.7 VM, worker 261222-zesty-crow, `docs/launch/vm-retest-v1.11.1.md`): Send Feedback… opened https://github.com/login?return_to=…/issues/new?template=bug-report-dayshade.yml&app-version=1.11.1&macos-version=15.7.7 (lead read the decoded URL file); the signed-in form itself still not seen.

### B-067 LinkedIn crops of the demo video  `P2`
- Added: 2026-12-22 · source: orchestrator 261222-jade-gecko (night round, 22:10)
- Done when: (1) 1080x1350 (4:5) and 1080x1080 versions of the 37 s demo and of the 10 s loop, h264, yuv420p, no audio, same content; (2) every caption fully inside the frame and readable at phone size, checked on a contact sheet of one frame per second; (3) only Your Logo and dummy files; (4) paths given to the orchestrator; nothing posted.
- Sprint: lead 261222-silent-vista (night round) · worker: 261222-prime-ocean · attempt: 1 · model: claude-opus-5-6 · not published (session data folder)
- Done: 2026-12-22 · evidence: (1) lead's ffprobe: demo 1080x1350 and 1080x1080 at 37.4 s, loop 1080x1350 and 1080x1080 at 10.0 s, h264, 30 fps, video stream only (7.1 to 9.1 MB and 2.1 to 2.6 MB); re-cut by ffmpeg from the B-055 4K takes and caption images with a crop that follows the action, same texts and timing; (2) lead viewed a one-frame-per-second contact sheet of the 4:5 demo (Opus): every caption inside the frame and readable, the click, the colours and the logo drag visible; (3) only Your Logo, dummy files, the app and the VM menu bar; (4) files in the lead's session data folder `linkedin/` (not published), paths sent to orchestrator 261222-jade-gecko. Rebuild: `bash work/all.sh` there.


### B-059 Build a press kit page  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) `website/press/index.html` in the site's style, linked from the footer as "Press kit", offers the app icon (1024x1024 PNG), five screenshots with the neutral logo from clean settings, the demo video (linked from ../media/), one paragraph about Dayshade, the facts line (version, macOS 15 or newer on Apple silicon, free, site, download, uninstall via Trash or `brew uninstall --cask dayshade`), Steff's photo and bio; (2) the facts-line version is generated by `tools/badges.swift` from build.sh and `./test.sh` fails when it differs; (3) one zip under `website/press/`, built by a script in `tools/`, holding all of it; `unzip -t` passes and its contents match the page; (4) bio and photo taken from coachsteff.live, source URLs recorded, name spelled Vanhaverbeke; (5) reviewed by the CoachSteff.live Studio (voice check, brand-voice review and quality-control gate, then the orchestrator's pass); (6) every link resolves in a local preview at 1440 and 390 px, light and dark, `./test.sh` passes, and it is live after `tools/deploy-website.sh`.
- Notes: after B-055. Press mails go out 2027-01-20.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-silent-vista · sprint session 261222-nimble-zinc (lane A) · worker: 261222-silver-spring · attempt: 1 · model: claude-opus-5-6 · branch b-059
- Held: 2026-12-22 · ready to merge on branch b-059 at 9d18477 (worker 261222-silver-spring, attempt 1, claude-opus-5-6; lane checks pass, Studio texts passed by orchestrator 261222-jade-gecko with the town sentence removed and the version generated). Not merged: any deploy publishes all of website/, and Steff's answers are pending on (1) the press photo from coachsteff.live/en/about, (2) the photo outside CC BY-SA, (3) a press contact link. Merge and deploy by the lead after her answers.
- Night round (orchestrator 22:10, Steff asleep, her answers pending): ship the press page WITHOUT Steff's photo, without her town ("Belgian" only) and without a contact link; licence paragraph without the photo sentence. Photo, location and contact wait on Steff's answers (follow-up once she answers).
- Sprint: lead 261222-silent-vista (night round) · worker: 261222-rapid-woods · attempt: 2 · model: claude-sonnet-5-6 · branch b-059
- Done: 2026-12-22 · evidence: live https://dayshade.coachsteff.live/press/ (200) and the zip (200, 13.4 MB, 8 files, `unzip -t` clean); footer "Press kit" link live. (1) icon 1024 PNG, five screenshots with only Your Logo (lead saw the live page at 1440 light and 390 dark, the logos picture loads lazily, 1188 px), the demo video, paragraph, facts line with "quit Dayshade, then" uninstall, bio; Steff's photo deliberately left out (orchestrator 22:10, her answer pending, follow-up B-068); (2) version generated by `tools/badges.swift`/`tools/press-kit.sh --check` in `./test.sh`; (3) zip built by `tools/press-kit.sh`, in step; (4) bio from coachsteff.live/en/about, "Belgian" without town, and the lead replaced "co-founder of The House of Coaching and founder of CS Workx" with the claims-ledger line C09 "partner in The House of Coaching"; (5) voice check rhythm warnings only (English: gate decides), quality-control gate PASS 85 0 high on the final page, brand-voice clean, orchestrator's text pass; (6) `./test.sh` 772 passed, deployed 2026-12-22 ~22:25, `--check` passed. Worker 261222-rapid-woods attempt 2 (sonnet); first build 261222-silver-spring (opus).
- Released: v1.11.1

### B-055 Make a 30–45 s demo video and a 10 s GIF of Dayshade  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) `website/media/dayshade-demo.mp4`: ffprobe shows h264, yuv420p, at least 1920x1080, 30 to 45 s, 30 fps or more, no audio stream, faststart, at most 20 MB; (2) recorded from the running public v1.11.0 app (in a fresh macOS 15 Tart clone, neutral user, dummy Desktop files), in order: a desktop full of files, one click on Hide Desktop Icons in the menu bar menu, colours following the sun through a day, a logo placed on the grid in Settings > Logos; English on-screen text, no em dashes, readable at 390 px; (3) a 10 s (plus or minus 0.5) loop `docs/images/dayshade-demo.gif` under 5 MB, plus a WebM or MP4 loop for social under 5 MB; (4) a contact sheet of one frame per second, reviewed frame by frame on Opus: only Your Logo, none of Steff's settings, places, files, user or machine name, no notifications; (5) README shows the GIF near the top with alt text; `website/index.html` has `#demo` at the agreed seam with a plain `<video controls preload="none" playsinline poster>`, no third-party requests; checked at 1440 and 390 px, light and dark; `./test.sh` passes.
- Notes: after B-048 and B-049. Needed for Product Hunt, Reddit and the press kit. Live recording needs Steff's installed copy quit (desktop lock).
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-silent-vista · sprint session 261222-nimble-zinc (lane A) · worker: 261222-swift-slate · attempt: 1 · model: claude-opus-5-6 · branch b-055
- Done: 2026-12-22 · evidence: (1) lead's ffprobe: h264, yuv420p, 1920x1080, 60 fps, 37.4 s, no audio, 11.0 MB, faststart (lane); (2) recorded from the public v1.11.0 in a clean macOS 15 Tart clone with dummy files: full desktop, one click on Hide Desktop Icons, dawn to night labelled sped up, logo dragged on the grid, end card; (3) `docs/images/dayshade-demo.gif` 10.0 s, 4.67 MB, and `website/media/dayshade-loop.mp4` 10.0 s, 3.3 MB; (4) lead viewed a contact sheet of one frame per second (Opus): only Your Logo, dummy files, nothing of Steff's, no dialogs; (5) README GIF near the top, `#demo` after the hero with a plain `<video>`, no third-party scripts on the live page; lead's headless captures at 1440 and 390 px, light and dark, no overflow. `./test.sh` 772 passed at the merge; deployed 2026-12-22 ~20:55, `--check` passed, live `/media/dayshade-demo.mp4` 200 video/mp4. Sprint: lane A 261222-nimble-zinc, worker 261222-swift-slate, attempt 1, claude-opus-5-6.
- Studio review (2026-12-22, after deploy, asked by orchestrator 261222-jade-gecko): `#demo` heading and sentence plus the six video captions. quality-control gate PASS 96, 0 high (one `self_answer` tell: the opening caption "About to share your screen?" is answered by the next shot; kept as the hook). Brand-voice: sentence case, no em dashes, no banned phrases, no hype; no change. steff-writer voice_check FAIL on rhythm only (average 7.2 words, short lines): captions are short by design, and the steff-writer skill says its rhythm measure is for Dutch, the gate is the check for English. No caption is factually wrong; no site change, no re-record.
- Released: v1.11.1

### B-057 Re-test the launch release from DMG and Homebrew on a clean macOS 15 VM  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: on a fresh Tart clone of the macOS 15 image: (1) `sw_vers` 15.x, `spctl --global-enable` run and "assessments enabled", no Dayshade present; (2) the quarantined `releases/latest/download/Dayshade.dmg` matches the GitHub asset sha256, DMG and app pass spctl "accepted, source=Notarized Developer ID", `stapler validate` passes, the app copied to /Applications keeps quarantine and opens through the real first-open dialog; a screenshot of the guest desktop and the Logos pane shows the neutral Your Logo and no CoachSteff or THOC logo; version 1.11.0; (3) that copy removed, then `brew install --cask coachsteff/tap/dayshade` installs and starts 1.11.0, and `brew uninstall --cask dayshade` leaves no app and no cask listed; (4) `docs/launch/vm-retest-v1.11.0.md` records versions, commands and outcomes; the clone is deleted, the base image kept.
- Notes: after the next release (v1.11.0, with B-048 to B-054). B-022 is the earlier v1.7.0 run; recipe in project memory.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-silent-vista · sprint session 261222-long-cherry (lane C) · worker: 261222-light-creek · attempt: 1 · model: claude-opus-5-6 · branch b-057
- Done: 2026-12-22 · evidence: `docs/launch/vm-retest-v1.11.0.md` (merged): (1) fresh Tart clone, macOS 15.7.7 (24G720), assessments enabled, no Dayshade before; (2) DMG sha256 beda2a85…61c5 equal to the GitHub asset digest (lead rechecked with `gh release view`), spctl accepted `source=Notarized Developer ID`, stapler validated, quarantine kept, standard first-open dialog, About 1.11.0 (216), only Your Logo (screenshot review on Opus by worker 261222-light-creek); (3) `brew install --cask coachsteff/tap/dayshade` 1.11.0 starts, `brew uninstall --cask dayshade` leaves no app and no cask; (4) clone deleted (lead: `tart list` shows only the base image and lane A's dayshade-b055). Finding: uninstall leaves a running Dayshade open, follow-up B-066.


### B-056 Add a "How it was built" section to the website  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) `#how-it-was-built` after `#faq` on website/index.html tells the full story: THOC Wall origins, the rename to Dayshade and the CoachSteff brand, the release history, AI coding agents, backlog and sprints (links to BACKLOG.md, CHANGELOG.md, docs/ARCHITECTURE.md), that the content, the launch campaign and the social media planning are made with AI in the CoachSteff.live Studio (linked), the recounted test count, Developer ID signing and notarization, no telemetry (network paths stated precisely as in B-058); (2) every number has its count command recorded in this item, run on the day of publishing; (3) reviewed by the CoachSteff.live Studio (voice check, brand-voice review and quality-control gate, then the orchestrator's pass); Steff does not review; (4) no em dashes, checked at 1440 and 390 px light and dark, the rest of the page unchanged.
- Notes: Steff (2026-12-22): tell it fully, with agents and numbers; the story is part of the education she builds with her audience. Base it on the repo history and LeftBrain, not on memory.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-silent-vista · sprint session 261222-cool-fountain (lane B) · worker: 261222-fine-pulsar · attempt: 1 · model: claude-sonnet-5-6 · branch b-058 (with B-058)
- Done: 2026-12-22 · evidence: (1) `#how-it-was-built` live after `#faq` with THOC Wall origin and rename (27 Nov 2026, git log), release history (CHANGELOG), agents, backlog, sprints, links to BACKLOG.md, CHANGELOG.md, ARCHITECTURE.md and the CoachSteff.live Studio, 772 tests, Developer ID and notarization, no telemetry; (2) counts rechecked by the lead at a68eecb on 22 Dec: `git rev-list --count` 230, AI co-authored 190 (`git log -i --grep='co-authored-by:.*\(claude\|craft agent\)'`), 14 changelog versions, 10 GitHub releases, 65 backlog items (`grep -cE '^### B-'`), `./test.sh` 772; (3) voice check, brand-voice, quality-control passed, Studio pass by orchestrator 261222-jade-gecko; (4) lead's headless captures at 1440 and 390 px, light and dark, no overflow. Merge e77da56, deployed 2026-12-22 ~20:40, `--check` passed.
- Released: v1.11.1

### B-058 Write the launch FAQ on the website and in the README  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) `#faq` after "Open source" on website/index.html and a matching FAQ in README.md answer, with the same facts: why no contributions (per CONTRIBUTING.md), why the Windows version is closed (no date, no requirements), what Dayshade costs in CPU and battery, what it sends over the network, how it was built (linking `#how-it-was-built`); (2) CPU measured again on the public v1.11.0 release build, with method, settings, sample count and number recorded in this item; the README CPU line matches it; the battery answer says what was and was not measured; test count recounted from `./test.sh`; (3) the network answer lists every path found in Sources: the opt-in daily update check, the manual Check for Updates, Apple geocoding when you use location or place search, links opened in your browser; (4) reviewed by the CoachSteff.live Studio (voice check, brand-voice review and quality-control gate, results recorded, then the orchestrator's pass); (5) no em dashes, checked at 1440 and 390 px light and dark, the rest of the page unchanged.
- Notes: the launch-plan answer on the licence: the macOS code is a learning example you may copy, the Windows version is a separate product. Steff (2026-12-22): she does not review; the texts go through the CoachSteff.live Studio.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-silent-vista · sprint session 261222-cool-fountain (lane B) · worker: 261222-fine-pulsar · attempt: 1 · model: claude-sonnet-5-6 · branch b-058
- CPU method (2026-12-22, lane B worker 261222-fine-pulsar): public v1.11.0 zip from the GitHub release, run from a temp folder with default settings (`-settings.v1` {schemaVersion 1, scheme cycle}), Mac Studio M2 Max, displays 3440x1440 and 1920x1080 at scale 1, awake and unlocked, 30 fps; 40 s warm-up, then 24 samples x 5 s of the process's CPU time: mean 4.84% of one core (min 3.52, max 7.04). WindowServer ran 41-58% meanwhile, not attributable to Dayshade, so not claimed. Battery not measured. Steff's settings exported before, restored and diffed equal after; her copy untouched.
- Done: 2026-12-22 · evidence: (1) `#faq` website/index.html after Open source and README `## FAQ` answer the five questions with the same facts (lead read both); (2) CPU line above, site and README say "about 5%"; `./test.sh` 772 passed at merge e77da56; (3) network answer lists update check, manual check, location geocoding, place search, clicked links; (4) voice check, brand-voice and quality-control passed (worker), Studio pass by orchestrator 261222-jade-gecko; (5) lead's headless captures at 1440 and 390 px, light and dark, no horizontal overflow. Deployed 2026-12-22 ~20:40 with `tools/deploy-website.sh`, `--check` passed, live page has `#faq`.
- Released: v1.11.1

### B-064 Remove "No account needed" from the website  `P1`
- Added: 2026-12-22 · source: Steff, 22 Dec 2026 20:05 (via orchestrator 261222-bright-sparrow): "Onder 'Download for Mac' staat nu 'No account needed'. Dat moet eraf, want is erg verwarrend. [...] Verwijderen dus."
- Done when: (1) no "No account needed" anywhere in `website/` (HTML and the unused `.no-account` CSS removed); (2) the Download for Mac buttons and their surroundings still look right at 1440 and 390 px, live after `tools/deploy-website.sh`.
- Notes: reverses B-054 criterion 3 (Steff, 22 Dec 2026 20:05).
- Promoted: 2026-12-22 · by: 261222-long-eddy · confirmed: 2026-12-22 (Steff, 20:05, via orchestrator)
- Sprint: lead 261222-long-eddy · worker: 261222-cool-silver · attempt: 1 · model: claude-sonnet-5-6 · branch b-063
- Done: 2026-12-22 · evidence: (1) `grep -i "no account"` on website/ and on the live page: 0; `.no-account` and `.download` CSS removed; (2) lead viewed hero and Install at 1440 and 390 px, light and dark, locally and live. Merge 16fb16f, deployed with `tools/deploy-website.sh`.


### B-063 Put "Report a bug" and "Suggest an idea" buttons in the website's brand bar  `P1`
- Added: 2026-12-22 · source: Steff, 22 Dec 2026 20:01 (via orchestrator 261222-bright-sparrow): "ik dacht dat we een makkelijke weg gingen bouwen voor mensen om feedback te geven? Ik vind die niet meteen terug op de sites?"; 20:05: feedback stays on GitHub only, "Maak duidelijke links in de balk van het logo, buttons bovenaan rechts."
- Done when: (1) the brand bar on `website/index.html` keeps the CoachSteff.live logo on the left and shows two buttons on the right, "Report a bug" and "Suggest an idea", opening `https://github.com/CoachSteff/feedback/issues/new?template=bug-report-dayshade.yml` and `…?template=idea-dayshade.yml` (forms with App already set to Dayshade); (2) the Feedback links in the Open source paragraph and the footer go to the same two forms instead of the repo home page; (3) README.md's feedback mention links the same two forms (commit only); (4) buttons look right and stay on one line with the logo at 1440 and 390 px, light and dark, in a local preview and live after `tools/deploy-website.sh`; (5) `./test.sh` passes; Sign in and Start free stay in the footer (B-054).
- Notes: website only, no app release. The app's "Send Feedback…" still opens the shared `bug-report.yml` (App dropdown not prefilled): follow-up B-065.
- Promoted: 2026-12-22 · by: 261222-long-eddy · confirmed: 2026-12-22 (Steff, 20:05, via orchestrator)
- Sprint: lead 261222-long-eddy · worker: 261222-cool-silver · attempt: 1 · model: claude-sonnet-5-6 · branch b-063
- Done: 2026-12-22 · evidence: (1) brand bar website/index.html:39-42, style.css:441-448, both buttons open the Dayshade forms (live HTML has each template URL 3 times: bar, Open source, footer); (2) Open source paragraph and footer link the two forms; (3) README.md:26 links both; (4) lead viewed worker previews and live captures at 1440 and 390 px, light and dark: logo and buttons on one line, no horizontal overflow; (5) `./test.sh` 772 passed at merge 16fb16f; Sign in/Start free unchanged. Deployed 2026-12-22 ~20:15 with `tools/deploy-website.sh` (check passed). Signed-in open of the form not checked (browser unavailable); App is `value: Dayshade` in both live form files. Website only, no app release.

### B-048 Make a neutral "Your Logo" the only built-in logo  `P1`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose)
- Done when: (1) `Resources/yourlogo.svg` is the neutral logo from Steff's Drive (`…/CoachSteff - Logo/YourLogo.svg`), copied by `build.sh`; `Resources/coachsteff.svg` and `Resources/thoc.svg` are gone from the repo and from the built app bundle; (2) a fresh install (no settings.v1) shows the neutral logo as its one default logo, and the Logos pane offers it as the only built-in; (3) saved settings that reference `builtin:coachsteff` or `builtin:thoc` load as the neutral logo in the same rect, covered by a test; (4) `./test.sh` passes.
- Notes: default is `LogoItem.coachsteff` in `Sources/Settings.swift:44,110`; built-in list in `Sources/SettingsView.swift:662`; path doc in `Sources/Logo.swift:8`. The "Designed by CoachSteff" signature (About pane, website, README author line) stays.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-long-brook · worker: 261222-fresh-pond · attempt: 1 · model: claude-sonnet-5-6 · branch b-048
- Done: 2026-12-22 · evidence: (1) `Resources/yourlogo.svg` = Steff's YourLogo.svg with `fill="#fff"` on the root; coachsteff.svg and thoc.svg removed; `build/Dayshade.app/Contents/Resources` holds only AppIcon.icns and yourlogo.svg (lead, after merge ed44898); (2) `LogoItem.yourLogo` default, Logos pane offers only it (lead viewed the clean-settings Logos snapshot, light); (3) retired built-ins map to yourLogo in `WallSettings.decoded`, Tests/LogoTests.swift; (4) `./test.sh` 772 passed. Shipped in v1.11.0.

### B-049 Show the neutral logo in every example picture and on the website  `P1`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose)
- Done when: (1) the website wallpaper examples (`website/index.html` hero and frames, `img/coachsteff.svg` as `wall-logo`) use the neutral logo; (2) every example image (`website/img/*.webp`, `hero-*.jpg`, `og.jpg`, README pictures) is regenerated and shows the neutral logo, never the CoachSteff or THOC logo (checked by eye on each file); (3) alt texts no longer name the CoachSteff logo; (4) the brand bar (`coachsteff-ink.svg`) and the "Designed by CoachSteff" section stay unchanged; (5) `tools/deploy-website.sh --check` passes after deploy.
- Notes: depends on B-048 for the Settings pictures. Snapshot recipe for the Settings pictures in project memory (2026-12-22, clean settings via `-settings.v1`, now with the neutral logo instead of CoachSteff).
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-long-brook · worker: 261222-spry-island · attempt: 1 · model: claude-opus-5-6 · branch b-049
- Done: 2026-12-22 · evidence: (1) both wall logos in website/index.html use the new `website/img/yourlogo.svg` (white, viewBox cropped), `coachsteff.svg` kept for the dark brand bar; (2) 14 pictures regenerated (four frames, hero-midday/night, four README frames, four Settings pictures), lead viewed night.webp, settings-logos-dark.webp and the dark hero preview: neutral logo only; og.jpg unchanged, it carries no wallpaper logo; (3) alt texts say "placeholder logo" and "the Your Logo placeholder"; (4) no diff in the brand bar, coachsteff*.svg or Designed by CoachSteff; (5) `./test.sh` 772 passed, merge 882bd2b, deployed with `tools/deploy-website.sh` (check passed). Shipped in v1.11.0.

### B-050 Drop the logo copyright notes for The House of Coaching and CoachSteff logos  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose)
- Done when: (1) `command grep -rniI "house of coaching\|thoc.svg\|coachsteff.svg\|CoachSteff logo"` over README.md, TRADEMARKS.md, CONTRIBUTING.md, `website/` and `Sources/` finds no copyright or licence statement about either logo and no gradient credit to The House of Coaching (CHANGELOG history and the `thocViolet`/THOC Wall migration code excepted); (2) README's Logos feature line describes the neutral default logo; (3) `AboutInfo.logoExclusion` is removed or reworded so the About pane no longer names either logo; (4) TRADEMARKS.md still reserves the name CoachSteff and the "Designed by CoachSteff" signature; (5) `./test.sh` passes.
- Notes: after B-048. Also remove the README credit "The original gradients were sampled from The House of Coaching's wallpaper set" (Steff, 2026-12-22: irrelevant, goes).
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-long-brook · worker: 261222-fresh-pond · attempt: 1 · model: claude-sonnet-5-6 · branch b-048
- Done: 2026-12-22 · evidence: (1) the grep finds only B-049's picture lines (fixed by B-049) and the migration comment; README logo-licence paragraph and gradient credit removed; (2) README Logos line names the neutral "Your Logo" placeholder; (3) `AboutInfo.logoExclusion` and its About line removed; (4) TRADEMARKS keeps the name CoachSteff and the signature; the lead kept the brand bar's CoachSteff.live logo files reserved (440e690); (5) `./test.sh` 772 passed. Shipped in v1.11.0.

### B-051 Create the public feedback repo  `P1`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) the new public repo `CoachSteff/feedback`, shared by all apps, exists with Discussions on (Q&A, Ideas) and issue forms (each with an "App" dropdown, one label per app) for "Bug report" (app version, macOS version, Mac model, steps) and "Idea"; (2) its README says what it is for, that code contributions are not taken, and links the app sites; (3) a test report filed and closed by an agent shows the form works.
- Notes: launch plan: the channel must be open before 2027-01-02. B-052 links it everywhere.
- Notes: Steff (2026-12-22) chose one shared repo; app code repos keep issues closed. Agents may create it under her GitHub account.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-long-brook · worker: 261222-warm-ruby · attempt: 1 · model: claude-sonnet-5-6 · branch none (repo CoachSteff/feedback)
- Done: 2026-12-22 · evidence: (1) https://github.com/CoachSteff/feedback public, Discussions on (Q&A, Ideas), issue forms bug-report.yml and idea.yml with an App dropdown, labels bug/idea/dayshade/agentshade, blank issues off, a workflow adds the app label; (2) README: purpose, no code contributions, both app sites, nothing on who answers (lead read it); (3) test issue #1 filed, labelled bug + dayshade by the workflow, closed. The form chooser was not opened signed in (forms validated against the schema instead). Shipped in v1.11.0.

### B-052 Point README, website and app at the feedback channel  `P1`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) README and CONTRIBUTING.md keep "no code contributions" but replace "do not open issues" with a link to the feedback channel from B-051 for bug reports and ideas; (2) the website has a Feedback link in the Open source section and the footer; (3) the app has a "Send Feedback…" item in the menu and a Feedback link in Settings › About, both opening the channel's new-report URL with the Dayshade version and macOS version prefilled; (4) `./test.sh` passes and a live click opens the right URL.
- Notes: after B-051. Launch plan risk #1: nobody can report a bug today. Dayshade launch on Product Hunt 2027-01-29. No feature freeze (Steff, 2026-12-22): release as soon as possible, LinkedIn teasing starts 2026-12-23.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-long-brook · worker: 261222-deep-hazel · attempt: 1 · model: claude-sonnet-5-6 · branch b-052
- Done: 2026-12-22 · evidence: (1) README.md:26 and CONTRIBUTING.md link the feedback channel, no pull requests kept; (2) website Feedback link in Open source and the footer; (3) `Sources/Feedback.swift` builds the bug-report URL (unit test), menu "Send Feedback…" (App.swift) and Settings › About "Feedback · Report a bug"; live click by the worker opened `…/issues/new?template=bug-report.yml&labels=bug,dayshade&app-version=1.10.1&macos-version=27.0.1` with both fields filled; (4) `./test.sh` 767 passed at merge b5f8f46. Shipped in v1.11.0.

### B-053 Use one tagline everywhere and drop "formerly THOC Wall" from the README opening  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) README's first sentence uses the site's line "A calm, branded desktop for every screen you share", and the README subtitle, `<title>`, og:description, GitHub repo description and the Homebrew cask `desc` all say the same; (2) "formerly THOC Wall" no longer appears in README's opening paragraph (a history note lower down may stay); (3) `tools/deploy-website.sh --check` passes after deploy.
- Notes: launch plan: "Twee taglines voor Dayshade". Repo description and cask desc are outward-facing; change them with Steff's publish grant.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-long-brook · worker: 261222-bold-wolf · attempt: 1 · model: claude-sonnet-5-6 · branch b-053
- Done: 2026-12-22 · evidence: (1) README subtitle and first sentence, `<title>`, og:description and twitter:description carry the tagline; GitHub description set by the lead (`gh repo view` shows it); cask desc "Calm, branded desktop for every screen you share" (brew style rejects a leading article) in tap 1.11.0; (2) "formerly THOC Wall" gone from the README opening; (3) deployed, `tools/deploy-website.sh` check passed. Shipped in v1.11.0.

### B-054 Move "Sign in" and "Start free" from the website header to the footer  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) the brand bar on `website/index.html` keeps the CoachSteff.live logo but no longer shows "Sign in" or "Start free"; (2) both links sit in the footer; (3) ~~next to every "Download for Mac" the page says "No account needed"~~ (reversed by Steff, 22 Dec 2026 20:05: removed, see B-064); (4) checked in a local preview at desktop and phone width, and live after `tools/deploy-website.sh`.
- Notes: launch plan: sales language on a free app reads as a funnel.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-long-brook · worker: 261222-bold-wolf · attempt: 1 · model: claude-sonnet-5-6 · branch b-053
- Done: 2026-12-22 · evidence: (1) brand bar shows only the CoachSteff.live logo; (2) Sign in and Start free in the footer; (3) "No account needed" under both Download for Mac buttons; (4) lead viewed the 1440 and 390 px previews; live after `tools/deploy-website.sh` (check passed). Shipped in v1.11.0.

### B-060 Record the launch baseline: stars, downloads per release, site visitors  `P2`
- Added: 2026-12-22 · source: Steff (session 261222-keen-rose), from "Lanceerplan Agentshade en Dayshade" (2026-12-22)
- Done when: (1) `tools/launch-stats.sh` prints stars, forks and download counts per release asset (from `gh api`, read only) and site visitors per day from the web server logs; (2) its first output is saved with date in `docs/launch/baseline-YYYY-MM-DD.md` before 2027-01-02; (3) rerunning it after the launch gives a comparable table.
- Notes: the plan says Caddy logs; the site is on Hostinger (rsync), so find where its access logs are first.
- Promoted: 2026-12-22 · by: 261222-keen-rose · confirmed: 2026-12-22 (Steff, in session)
- Sprint: lead 261222-long-brook · worker: 261222-fresh-river · attempt: 1 · model: claude-sonnet-5-6 · branch b-060
- Done: 2026-12-22 · evidence: (1) `tools/launch-stats.sh` prints stars, forks, downloads per asset (gh api) and page views per day from the site log; (2) docs/launch/baseline-2026-12-22.md; (3) same Markdown columns on rerun (lead ran it). Steff, 22 Dec 2026 18:16 (via the orchestrator): "1b", a visitor log without IP addresses; added to the Dayshade site's Caddy file only (validated before reload, other sites unchanged), lead checked a fresh request is logged with no IP. Visitors are counted as page views from 22 Dec 2026, merge 2ddd106.

### B-047 Website: Windows coming soon, screenshot shadows, a clearer Install section, macOS-only open source  `P1`
- Added: 2026-12-22 · source: Steff (via coordinator 261221-ready-leaf, 11:20: greyed-out "Download for Windows" with "Windows version coming soon"; screenshots with a cast shadow as on coachsteff.live; Install split into Download, Homebrew and build it yourself with lines between; anticipate the Windows release; only the macOS version will be open source)
- Done when: (1) next to every "Download for Mac" button a disabled "Download for Windows" button (no link, aria-disabled) with "Windows version coming soon"; (2) every screenshot (four frames, Settings pictures) and the simulated screens cast the coachsteff.live shadow (`figure img { box-shadow: var(--shadow) }`: light `0 10px 30px #03031414, 0 2px 6px #0303140d`, dark `0 14px 34px #00000047, 0 2px 8px #0000002e`); (3) Install is grouped by platform: macOS with Download, Homebrew and Build it yourself separated by horizontal lines, then Windows, coming soon, with no invented requirements; (4) the site and README say the macOS version is open source and the Windows version will not be; (5) `./test.sh`, deployed with `tools/deploy-website.sh`, checked live in Chromium and WebKit, light and dark, desktop and phone width.
- Promoted: 2026-12-22 · by: session 261221-strong-cherry · confirmed: 2026-12-22 (Steff, via coordinator)
- Sprint: 261221-strong-cherry · worker: lead · attempt: 1 · model: claude-opus-5-5 · branch main
- Done: 2026-12-22 · evidence: (1) disabled `<button class="button soon" disabled aria-disabled="true">Download for Windows</button>` with "Windows version coming soon" (aria-describedby) in the hero and the Install section, no href; (2) `--shot-shadow` in `website/style.css` with coachsteff.live's `figure img` values (read from its live CSS `--shadow`), on the four frames, the Settings pictures (shadow was `none` before) and the simulated screens; (3) Install grouped by platform: macOS (requirements line, Download | rule | Homebrew with install and upgrade commands | rule | Build it yourself), then Windows, coming soon; (4) Open source section, footer and README Licence say only the macOS version is open source; (5) `./test.sh` 763 passed, commit f0de7cc, deployed with `tools/deploy-website.sh` (live check passed), live captures in Chromium and WebKit, light and dark, 1280 and 390 px, no horizontal overflow, computed shadow matches (sprint session data `b-047/`).

### B-046 Stop "Now Now" crowding in Colours › Try a time  `P3`
- Added: 2026-12-22 · source: Steff (via coordinator 261221-ready-leaf, 10:48: the readout "Now" sits right next to the disabled "Now" button)
- Done when: the readout next to the Try a time slider never repeats the Now button's word; Colours snapshot light and dark shows it; `./test.sh` passes.
- Promoted: 2026-12-22 · by: session 261221-strong-cherry · confirmed: 2026-12-22 (Steff, via coordinator)
- Done: 2026-12-22 · evidence: readout shows the clock time (HH:mm) when not scrubbing (`Sources/SettingsView.swift` scrubLabel); lead viewed Colours snapshots light and dark (sprint session data `b-046/`); `./test.sh` passed. Steff approved it with B-044 (2026-12-22 10:59).

### B-044 Right-align the controls in every Settings pane for a clean, consistent look  `P2`
- Added: 2026-12-21 · source: Steff (screenshot of General: "controls aligned on the right as much as possible, instead of inline")
- Done when: (1) in all five panes (Colours, Logos, Bars, General, About) every setting row is label on the left, control on the right, with all controls ending on the same trailing edge of their card (±1 pt, measured in `-snapshotSettings` output); segmented pickers (e.g. General › Frame rate), pop-up pickers, sliders and steppers no longer sit inline after their label; (2) explanatory text sits under its row, left-aligned, in the secondary style, with the same spacing in every card; controls that cannot sensibly go right (the colour grid, the scheme list, the logo/bar placement grids) are named in the commit with why; (3) before and after `-snapshotSettings` pictures of all five panes, light and dark (`-snapshotScale 2`), saved in the session data and shown to Steff, who approves the look; (4) no setting lost or changed in behaviour, `./test.sh` passes; README screenshots refreshed if they show a changed pane.
- Notes: rows are built ad hoc in `Sources/SettingsView.swift` (`SliderRow`, inline `Picker`s, `HStack`s); one shared row view (label + trailing control + optional footnote) is the likely fix. Check against B-025/B-030 snapshot items so the pictures stay comparable.
- Seam: lands after B-041, B-042, B-043 and B-045, which are merged (v1.10.0); taken by sprint 261221-strong-cherry 2026-12-22 (fair-cobalt told).
- Promoted: 2026-12-21 · by: session 261221-fair-cobalt · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261222-gentle-olive · attempt: 1 · model: claude-opus-5-5 · branch b-044
- Done: 2026-12-22 · evidence: (1) shared `SettingRow` (label left, control on the trailing edge, caption 4 pt under) in `Sources/SettingsView.swift`, `SliderRow` built on it (fixed 200 pt track, values in a column); pickers, name field, tint well, shortcut recorders, About links, Add/Import/Export buttons on the right; trailing edges measured per card in -snapshotSettings output (sprint session data `b-044/MEASUREMENT.md`, `after/trailing.txt`): all controls within 1 pt of their card's common edge (name-field bezel +2, a border); (2) named exceptions: scheme swatch grid and colour wells, placement zone grids, logo/bar lists, place line, search field and results, About text; (3) before/after pictures of all five panes, light and dark, at scale 2 (`b-044/before`, `b-044/after`), lead viewed General and Colours; Appearance row now labelled "Light or dark", shortcuts footer moved to the card caption; (4) no bindings changed, accessibility labels kept; README has no Settings screenshots; website images (website/img/settings-*.webp) still show the old layout, need a deploy; merged b-044, `./test.sh` 763 passed. Steff approved the look in the real app (1.10.1-review build, 2026-12-22 10:59, via coordinator); website Settings pictures (Colours, Logos, light and dark, Day cycle selected) regenerated from main and deployed.

### B-045 Give each theme its own night colours so it stays recognisable after dark  `P1`
- Added: 2026-12-22 · source: Steff (via coordinator 261221-ready-leaf, 10:20: "tune the night colours per theme so each theme stays recognisable after dark (Classic may keep its current night)")
- Done when: (1) at 7:00 and 22:00 in December (night, and dawn before sunrise) Dune, Ocean, Forest, Mountain, Sunflower and Greenfield each keep a hue family of their own, clearly distinct from each other and from Classic, in light and in dark; Classic's night may stay as it is; (2) Monochrome stays pure grey (R=G=B) at every hour, light and dark; (3) by day (12:00, 17:00) every theme looks as before or better; the logo stays readable at every hour; (4) a test asserts the night palettes of the themes differ pairwise by a minimum OKLab distance (mean colour), and Monochrome chroma stays about 0; (5) a new contact sheet, all 8 themes x light/dark x 7:00/12:00/17:00/22:00 (via `--render --theme`), shown to Steff, where the night columns are clearly distinct per theme; CHANGELOG; `./test.sh` passes.
- Notes: B-043 sheet (sprint session data `b-043/themes-contact-sheet.png`) shows Dune, Sunflower, Greenfield and Classic converging on blue-violet at night. Look at the themes' night/dawn schemes in `Sources/Themes.swift` and any shared night shading in `Sources/Palette.swift` (paletteForSun, deepened); `website/hero.js` ports Palette.swift, keep it in step if shared code changes.
- Promoted: 2026-12-22 · by: session 261221-strong-cherry · confirmed: 2026-12-22 (Steff, via coordinator)
- Sprint: 261221-strong-cherry · worker: 261222-new-sand · attempt: 1 · model: claude-opus-5-5 · branch b-045
- Done: 2026-12-22 · evidence: (1) cause was the themes' own Night rows (all indigo/blue, hue 231-300); six Night rows retuned in `Sources/Themes.swift` (Dune plum/wine-rose, Ocean deep sea blue, Forest pine-teal, Mountain slate-lavender, Sunflower dim gold/amber, Greenfield meadow green), Classic and Monochrome unchanged, Palette.swift and hero.js unchanged; (2)(4) tests in `Tests/ThemeTests.swift`: pairwise night OKLab distance >= 0.06 light, >= 0.05 dark, Monochrome chroma < 1e-4 (min distance light 0.024 -> 0.071, dark 0.016 -> 0.053); (3)(5) lead viewed the new contact sheet (sprint session data `b-045/themes-contact-sheet.png`): night columns distinct per theme, Monochrome grey, logo readable, day unchanged; CHANGELOG, ARCHITECTURE; merged b-045, `./test.sh` 763 passed.

### B-043 Add themed day cycles: Dune, Monochrome, Ocean, Forest, Mountain, Sunflower, Greenfield  `P2`
- Added: 2026-12-21 · source: Steff ("a more diverse color palette … desert (dune), black & white (monochrome), ocean, forest, mountain, sunflower, greenfield, etc.")
- Done when: (1) Settings › Colours lets the user pick a theme for the day cycle: today's colours (as "Classic") plus Dune, Monochrome, Ocean, Forest, Mountain, Sunflower and Greenfield; (2) each theme has its own seven time-of-day schemes (dawn to night), so it still shades with the sun; (3) each theme also works as a single scheme kept all day, in the menu's Colour Scheme list; (4) dark mode deepening gives each theme a sensible night look (Monochrome stays grey, no tint); (5) saved settings load as Classic and keep users' edited and own schemes; tests cover the theme list and the load; (6) a contact sheet of every theme at four hours of the day, light and dark, reviewed by the lead; README and website feature text updated; `./test.sh` passes.
- Notes: today the day cycle has one fixed set of seven schemes (`Palette.swift` presets) and "a scheme" means one palette kept all day, so themes need a new level above schemes. Exporting and importing a theme as JSON can follow later. Split per theme if a sprint finds the item too big.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-coral-ripple · attempt: 1 · model: claude-opus-5-5 · branch b-043
- Done: 2026-12-21 · evidence: (1) Theme picker in the Colour schemes card (`Sources/SettingsView.swift:273`), lead viewed Colours snapshots incl. Dune dark (sprint session data `b-043/`); (2) eight themes x seven schemes (`Sources/Themes.swift:56-160`), cycle via `WallSettings.cyclePalette`; (3) menu: Day Cycle and the current theme's seven plus own schemes on top, a Theme submenu with all themes (`Sources/App.swift:385-412`), Next Colour Scheme steps and wraps (tested); (4) hue-keeping dark mode for new themes (`Palette.swift:56-70`), Monochrome chroma < 1e-4 and R=G=B (tests); (5) old blobs load as Classic and keep edited and own schemes (`Settings.swift:245`), tests `Tests/ThemeTests.swift`; (6) lead reviewed `b-043/themes-contact-sheet.png` (8 themes x light/dark at 7, 12, 17, 22): each theme distinct by day, Monochrome pure grey, logo readable throughout; at night (7:00 and 22:00 in December) Dune, Sunflower, Greenfield and Classic converge on blue-violet; `--render --theme` added and run by the lead; README, ARCHITECTURE, website text (not deployed), CHANGELOG; merged b-043 (d72b883), `./test.sh` 706 passed.
- Follow-up: night looks per theme could keep more of their identity; question for Steff.

### B-041 Offer an animated background like the website hero, as an option  `P2`
- Added: 2026-12-21 · source: Steff ("option to subtly animate the background, just like we see in the web site preview")
- Done when: (1) Settings › Feel has a toggle "Cycle through the day" (name may change), off by default, that plays the wallpaper's colours through a whole day in a loop, as `website/hero.js` does (day in 90 s, mesh at Motion 3), with a speed choice (for example 90 s, 10 min, 1 h per day); off returns to the real time of day without a jump; (2) "Pause Animation" and the Motion slider still apply; older settings load with it off; tests cover the clock it drives (`WallState.clock(at:)`) and the load; (3) the system wallpaper still (Keep the system wallpaper in step) keeps showing the real time of day; (4) a short screen recording under the desktop lock shows the cycle; README Settings section updated; `./test.sh` passes; CPU use with the option on is measured and noted next to the off value.
- Notes: the app already drifts its mesh (Motion slider, default 1; the website runs it at 3) and has a 60 s preview day (`previewStart`); what the website adds is the time of day moving. Steff (2026-12-21) wants both: this sped-up day, and a livelier drift, which is B-042.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-alert-torrent · attempt: 1 · model: claude-opus-5-5 · branch b-041
- Done: 2026-12-21 · evidence: (1) Feel row "Cycle through the day", off by default, day 90 s / 10 min / 1 h (`Sources/DayCycle.swift`, `Sources/SettingsView.swift:242,250`), pace slows at dawn/dusk like hero.js, off fades back to real time over 1.5 s (`WallState.swift:73`); lead viewed the Feel snapshot with it on (`b-041/feel-on.png`); (2) Pause holds the loop, Preview a Whole Day and the scrubbed hour win, older settings load off; tests `Tests/DayCycleTests.swift`; (3) system wallpaper still renders with realTime (`App.swift:296`), test DayCycleTests.swift:90; (4) worker live under the desktop lock, wallpaper window of its own instance, 117 frames in 30 s at 90 s/day night to dawn to morning, largest step 1.38/255 (`b-041/cycle-90s-30s.mp4`, `sheet.jpg` viewed by the lead); first run found the option saved on did not start at launch, fixed in WallState.init with a test; CPU off 3.6-3.9% vs on 1.9-4.0%, no measurable cost; (5) README, CHANGELOG; merged b-041 (6a19ef2), `./test.sh` 599 passed.

### B-042 Let the Motion slider go up to 500%  `P2`
- Added: 2026-12-21 · source: Steff ("It now ends at 300%, maybe we can up it to 500%")
- Done when: (1) Settings › Feel › Motion runs from Still to 500% (`range: 0...5` in `SettingsView.swift`), and the low end keeps its fine control (a curved scale if a straight one makes 0-100% too cramped); (2) saved values up to 3 load unchanged; values above 5 are clamped; a test covers both; (3) at 500% the drift stays smooth at every frame-rate setting, shown in a short screen recording under the desktop lock; CPU at 100% and 500% measured and noted; (4) README Feel line updated; `./test.sh` passes.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-azure-sand · attempt: 1 · model: claude-sonnet-5-5 · branch b-042
- Done: 2026-12-21 · evidence: (1) range 0...5 (`Sources/SettingsView.swift:230`, `WallSettings.maxMotion`), curved knob position (curve 2, 100% about 45% along), stored value and bubble real; lead snapshot with motion 5 shows "500%" and the knob at the end (sprint session data `b-042/lead-colors-500.png`); (2) load clamps above 5 to 5 and below 0 to 0, 0...3 unchanged (`Settings.swift` decoded), tests `Tests/MotionTests.swift`; (3) worker live under the desktop lock at 500%: wallpaper-window recordings for Smooth, Gentle and Battery saver (`b-042/motion500-*.mp4`), all frames differ, even frame-to-frame change; CPU Smooth 5.1% at 100% vs 6.6% at 500% (Gentle/Saver CPU not measured); (4) README Feel line, CHANGELOG; merged b-042 (328a6ac), `./test.sh` 563 passed.

### B-040 Make the website hero only the running app: slow, subtle gradient drift  `P1`
- Added: 2026-12-21 · source: Steff, rejecting the live B-039 hero (20:55, via coordinator): "It's too much… I just wanted to see the animated screen, as if DayShade were running, slowly and subtly shifting gradients. Now we get an animation explaining stuff. That was not my intention. You might use that a bit further down, but for the top image, just show a simulation of the app running."
- Done when: (1) the hero shows only the simulated desktop: canvas wallpaper from the Palette.swift schemes, the logo and the static menu bar; no menu dropping, no desktop icons, no Settings window, no scene changes, cuts or captions; (2) the wallpaper drifts slowly and continuously through the day cycle, a full day in at least 60 s, with no visible step between frames (largest frame-to-frame brightness change measured on a recording well below what reads as a cut); the menu bar clock follows the simulated time or stays static, never jumps visibly; (3) reduced motion static, pause control, light and dark, pause off screen and when the tab is hidden, CLS 0, no external request, all kept; (4) the B-039 walkthrough (menu, icons fading, Settings) moves into a lower section only where it fits naturally (first candidate: "The moment everyone knows", which is about desktop clutter in meetings), plays only when scrolled into view, with the same reduced-motion and pause rules; if it does not fit, it is removed and the review says so; (5) `./test.sh` passes; deployed with `tools/deploy-website.sh` under Steff's 20:24 grant and checked live in Chromium and WebKit, light and dark, with hero frames spaced over time.
- Sprint: 261221-strong-cherry · worker: 261221-amber-cypress · attempt: 1 · model: claude-opus-5-5 · branch b-040
- Done: 2026-12-21 · evidence: (1) hero holds only wallpaper canvas, logo, static menu bar and pause button (live hero text is only the menu bar: "Finder File Edit View Go Window Help Mon 12:30"); (2) 90 s day, continuous, no loop point; worker measured on 90 s recordings: largest frame-to-frame mean brightness change 0.41/255 light, 0.29 dark; clock static; (3) lead live in Chromium and WebKit, light and dark: 4 of 4 frames over 1-31 s differ with motion, 1 of 4 with reduced motion, only host dayshade.coachsteff.live, no page errors; live sheet `b-040-live/live-hero-sheet.png` viewed by the lead; CLS 0 by the worker; (4) the Hide Desktop Icons demo sits in "The moment everyone knows" under the One click tip (lead live capture `b-040-live/live-why-section.png`), plays only in view; the Settings scene was dropped because "Make it yours" already shows real Settings captures; (5) merged b-040 (477b75d), `./test.sh` 551 passed, `tools/deploy-website.sh` live check passed. Deployed under Steff's 20:24 grant.

### B-039 Animate the website hero preview to show the main features  `P2`
- Added: 2026-12-21 · source: Steff ("The website main preview should have a (subtle) animation showcasing the main app features", 20:15, via coordinator 261221-ready-leaf)
- Done when: (1) the hero `<figure class="screen">` on `website/index.html` plays a quiet loop of three to five scenes that simulate Dayshade's behaviour in HTML/CSS/SVG and small inline JS, no screenshots or app renders as frames: a mock desktop whose wallpaper really shades through the day (gradient built from the scheme colours in `Sources/Palette.swift`), the status menu drawn in markup with the real item names (Hide Desktop Icons), generic SVG desktop icons that really fade away, and Settings drawn as markup; a scene that cannot be simulated convincingly is dropped and named, never replaced by a screenshot; no video, no external request; (2) `prefers-reduced-motion: reduce` shows one static frame of the simulation (midday in light, night in dark), and the loop pauses while the hero is off screen or the tab hidden; (3) light and dark each have their own look, following `prefers-color-scheme`; (4) added weight at most 400 KB in total, the figure keeps its 2400 × 1558 aspect box (CLS 0), nothing flashes more than three times a second; (5) checked in Chrome, Firefox and Safari (or WebKit) at desktop and about 390 px wide, light and dark, with frame captures and a short screen recording saved in the sprint session data; (6) `./test.sh` passes. Deploy waits on Steff's yes after she has seen the captures.
- Notes: Steff, 20:19: "It shouldn't be built from screenshots, but simulate the behaviour (if possible)". Today's hero is a static `hero-midday.jpg`/`hero-night.jpg` under an HTML menu bar mock-up (`website/index.html:70-92`). Subtle means slow cross-fades (about 1 s), each scene a few seconds, total loop about 20 s.
- Sprint: 261221-strong-cherry · worker: 261221-amber-cypress · attempt: 1 · model: claude-opus-5-5 · branch b-039
- Done: 2026-12-21 · evidence: (1) `website/hero.js` simulates the wallpaper from the Palette.swift schemes on a canvas, menu, icons and Settings in markup, 22 s loop, four scenes, none dropped; (2)-(3) lead, live on https://dayshade.coachsteff.live/ after `tools/deploy-website.sh` passed: Chromium and WebKit, light and dark, 4 of 4 frames differ over 1.5-17.5 s with motion, 1 of 4 with reduced motion (static), only host dayshade.coachsteff.live requested, no page errors; live frames in sprint session data `b-039-live/` (`live-sheet.png` viewed by the lead); (4) 0 KB images added, hero.js 15 KB, aspect box 2400/1558, CLS 0 and flash check by the worker; (5) worker: Chromium, Firefox, WebKit at 1280 and 390 px light/dark (frames, sheets, 22 s recordings in `b-039/`); Safari.app itself not automated, WebKit stands in; (6) aria description and pause button; merged b-039 (6579eda), `./test.sh` 551 passed. Deployed under Steff's grant (20:24, website only).
- Changelog: Unreleased › Changed (website only, ships with the next app release notes).

### B-034 Offer Dayshade through Homebrew  `P2`
- Added: 2026-12-21 · source: Steff
- Done when: (1) a tap repository `homebrew-tap` holds `Casks/dayshade.rb` pointing at `https://github.com/CoachSteff/dayshade/releases/download/v<v>/Dayshade-<v>.dmg` with its sha256, plus `depends_on macos:` matching the README's minimum, a `livecheck` on GitHub releases and a `zap` for the defaults domain; in this run it is prepared locally at /Users/steffvanhaverbeke/Developer/homebrew-tap as a git repo with no remote push; (2) on a Mac without Dayshade (a Tart macOS 15 clone, Gatekeeper on), `brew tap coachsteff/tap <tap repo>` then `brew install --cask coachsteff/tap/dayshade` installs a notarized app (`spctl -a -vv` accepted, Notarized Developer ID) that launches, and `brew upgrade --cask dayshade` moves it from v1.7.0 (published DMG) to the v1.9.0 build (a local file:// cask variant for the test only); (3) `brew audit --cask --strict` on the cask passes, except checks that need the v1.9.0 URL to be live, listed by name; (4) `./build.sh release` writes the new version and sha256 into the tap's cask and commits it in the tap repo, and fails the release when the tap is missing or the update fails; it never pushes; (5) README has an Install with Homebrew section; `./test.sh` passes. Publishing the tap (create the public GitHub repo, push) waits on Steff.
- Notes: own tap first; the official homebrew/cask has notability rules (stars, forks) a young self-submitted app may not meet. Own tap `CoachSteff/homebrew-tap` approved by Steff (2026-12-21); creating the public repo is covered by that. Consider whether the in-app update notice should say `brew upgrade --cask dayshade` for brew installs.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-copper-ocean · attempt: 1 · model: claude-sonnet-5-5 · branch b-034
- Evidence (2026-12-21): (1) tap at /Users/steffvanhaverbeke/Developer/homebrew-tap, commit 0ea1573, no remote; `Casks/dayshade.rb` v1.7.0 with arm64, :sequoia, livecheck :github_latest, zap; lead ran `brew style` on it: no offenses; (2) worker, fresh Tart macOS 15.7.7 clone with Gatekeeper on: install of published 1.7.0 accepted as Notarized Developer ID and launched; `brew upgrade --cask` to a notarized 1.8.0 file:// test build; zap worked; clone deleted (worker evidence); (3) worker: `brew audit --cask --strict --online` passed; (4) `tools/update-tap.sh`, called from `build.sh` (early check and after the DMG); `./test.sh` covers update and missing tap; (5) README Install with Homebrew; lead merged b-034 (60f18fd), `./test.sh` 460 passed, tap check passed.
- Was blocked: waits on Steff to publish: create the public repo CoachSteff/homebrew-tap, push the tap (after v1.9.0 is on GitHub, so the cask moves to 1.9.0 by `./build.sh release`). Follow-up idea: the update notice could say `brew upgrade --cask dayshade` when a Caskroom entry exists.
- Released: v1.9.0
- Done: 2026-12-21 · evidence: Steff's grant (19:07, via coordinator): tap pushed after the v1.9.0 release; public https://github.com/CoachSteff/homebrew-tap main 094a9be, `Casks/dayshade.rb` version 1.9.0, sha256 e1bdef7d…0b0a equal to `build/Dayshade-1.9.0.dmg` and to the published file; on the host `brew fetch --cask coachsteff/tap/dayshade` downloaded 1.9.0 from the release and `brew audit --cask --strict --online` exited 0; install and upgrade on a fresh macOS 15 VM by the worker (see Evidence line). Agentshade cask untouched.

### B-035 Update the website for opt-in update checks and Homebrew  `P2`
- Added: 2026-12-21 · source: Steff
- Done when: (1) the download section shows `brew install --cask coachsteff/tap/dayshade` beside the DMG download, with a copy button that copies exactly that line (checked by a click in a local preview); (2) any website text about update checks says they are off by default and opt-in (`grep -ri update website/` reviewed); (3) local preview of `website/` checked in light and dark at desktop and phone width, screenshots reviewed; (4) after the tap is public: `tools/deploy-website.sh` succeeds and `--check` confirms live equals `website/`. In this run (1) to (3) only; (4) waits on Steff publishing the tap and the release.
- Notes: after B-033 and B-034; the brew line must not go live before the tap works.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-plain-pond · attempt: 1 · model: claude-sonnet-5-5 · branch b-035
- Evidence (lead, 2026-12-21): (1) website/index.html:195-196 shows the brew line with a Copy button; worker read 43 bytes, exactly the command, from the clipboard after a click; (2) the only update text, index.html:197, says off by default and opt-in under Settings › General (the toggle is in GeneralPane, SettingsView.swift:800); (3) lead viewed desktop/phone light/dark captures in sprint session data `b-035/`; merged at the B-035 merge commit, `./test.sh` 455 passed.
- Was blocked: (4) waits on Steff publishing the tap (B-034) and the v1.9.0 release; then run `tools/deploy-website.sh`. Do not deploy before the tap is public.
- Released: v1.9.0
- Done: 2026-12-21 · evidence: `tools/deploy-website.sh` passed its live check ("Website live and in step: https://dayshade.coachsteff.live/ shows v1.9.0 and the download link"); live page contains the brew line and "Update checks are off by default" (curl); light/dark checked on the local preview, live equals `website/` per the script.

### B-030 Show the selected sidebar row's name in Settings snapshots again  `P3`
- Added: 2026-12-21 · source: sprint 261221-broad-puma, B-028 review
- Done when: `-snapshotSettings x.png -settingsPane logos -snapshotSidebar YES` in light and in dark shows the selected row with its name and highlight like the real window (compared with a `screencapture -l`), not a black block; `./test.sh` passes.
- Notes: B-012 fixed this; on main 11cbebe (macOS 27.0.1) the selected row is a solid black block again in both appearances, label gone (lead capture in session data `b-028/lead-main-sidebar-dark.png`). Unselected rows are fine.
- Checked: 2026-12-21
- Sprint: 261221-strong-cherry · worker: 261221-misty-stream · attempt: 1 · model: claude-opus-5-5 · branch b-030
- Done: 2026-12-21 · evidence: cause: on macOS 27 the selected row's highlight is a black fill with a vibrant compositing matrix that `cacheDisplay` skips; fix `Sources/VibrantSnapshot.swift` (bakes the highlight matrix, applies label matrices to the backdrop), sidebar only (`Sources/App.swift:49-55`); lead viewed sprint session data `b-030/compare-after-real.png`: logos, colours, about in light and dark show the selected name on a grey highlight like the worker's real-window `screencapture -l` (dark pixels within 4 levels; light snapshot sidebar on white 255 vs real 242); page snapshots byte-equal to main (worker `cmp`); tests `Tests/VibrantSnapshotTests.swift`; merged b-030 (da85679), `./test.sh` 551 passed.
- Released: v1.9.0

### B-037 Add recordable shortcuts for more actions  `P3`
- Added: 2026-12-21 · source: Steff
- Done when: (1) after B-036, Settings › General lists recorders for Pause, Next colour scheme and Open Settings next to Hide desktop icons, each off (empty) by default; (2) each recorded combination works system-wide and shows in its menu item; (3) the same combination cannot be given to two actions (visible message); (4) tests cover storage and the duplicate check; README updated; `./test.sh` passes; General snapshots in light and dark reviewed.
- Notes: builds on B-036's recorder and `HotKey`; one Carbon hot key id per action.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-jade-flint · attempt: 1 · model: claude-opus-5-5 · branch b-037
- Done: 2026-12-21 · evidence: (1) "Keyboard shortcuts" card with four recorders (`Sources/SettingsView.swift:844`), new ones unset by default and for older blobs (tests `Tests/ShortcutTests.swift:66`); lead viewed empty/all/duplicate snapshots light and dark in sprint session data `b-037/`; (2) lead, live on main build under the desktop lock with ⌃⌥⌘J/L/U seeded: menu showed J and U with ctrl-opt-cmd on Pause Animation and Settings…, L on the new Next Colour Scheme item; system-wide ⌃⌥⌘J ticked and unticked Pause Animation, ⌃⌥⌘L moved the scheme from Night to Day Cycle (wrap), ⌃⌥⌘U opened the Settings window; settings restored equal; one Carbon id per action (`Sources/Shortcut.swift:164`); (3) duplicate refused with a message naming the holder (`Sources/WallState.swift:73`, test `ShortcutTests.swift:125`, visible in `general-dup-*.png`); (4) README, ARCHITECTURE, CHANGELOG; merged b-037 (828162b), `./test.sh` 541 passed.
- Released: v1.9.0

### B-031 Show the pane name as the Settings window title from the first moment  `P3`
- Added: 2026-12-21 · source: sprint 261221-broad-puma, B-027 review
- Done when: launched with `-openSettings YES -settingsPane colors`, the real window's title reads "Colours" before any pane switch (a `screencapture -l` under the desktop lock), as it already does after a switch; `./test.sh` passes.
- Notes: the B-027 capture `1-colors-scrolled-before.png` (session data of 261221-broad-puma) shows the title "Dayshade" on the first pane until the user switches.
- Checked: 2026-12-21
- Sprint: 261221-strong-cherry · worker: 261221-eager-deer · attempt: 1 · model: claude-opus-5-5 · branch b-031
- Done: 2026-12-21 · evidence: worker live under the desktop lock: opened with `-openSettings YES -settingsPane colors`, kCGWindowName "Colours" before any switch, "About" after About Dayshade (same window id); lead viewed both captures (session 261221-eager-deer data `b031-open-colours.png`, `b031-after-about.png`), title bar reads Colours and About; `SettingsNavigator.windowTitle` (`Sources/SettingsNavigator.swift:18`), `Sources/App.swift:256`; README live-check scripts now pick windows by pid and subrole, checked live; merged b-031 (3faf3bd), `./test.sh` 512 passed.
- Released: v1.9.0

### B-032 Let Reset All Settings start from the time-zone place too  `P3`
- Added: 2026-12-21 · source: sprint 261221-broad-puma, B-029 worker question
- Done when: after Settings › General › Reset All Settings, the place is `ZonePlace.forZone(TimeZone.current.identifier)` as on a fresh install, not always Brussels; a test covers it; `./test.sh` passes.
- Notes: B-029 limited the time-zone place to fresh installs; Reset still uses `WallSettings()` (Brussels).
- Checked: 2026-12-21
- Sprint: 261221-strong-cherry · worker: 261221-high-leaf · attempt: 1 · model: claude-sonnet-5-5 · branch b-032
- Done: 2026-12-21 · evidence: Reset uses `WallSettings.fresh(zone: TimeZone.current.identifier)` (`Sources/SettingsView.swift:878`), the fresh-install path; tests in `Tests/ZonePlaceTests.swift` (current zone, New York, UTC gives Brussels); CHANGELOG Fixed line; merged b-032 (51398b6), `./test.sh` 505 passed. Not clicked live (one-line view change).
- Released: v1.9.0

### B-038 Open Settings › About from "About Dayshade" instead of the standard About panel  `P3`
- Added: 2026-12-21 · source: Steff
- Done when: (1) the menu's "About Dayshade" opens the Settings window on the About pane and brings it to front, also when Settings was already open on another pane, and selects About in the sidebar; (2) `NSApp.orderFrontStandardAboutPanel` is no longer called (`grep -r orderFrontStandardAboutPanel Sources` empty); version, credits and copyright the standard panel showed are in the About pane; (3) a `screencapture -l` under the desktop lock shows the About pane after clicking the menu item, once from closed and once from Settings open on Colours; README menu list updated; `./test.sh` passes.
- Notes: allowed by Apple's guidelines: the HIG's About-window advice is for the app menu, which a menu bar (accessory) app does not have, and Dayshade is not in the App Store. Today `showAbout()` in `Sources/App.swift` opens the standard panel.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-proud-thistle · attempt: 1 · model: claude-opus-5-5 · branch b-038
- Done: 2026-12-21 · evidence: (1) lead, live on main build 130 under the desktop lock: "About Dayshade" clicked through System Events with Settings closed opened the window on About with About selected (`b038-from-closed.png`); launched with `-settingsPane colors` the same window (id unchanged) switched from Colours to About (`b038-before-colours.png`, `b038-from-colours.png`), all in sprint session data `lead-live/`; the window is ordered front but not key when the click comes from osascript; (2) `grep -r orderFrontStandardAboutPanel Sources` empty; About pane shows version, designer, © 2026 Steff Vanhaverbeke, licences; `SettingsNavigator` (Sources/SettingsNavigator.swift), tests `Tests/PaneTests.swift`; (3) README menu list; merged b-038 (1f1888a), `./test.sh` 460 passed.
- Released: v1.9.0

### B-036 Let the user choose their own keyboard shortcuts  `P2`
- Added: 2026-12-21 · source: Steff
- Done when: (1) Settings › General has a shortcut recorder for *Hide desktop icons* (today fixed at ⌃⌥⌘P), default ⌃⌥⌘P, with a clear button that leaves it unset; Esc while recording cancels and keeps the old value; (2) a recorded combination works system-wide through the existing Carbon `HotKey` (re-registered on change, no Accessibility permission) and the menu item shows it as its key equivalent; (3) a combination without ⌘, ⌃ or ⌥, or one `RegisterEventHotKey` refuses (e.g. held by another app), is rejected with a visible message and the old value stays registered; (4) the choice survives a restart, settings saved before this version load as ⌃⌥⌘P, a cleared shortcut stays cleared; tests cover encoding, display string and the load; (5) README updated; `./test.sh` passes; `-snapshotSettings -settingsPane general` in light and dark reviewed, plus a live check under the desktop lock that the recorded combination toggles the desktop icons.
- Notes: scope is the one shortcut that exists. More actions follow in B-037. Lead decision 2026-12-21 (sprint 261221-strong-cherry): the old ⌃⌥⌘P switch was opt-in and off by default, not fixed, so criteria (1) and (4) read: fresh installs unset (opt-in, as before); old settings with the switch on load as ⌃⌥⌘P, with it off or missing load unset. Nobody gets a global hot key they did not choose.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-silver-wren · attempt: 1 · model: claude-opus-5-5 · branch b-036
- Done: 2026-12-21 · evidence: (1) recorder in General (`Sources/SettingsView.swift` ShortcutRecorder), lead viewed light/dark snapshots unset (hint) and set (⌃⌥⌘P with ✕) in sprint session data `b-036/`; (2) lead, live on main build under the desktop lock: settings seeded with ⌃⌥⌘K, the menu item showed K with ctrl-opt-cmd (AXMenuItemCmdModifiers 6); a system-wide ⌃⌥⌘K from System Events ticked Hide Desktop Icons and a second press unticked it; settings restored byte-equal by parsed export; (3) rejection of no-modifier and refused combinations unit-tested (`Tests/ShortcutTests.swift`), not tried live; (4) load rule per the lead decision: old switch on gives ⌃⌥⌘P, off or missing gives unset, fresh installs unset (`Sources/Settings.swift:111,161`), tests in ShortcutTests; (5) README, ARCHITECTURE, CHANGELOG; merged b-036 (0349543), `./test.sh` 502 passed.
- Released: v1.9.0

### B-033 Make the automatic update check opt-in, off by default  `P2`
- Added: 2026-12-21 · source: Steff
- Done when: (1) `WallSettings.checkForUpdates` defaults to false for fresh installs and for every settings blob saved before this version, including ones holding `true`; the switch-off runs once (a stored marker, e.g. a settings version field), so a user who turns it on afterwards keeps it on across restarts; tests cover all three cases; (2) with it off, `checkIfDue(automatic: false)` sends no request (a test through UpdateCheck's network seam counts zero requests) and a normal launch without `-simulatedLatestVersion` opens no connection to api.github.com (checked with `nettop -p <pid>` or `lsof -i -p <pid>` for 30 s after launch); "Check for Updates…" still sends exactly one request and shows its answer; (3) the Settings toggle text says it is off until turned on; README's Settings and "Update check" sections say off by default; CHANGELOG Unreleased notes the change and that existing users are switched off once; (4) `./test.sh` passes.
- Notes: Dayshade never installs anything; "automatic updates" here is the daily check from B-020. Existing users are switched off too (Steff, 2026-12-21): saved settings from before this change load with the check off, once; a test covers it.
- Promoted: 2026-12-21 · by: session 261221-deep-clay · confirmed: 2026-12-21 (Steff, in session)
- Sprint: 261221-strong-cherry · worker: 261221-windy-willow · attempt: 1 · model: claude-sonnet-5-5 · branch b-033
- Done: 2026-12-21 · evidence: (1) default false and a `schemaVersion` marker (`Sources/Settings.swift:115-118`); blobs without it load with the check off once (`Settings.swift:150-152`); tests `Tests/UpdateCheckTests.swift:143-162` cover fresh, old blob holding true, and on-after-switch kept over two restarts; (2) zero-request and one-request tests through the network seam green; worker's live launch under the desktop lock with an old blob holding true showed 0 sockets by `lsof -i` over 30 s (worker evidence, not re-run by the lead); (3) toggle text `SettingsView.swift:801`, README Updates and Update check, CHANGELOG Changed line; (4) lead merged b-033 (76e70b7), `./test.sh` 462 passed. Follow-up: Reset All Settings also gives off (consistent).
- Released: v1.9.0

### B-029 Pick the user's place from the time zone on first launch instead of Brussels  `P3`
- Added: 2026-12-21 · source: B-022 test on macOS 15; Steff chose the time zone (2026-12-21)
- Done when:
  1. A fresh install (no `settings.v1`) starts with a manual place derived from `TimeZone.current` (the zone's main city, its country, and its coordinates), not Brussels, and the sun and colours use those coordinates.
  2. Unchanged: existing saved settings, including ones written before this change, keep their place exactly; a test decodes a saved settings blob and checks the place is not replaced.
  3. The mapping is a pure function of a zone identifier outside the views; `Tests/` covers at least Europe/Brussels, Europe/London, America/New_York, Asia/Tokyo, Australia/Sydney, and an unknown zone (and `UTC`/`GMT`) falling back to Brussels.
  4. No network and no location prompt; the user can still switch to "Use my location" or search.
  5. Checked under the desktop lock: with the defaults domain backed up and emptied, `TZ=America/New_York` launch shows "New York" in Settings › Colours › Time of day (a `-snapshotSettings` of Colours and a `screencapture -l` of the real window); defaults restored afterwards; the lead reviews the pictures on Opus. README mentions the default.
  6. `./build.sh` 0 warnings, `./test.sh` passes.
- Notes: `Sources/Settings.swift:103-105` defaults to Brussels; macOS ships no zone-to-coordinate table, so a small built-in table of zone main cities is expected.
- Sharpened: 2026-12-21 by sprint 261221-broad-puma
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: (1) `WallSettings.load()` uses `fresh(zone:)` only when `settings.v1` is absent (`Sources/Settings.swift:118-136`); lead saw the real window launched under `TZ=America/New_York` with an empty domain show "New York, United States 40.71°, -74.01°", sunrise 7:18 and sunset 16:32 (New York's for today); (2) tests keep a saved Ghent place and keep Brussels for an old blob without a place; Steff's own domain read back after the run as her own place, auto; (3) `Sources/ZonePlace.swift`, 243 zones, lead checked every coordinate falls in its region; tests cover the named zones, UTC, GMT, Etc and unknown; (4) no network or location API in the change, location and search tests unchanged; (5) snapshot and real-window pictures in sprint session data `b-029/`, README Time of day line; (6) after merge `./build.sh` 0 warnings, `./test.sh` 455/455 · commit 66606f2, merge 3fe407f
- Released: v1.8.0

### B-027 Open each Settings pane at its top  `P2`
- Added: 2026-12-21 · source: B-022 test on macOS 15
- Done when:
  1. After scrolling a pane's cards to the bottom, selecting another pane shows that pane from its first card; checked for Colours->Logos, Logos->General and General->Colours with a `screencapture -l` of the real Settings window before and after each switch (six captures), taken under the desktop lock; the lead reviews them on Opus.
  2. Unchanged: the pinned preview card above the cards keeps its place and does not reload or flash on a switch, and scrolling within one pane still works.
  3. `./build.sh` 0 warnings, `./test.sh` passes.
- Notes: `Sources/SettingsView.swift:64` shares one ScrollView across panes; `.id(pane)` on the ScrollView or a `ScrollViewReader` reset.
- Sharpened: 2026-12-21 by sprint 261221-broad-puma
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: (1) lead reviewed six real-window captures (worker run under the desktop lock): Colours, Logos and General scrolled down, then Logos, General and Colours each shown from the first card (Logos, Startup and menu bar, Appearance); (2) preview card in the same place in all six, sits outside the `.id(pane)` scope (`Sources/SettingsView.swift:83-85`), in-pane scroll read back 1; (3) after merge `./build.sh` 0 warnings, `./test.sh` 206/206 · commit d4a1a18, merge 371ac7f
- Released: v1.8.0

### B-028 Spell the Colours pane the British way  `P3`
- Added: 2026-12-21 · source: B-022 test on macOS 15
- Done when:
  1. The sidebar item and the window title read "Colours"; `Pane.rawValue` stays `colors`, so nothing saved or scripted changes.
  2. `-settingsPane colors` still opens that pane and `-settingsPane colours` does too; covered by a test in `Tests/`.
  3. `grep -rnw -e Colors -e Color Sources README.md website docs` finds no user-facing English text left (code identifiers and the scheme file's `"colors"` key stay); README line about "the Colors pane" reads "Colours".
  4. `-snapshotSettings` of the Colours pane and `-snapshotSidebar YES`, light and dark, show "Colours"; the lead reviews them on Opus.
  5. `./build.sh` 0 warnings, `./test.sh` passes.
- Notes: `Pane.title` is `rawValue.capitalized` (`Sources/SettingsView.swift:9`); pane read from defaults key `settingsPane` at line 37.
- Sharpened: 2026-12-21 by sprint 261221-broad-puma
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: (1) `Pane.title` gives "Colours" (`Sources/SettingsView.swift:9`), rawValue `colors`, test; (2) `Pane.parse` accepts `colours` (`:11-14`), `Tests/PaneTests.swift` 7 checks; lead snapshot with `-settingsPane colours` selects Colours; (3) grep leaves only `Color` type identifiers, README:179 "Colours pane"; (4) lead saw "Colours" in sidebar snapshots light and dark (selected-row black block is on main too, filed as B-030); (5) after merge `./build.sh` 0 warnings, `./test.sh` 206/206 · commit 4d26350, merge 11cbebe
- Released: v1.8.0

### B-022 Test the downloaded app on macOS 15 and on a Mac that never had Dayshade  `P2`
- Added: 2026-12-21 · source: readiness review, session 261221-lean-bamboo
- Done when: on a Mac (or VM) with macOS 15 and no Dayshade settings, the B-018 download opens after the normal first-open dialog, the wallpaper draws, the menu bar icon shows, location and manual place work, Settings opens on every pane; findings filed as items.
- Notes: only tested on the Mac Studio, macOS 27.0.1, so far.
- Promoted: 2026-12-21 · by: 261221-lean-bamboo
- Done when (sharpened 2026-12-21): in a Tart VM of macOS 15 (ghcr.io/cirruslabs/macos-sequoia-vanilla, TART_HOME on Small Beast SSD) with no Dayshade settings: (1) `Dayshade.dmg` from `releases/latest/download` with quarantine set passes `spctl` and `stapler validate`, (2) opening the app from /Applications shows only the standard first-open confirmation (screenshot), (3) wallpaper draws and the menu bar icon shows (screenshot), (4) a manual place is chosen and shown, (5) Settings opens on every pane (one screenshot each), (6) location prompt behaviour noted (VM has no real location); findings filed as items; the lead reviews the screenshots on Opus; VM deleted after.
- Started: 2026-12-21
- Sprint: 261221-sharp-gem · worker: 261221-sunny-robin · attempt: 1 · model: claude-opus-5-5
- Done: 2026-12-21 · evidence: Tart VM macOS 15.7.7, clean: (1) quarantined DMG from `releases/latest/download` passes spctl "Notarized Developer ID" and stapler validate, app 1.7.0 (90); (2) lead saw on Opus the standard first-open dialog only ("Apple checked it…"; Gatekeeper re-enabled in the image first); (3) wallpaper with logo and sun icon in the menu bar; (4) manual place Ghent chosen and shown; automatic location reports Location Services off, as the VM has them off; (5) all five panes open, About 1.7.0; (6) findings filed as B-027, B-028, B-029; (7) clone deleted, base image kept on Small Beast SSD. Report and screenshots in session 261221-sharp-gem data/b-022 · commit none (test only)
- Changelog: none, internal

### B-012 Make the sidebar snapshot readable in dark mode  `P3`
- Added: 2026-12-21 · source: sprint 261221-long-heron, review of B-010
- Done when: `-snapshotSettings out.png -settingsPane about -forceAppearance dark -snapshotSidebar YES` saves a sidebar with every pane name readable and the selected row showing its name, like the real window; light output is unchanged; the lead reviews both images.
- Notes: `Sources/App.swift` snapshot branch caches the sidebar's document view off screen; in dark the labels render black and the selected row blank, likely because vibrancy is not drawn by `cacheDisplay`. Capturing the real window with `screencapture -l` is the alternative.
- Done when (sharpened 2026-12-21, sprint 261221-sharp-gem):
  1. Dark sidebar snapshot: every pane name readable, the selected row shows name and highlight like the real window; compared side by side with a `screencapture -l` of the real Settings window in dark (taken under the desktop lock).
  2. Light sidebar snapshot looks the same as before the change (lead compares old and new images).
  3. `-snapshotSettings` page output (no `-snapshotSidebar`) unchanged in both appearances.
  4. `./build.sh` 0 warnings, `./test.sh` passes.
- Changelog: none, internal
- Promoted: 2026-12-21 · by: 261221-long-heron
- Started: 2026-12-21
- Sprint: 261221-sharp-gem · worker: 261221-wise-swan · attempt: 1 · model: claude-opus-5-5
- Done: 2026-12-21 · evidence: (1) cause: sidebar labels draw black and rely on the window server's `vibrantColorMatrix` filter, which `cacheDisplay` skips; `Sources/App.swift` snapshot branch applies each filter's matrix to the cached pixels; lead compared after-sidebar-dark with a `screencapture -l` of the real dark window on Opus: all names white, About selected blue with white text (real window adds a faint glass tint); (2) light sidebar byte-equal before and after (cmp, lead); (3) about and general page snapshots byte-equal in light and dark (cmp, lead); (4) after merge `./build.sh` 0 warnings, `./test.sh` 199/199, dark sidebar from main byte-equal to the worker's · commit acf22ee, merge on main
- Released: v1.7.0

### B-020 Tell the user in the app when a newer version is out  `P2`
- Added: 2026-12-21 · source: Steff (decision: update notice in the app)
- Done when:
  1. At most once a day, and on "Check for Updates…" in the menu, the app asks the GitHub API for the latest release; nothing else is sent, and failures stay silent.
  2. When the latest version is newer (semantic comparison, tested in `Tests/`), the menu shows "Update to x.y.z available…" and Settings › About shows the same with a button that opens the release page; no automatic install.
  3. Settings › General has "Check for updates automatically", on by default; README says what is requested and why.
  4. `./test.sh` passes; checked by running a build whose version is lower than the latest release.
- Done when (sharpened 2026-12-21, sprint 261221-sharp-gem):
  1. Version parsing, comparison (tags `v1.6.0`, `1.6`, `1.6.0-beta.1` lower than `1.6.0`, malformed gives no notice) and the once-a-day decision live in a type outside the views; `Tests/UpdateCheckTests.swift` covers them; the network sits behind a seam like `LocationBackend`.
  2. One GET to `https://api.github.com/repos/CoachSteff/dayshade/releases/latest` with a `User-Agent: Dayshade/<version>` header and a timeout; no other data sent; failure, non-200 and bad JSON change nothing visible; the last-check time is stored in user defaults.
  3. Menu: "Check for Updates…" item; when newer, an "Update to x.y.z available…" item opening the release page (`html_url`). About pane shows the same line with a button. No download or install.
  4. General pane toggle "Check for updates automatically", default on, stored in `WallSettings` (older saved settings load with it on); off stops the daily check, the menu item still works.
  5. Launch arguments `-simulatedAppVersion 1.5.0` and `-simulatedLatestVersion 9.9.9` (no network) exist for checks, listed in the README table; README says what is requested and why.
  6. `-snapshotSettings` of About (with an update shown) and General in light and dark, and a `screencapture -l` of the open menu under the desktop lock; the lead reviews them on Opus. One real run with `-simulatedAppVersion 1.5.0` against the live API shows "Update to 1.6.0 available…".
  7. `./build.sh` 0 warnings, `./test.sh` passes.
- Promoted: 2026-12-21 · by: 261221-lean-bamboo
- Started: 2026-12-21
- Sprint: 261221-sharp-gem · worker: 261221-fleet-slate · attempt: 1 · model: claude-opus-5-5
- Done: 2026-12-21 · evidence: (1) `Sources/UpdateCheck.swift` (AppVersion, UpdateCheck.isDue, UpdateBackend seam), `Tests/UpdateCheckTests.swift`; (2) one GET with User-Agent and 15 s timeout, ephemeral session, failures give no notice (read in the diff); (3) lead saw the live-API menu capture with "Update to 1.6.0 available…" (run as 1.5.0) and the About card with View Release on Opus; (4) General "Check for updates automatically" on, `WallSettings.checkForUpdates` default true, old settings load with it on (tests); (5) README "Update check" section and the two launch arguments; (6) About light/dark with and without update, General light/dark, menu captures under the desktop lock, defaults restored; (7) after merge `./build.sh` 0 warnings, `./test.sh` 199/199 · commit f3990fb, merge on main
- Notes: a manual "Check for Updates…" reports "Could not check" in an alert; only the automatic check is silent on failure (accepted by the lead).
- Released: v1.7.0

### B-023 Give the website the full "Designed by CoachSteff" signature  `P2`
- Added: 2026-12-21 · source: Steff
- Done when:
  1. The footer's last item is the signature copied from designed-by-coachsteff `components/html/designed-by.html` (mark, words and link to https://coachsteff.live together, ink not accent, "Designed by CoachSteff" in English), replacing today's words-only line.
  2. Above the footer a signature block in the style of the design system's About card: the CoachSteff wordmark, "Designed by CoachSteff" as heading, the sentence "Dayshade is designed and built by Steff Vanhaverbeke, aka CoachSteff, who builds tools with AI and teaches others to do the same.", and a pill link "Visit coachsteff.live".
  3. Both follow light and dark (mark in ink, wordmark masked to text colour); Dayshade's own colours stay (DESIGN_RULES rule 12); no third-party requests; renders reviewed in light, dark and at 390 px; deployed, live equals `website/`.
- Done when (sharpened 2026-12-21, sprint 261221-sharp-gem):
  1. Footer's last child is the `.designed-by` link from designed-by-coachsteff `components/html/designed-by.html`, its `<svg>` path identical to the snippet (a diff of the two `d` attributes is empty); the old words-only `<p>` is gone.
  2. The existing maker section (`#maker-title`) is the About-card signature block: wordmark from `assets/brand/coachsteff-mark.svg` (copied into `website/img/`), heading, the exact sentence from criterion 2 above, and a pill link "Visit coachsteff.live" to https://coachsteff.live.
  3. Mark and wordmark take the text colour (`currentColor` / CSS `mask-image`), never the accent; Dayshade's colour tokens unchanged (`git diff` of `style.css` touches no existing colour value).
  4. No third-party request: every `src`, `href` of stylesheets and `url()` in `website/` is relative, except plain links.
  5. Playwright renders (`playwright screenshot --channel=chrome --color-scheme=light|dark`) at 1280 px light, 1280 px dark and 390 px; the lead reviews all three.
  6. Deployed with `tools/deploy-website.sh`, which passes (live equals `website/`): only with Steff's grant for this sprint.
- Notes: rules in designed-by-coachsteff `ai-context/DESIGN_RULES.md` section 7; wordmark is `assets/brand/coachsteff-mark.svg` there. Copy the mark, never retype it.
- Promoted: 2026-12-21 · by: 261221-lean-bamboo
- Started: 2026-12-21
- Sprint: 261221-sharp-gem · worker: 261221-focal-orbit · attempt: 1 · model: claude-sonnet-5-5
- Review: 2026-12-21 lead checked (1)-(5): footer `.designed-by` last, svg path equal to the snippet; mark file byte-equal to designed-by-coachsteff; sentence and pill link; renders over http at 1280 light/dark and 390 show mark and wordmark in ink; no remote src/url(); `./test.sh` 134/134 after merge. (6) deployed under Steff's grant with `tools/deploy-website.sh`: live in step, live page has the `.designed-by` link, `img/coachsteff-mark.svg` 200.
- Done: 2026-12-21 · evidence: see Review line · commit 4b2ee0b, merge b787e2f
- Released: v1.7.0

### B-019 Offer the download on the website, with build from source for developers  `P1`
- Added: 2026-12-21 · source: Steff (decision: both)
- Done: 2026-12-21 · evidence: (1) hero primary "Download for Mac" and Install section's download point at `releases/latest/download/Dayshade.dmg` (200), with macOS 15, Apple silicon and the first-open dialog explained; version shown by the release pill rather than hard-coded; (2) "Build it yourself" below for developers, "no download yet" gone; (3) README Install leads with the download; renders reviewed at 1280 px light and dark and 390 px; `tools/deploy-website.sh` deployed and verified live equals `website/`, v1.6.0 and the download link present · commit 0a745ba

### B-018 Release 1.6.0 with the notarized app as a download  `P1`
- Added: 2026-12-21 · source: Steff (readiness review); DMG as default per Steff
- Done: 2026-12-21 · evidence: (1) `build.sh` 1.6.0, badges regenerated, `./test.sh` 134/134 and in step, CHANGELOG 1.6.0; (2) `./build.sh release` makes a DMG with the app and an Applications link, signed, notarized ("Accepted"), stapled, `spctl` open "Notarized Developer ID"; (3) tag v1.6.0 and release with `Dayshade.dmg`, `Dayshade-1.6.0.dmg`, `Dayshade-1.6.0.zip`; (4) curl of `releases/latest/download/Dayshade.dmg` 200, same bytes as the build, quarantined: `stapler validate` and `spctl` pass on DMG and the app inside, version 1.6.0 · commit release: v1.6.0
- Released: v1.6.0

### B-021 Replace the website hero's placeholder with a clean desktop mock-up  `P2`
- Added: 2026-12-21 · source: readiness review; Steff chose a mock-up over her real screenshot
- Done: 2026-12-21 · evidence: HTML menu bar over the render (Apple logo, Finder menus; Dayshade sun, Wi-Fi, battery, Control Centre, time; no Dock), 12:30 light and 21:30 dark, scales via container units, menus fold at narrow widths; reviewed at 1280 px light and dark and 390 px, and live in light; placeholder comment gone (0 on the live page); rsync checksum dry run lists nothing, `/` 200 · commit 026b107

- Released: v1.6.0
### B-017 Show the README's badges as pills on the website, kept in step  `P2`
- Added: 2026-12-21 · source: Steff
- Done: 2026-12-21 · evidence: (1) nine pills under the hero buttons with the README's links (GitHub URLs on the site), plain HTML/CSS with inline Simple Icons, no third-party requests; renders reviewed locally and live in light, dark and at 390 px; (2) `swift tools/badges.swift` regenerates the README block byte for byte and writes the site block, version from `build.sh`; (3) `./test.sh` 134/134 plus "Badges in step"; exits 1 with VERSION changed to 9.9.9; (4) rsync deploy, checksum dry run lists nothing, `/` and `style.css` answer 200, live page has 9 pills and v1.5.0 · commit 727a66d
- Notes: restyled the same day at Steff's request into quiet outlined chips in the site's design language (commit 2ba6eea), redeployed, live matches `website/`, reviewed live in dark.

- Released: v1.6.0
### B-015 Install Dayshade on the Mac Studio for human testing  `P2`
- Added: 2026-12-21 · source: Steff
- Done: 2026-12-21 · evidence: `~/Applications/Dayshade.app` 1.5.0 (61), same CDHash as the release build, `spctl` "Notarized Developer ID", `stapler validate` passes; Steff confirmed the sun icon shows in the menu bar, the app works and the location prompt works · commit a86ea14
- Changelog: none, internal

### B-014 Ship Dayshade signed with Developer ID and notarized  `P2`
- Added: 2026-12-21 · source: Steff
- Done: 2026-12-21 · evidence: (1) `./build.sh release` signs with the Developer ID identity set for releases, flags=0x10000(runtime), secure timestamp, location entitlement; `codesign --verify --deep --strict` passes; (2) notarytool submissions 790a5d23… and the install build both "Accepted", log has no issues; `stapler validate` passes; (3) `spctl` "accepted, source=Notarized Developer ID"; (4) quarantined copy of the zip opened through Launch Services shows only the standard "Apple checked it for malicious software and none was detected" confirmation, launches, and switching to "Use my location" brings up the location prompt with the app's text; (5) README "Release build", AGENTS.md pointer, plain `./build.sh` still ad hoc, `./test.sh` 134/134 · commit a86ea14
- Notes: notary credentials are a notarytool keychain profile made from an App Store Connect API key. Attaching the zip to a GitHub release is the release skill's step.

- Released: v1.6.0
### B-013 Bring the website up to date with v1.5.0 and fully light/dark  `P2`
- Added: 2026-12-21 · source: Steff, session 261221-long-heron
- Done when:
  1. The two Settings screenshots exist in a light and a dark version made from the v1.5.0 build, and the page shows the light one in light mode and the dark one in dark mode (`<picture>` with `prefers-color-scheme`).
  2. The page text mentions v1.5.0's keyboard and VoiceOver placement; nothing on it contradicts the app.
  3. Rendered with Playwright `--color-scheme light` and `dark`, every section follows the scheme; the lead reviews both renders.
  4. The live files at dayshade.coachsteff.live equal `website/` (rsync checksum dry run lists nothing) and the page answers 200.
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: (1) four WebP pictures from the 1.5.0 build at 2x (`-snapshotScale 2`), in `<picture>` with `prefers-color-scheme`; (2) feature card and Logos caption mention keyboard and VoiceOver placement; (3) lead reviewed Playwright renders with colour scheme light and dark, locally and live: header, hero, cards, Settings pictures, install and footer all follow the scheme; (4) deployed with rsync; checksum dry run lists nothing, `/` and the four pictures answer 200, the old pictures 404 · commit 70a51f5
- Released: v1.6.0
### B-010 Add an About pane to Settings with the "Designed by CoachSteff" signature  `P2`
- Added: 2026-12-20 · source: Steff, session 261220-windy-puma
- Done when (original):
  1. `Pane` gains an `about` case, last in the sidebar, with its own symbol and tint; selecting it shows the app name, icon, version and build read from the bundle (no hard-coded version).
  2. The pane carries the same facts as `showAbout()` in `Sources/App.swift` (tagline, "Designed by CoachSteff", copyright, AGPL and CC BY-SA licences, logo exclusion, website and source links as clickable links) from one shared source, so the menu's About panel and the pane cannot drift.
  3. Signature and layout follow the Swift/macOS guidance of designed-by-coachsteff (its B-019) once that exists; until then they match the footer of dayshade.coachsteff.live in wording and link targets.
  4. `-snapshotSettings` renders the About pane in light and dark mode and the shots are checked.
  5. `./build.sh` and `./test.sh` pass with no new warnings.
- Done when (sharpened 2026-12-21, sprint 261221-long-heron):
  1. `Pane.about`, last in the sidebar, own symbol and tint; name, icon, version and build read from the bundle; no hard-coded version string in Swift.
  2. Pane and `showAbout()` read one shared source (tagline, signature, copyright, AGPL and CC BY-SA text, logo exclusion, website and source links); `Tests/AboutTests.swift` checks each fact and that version and build come from the dictionary passed in.
  3. Designed-by-coachsteff B-019 still open (checked 2026-12-21), so wording and links match the website footer: CoachSteff -> https://coachsteff.live, website, GitHub source, LICENSE, LICENSE-DOCS.
  4. `-snapshotSettings -settingsPane about -forceAppearance light|dark` and the general pane captured; the lead reviews the images on Opus.
  5. `./build.sh` 0 warnings (baseline 0), `./test.sh` passes.
- Notes: depends on designed-by-coachsteff B-019 for criterion 3; the menu's About panel already exists at `Sources/App.swift:222`.
- Promoted: 2026-12-20 · by: 261220-windy-puma
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: (1) `Pane.about` last, symbol info.circle.fill, amber tint; lead's capture of the real Settings window (`screencapture -l`, light) shows About last and "Version 1.4.1 (53)" read from the bundle; no version literal in `Sources/`; (2) `Sources/AboutInfo.swift` feeds `AboutPane` and `showAbout()` (credits text unchanged); `Tests/AboutTests.swift`; (3) links equal the website footer targets, asserted in the tests; (4) lead reviewed on Opus the about pane from main in light and dark (snapshot) and the real window in light: nothing clipped, links in link colour, readable; the new `-snapshotSidebar` capture is unreadable in dark, a capture fault, not the app (B-012); (5) `./test.sh` 134 passed, 0 failed and `./build.sh` 0 warnings on main after merge · commit 1226a4c, merge d2a9d37
- Released: v1.5.0

### B-011 Document how agents check the running app without a mouse  `P3`
- Added: 2026-12-20 · source: sprint 261220-calm-glade (B-004's worker could not do its live check; the lead did it with UI scripting)
- Done when (original): the README testing section describes, under the desktop lock with a `defaults export`/`import` round trip, how to (a) open Settings on a pane (`-openSettings YES -settingsPane colors`), (b) find and press Settings controls with System Events, (c) capture only Dayshade's windows with `screencapture -l <window id>`, never the full screen; and following it reproduces B-004's four checks (slider and Now, in Settings and on the desktop).
- Done when (sharpened 2026-12-21, sprint 261221-long-heron):
  1. The README testing section describes, in order: take the desktop lock, `defaults export`, (a) open Settings on a pane by launch arguments, (b) press controls and move the slider with System Events (osascript example), (c) capture only Dayshade's windows with `screencapture -l` and the command that finds the id, `defaults import`, quit, release the lock; and says never to capture the full screen.
  2. Following it literally on the branch build reproduces B-004's four checks (slider and Now, Settings and desktop) at a daylight hour, with four window captures; the lead reviews them on Opus.
  3. Defaults after the run equal the backup (diff of exports); no started instance left running.
  4. `./build.sh` 0 warnings, `./test.sh` passes; no Swift source changed.
- Notes: pick an hour in daylight for colour checks; in December 06:30 and 18:00 both render night colours. Accessibility names of SwiftUI buttons are empty, so controls are found by order.
- Promoted: 2026-12-20 · by: 261220-calm-glade
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: (1) README 'Checking the running app without a mouse' (lock, export, `-openSettings` launch, System Events script, window-id finder and `screencapture -l`, quit, delete-then-import restore, parsed comparison, unlock) and the `-openSettings` row, read by the lead; (2) worker ran the README blocks literally under the lock; lead reviewed the four captures on Opus: Settings and wallpaper window only, dawn colours at Now and midday colours at 13:00 in both; the restore step was corrected after the lead found `defaults import` keeps added keys; (3) domain empty before and after, no instance left (worker), and the lead's own run with the same restore compared equal; (4) README only, `./test.sh` 111 passed, 0 failed and `./build.sh` 0 warnings on main after merge · commit c205c28, merge db2d853
- Changelog: none, internal
- Released: v1.5.0

### B-007 Make logo and bar placement usable without a mouse  `P2`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when (original): keyboard-only and VoiceOver users can select, precisely move, and resize a logo or custom bar within the same 24 × 16 bounds as dragging, and identify the current position and size; system-following bars remain read-only for placement.
- Done when (sharpened 2026-12-21, sprint 261221-long-heron):
  1. Move and resize clamping lives outside the views, shared by drag and keyboard; `Tests/GridPlacementTests.swift` covers all four edges, grid-edge and minimum-size resize, and a locked zone left unchanged.
  2. Keyboard only: logo and custom-bar rows reachable and selectable (Tab with Full Keyboard Access, Space/Return); with the grid focused, arrows move one cell and a documented modifier plus arrows resizes one cell, within 24 x 16.
  3. VoiceOver: label with the name, value with position and size, named move and resize actions; a system-following bar reads "follows the system" and has no such actions.
  4. Drag and snap presets unchanged; existing tests pass.
  5. `-snapshotSettings` of the logos and bars panes in light and dark; the lead reviews the images on Opus.
  6. README says how to move and resize with the keyboard.
  7. `./build.sh` 0 warnings (baseline 0), `./test.sh` passes.
- Notes: `Sources/GridPicker.swift` provides drag gestures and snap presets but no equivalent precise move or resize control; Settings rows use tap gestures for selection.
- Promoted: 2026-12-20 · by: 261220-fluid-heron
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: (1) `Sources/GridPlacement.swift` used by drag, snap, keys and actions; `Tests/GridPlacementTests.swift` edges, resize limits, locked and ghost zones; (2)(3) lead's live check of the b-007 build under the desktop lock, defaults restored and compared equal: the grid exposes label "CoachSteff, placement grid", value "column 10, row 7, 6 by 4 cells" and 8 named actions; Move right action, then Right, Down, Left, Up each move one cell, Shift-arrows resize one cell, 30x Left/Up stop at column 1 and row 1, 30x Shift-Right stops at 24 wide and Shift-Left at 1; the row Button for Tab/Space and the locked bar's "follows the system" with no actions checked in code and unit test only (no bars in the saved settings); (4) drag and snap call the shared maths, earlier tests pass; (5) lead reviewed /tmp/b007-{logos,bars}-{light,dark}.png on Opus: grid, hint, selection visible, nothing clipped; (6) README.md:96; (7) `./test.sh` 111 passed, 0 failed and `./build.sh` 0 warnings on main after merge · commit 1f0829e, merge 50f319e
- Released: v1.5.0

### B-008 Release display observers when wallpaper windows are rebuilt  `P3`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when (original): repeated display connect/disconnect and layout changes leave one occlusion observer per current wallpaper window and none for retired windows; current windows still pause and resume as visibility changes.
- Done when (sharpened 2026-12-21, sprint 261221-long-heron):
  1. Observer tokens are kept per window and removed on rebuild and at termination; retired panels are closed.
  2. `Tests/WindowObserversTests.swift` rebuilds 2 -> 1 -> 3 -> 3 windows and checks the live observer count equals the window count each time; a retired window's notification no longer reaches a handler, a current one's does.
  3. `buildWindows()` uses that type; occlusion still sets visibility for current windows.
  4. `./build.sh` 0 warnings (baseline 0), `./test.sh` passes.
- Notes: `Sources/App.swift`, `buildWindows` registers block-based occlusion observers that capture per-display state but discards the tokens when window sets are replaced.
- Promoted: 2026-12-20 · by: 261220-fluid-heron
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: (1) `Sources/WindowObservers.swift` keeps one token per window; `buildWindows` removes them and closes retired panels, `applicationWillTerminate` removes them (read in the diff); (2) `Tests/WindowObserversTests.swift` 2 -> 1 -> 3 -> 3 counts, retired windows get no delivery, current ones do; `./test.sh` 88 passed, 0 failed on main after merge; (3) `buildWindows` calls `occlusionObservers.observe` with the unchanged handler; (4) `./build.sh` 0 warnings · commit ee3da2a, merge 132236f
- Released: v1.5.0

### B-006 Report render command errors without crashing or launching the app  `P2`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when (original): missing output, malformed or non-positive dimensions, and an unwritable destination produce actionable stderr and a non-zero exit without showing windows or crashing; a valid 640 × 400 render exits zero and writes a PNG of that size.
- Done when (sharpened 2026-12-20, sprint 261220-calm-glade):
  1. `--render` with no path, or a path that is another flag, prints usage to stderr and exits 2 without opening a window.
  2. `--size` values `abc`, `640`, `640x`, `0x400`, `-5x400` and `640x400x3` each print a clear stderr message and exit 2.
  3. An unwritable destination (`/nonexistent/dir/out.png`) prints the path and error to stderr and exits 1, not a crash.
  4. `--render /tmp/ds.png --size 640x400` exits 0 and `sips -g pixelWidth -g pixelHeight` reports 640 and 400.
  5. Argument parsing lives outside `main.swift` and `./test.sh` covers the cases above; `./build.sh` passes with no new warnings.
- Notes: `Sources/main.swift` falls through to normal launch if `--render` lacks a path, indexes dimensions unchecked, and force-tries the output write.
- Promoted: 2026-12-20 · by: 261220-fluid-heron
- Started: 2026-12-20
- Done: 2026-12-20 · evidence: lead ran each case on the b-006 build with a 5 s guard: (1) `--render` and `--render --dark` exit 2 with usage, no process left; (2) `--size` abc, 640, 640x, 0x400, -5x400, 640x400x3 each exit 2 with a message; (3) `/nonexistent/dir/out.png` exits 1 naming the path, no crash report; (4) `--size 640x400` exits 0, sips 640 × 400, rechecked on main after merge; (5) `Sources/RenderArguments.swift`, `./test.sh` 79 passed, 0 failed on main, `./build.sh` 0 warnings · commit c01231b, merge a68e520
- Released: v1.4.1

### B-003 Keep the selected location when an older request finishes  `P1`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when (original): delayed automatic fixes, reverse lookups, and errors cannot overwrite a manually chosen place or its UI state; with two overlapping searches only the newest updates results, the spinner, or the message. Verify with out-of-order callback tests.
- Done when (sharpened 2026-12-20, sprint 261220-calm-glade):
  1. `LocationService` invalidates in-flight work on a mode change, a manual choice and every new search; a stale fix, reverse lookup, search result or error changes nothing (coordinate, place name, results, spinner, message).
  2. Core Location and geocoding sit behind a seam, so `./test.sh` drives out-of-order callbacks: a fix after a manual choice, a reverse lookup after a manual choice, an error after a manual choice, and two overlapping searches where the first finishes last. Each keeps the manual place or the newest search only.
  3. `TimeCard.modeBinding` switches through that invalidation.
  4. `./build.sh` passes with no new warnings.
- Notes: `Sources/Location.swift` and `TimeCard.modeBinding` do not invalidate in-flight work when the user changes modes or searches again.
- Promoted: 2026-12-20 · by: 261220-fluid-heron
- Started: 2026-12-20
- Done: 2026-12-20 · evidence: (1) generation token in `LocationService`, bumped by `setMode`, `choose` and every `search`; stale fixes and errors gated by `wantsFix`; (2) `LocationBackend` seam, `Tests/LocationTests.swift` drives fix, reverse lookup and error after a manual choice and overlapping searches in both orders; `./test.sh` 50 passed, 0 failed on main after merge; (3) `TimeCard.modeBinding` calls `location.setMode`; (4) `./build.sh` 0 warnings (baseline 2, both were in the rewritten location code) · commit dc96f68, merge 9273c62
- Released: v1.4.1

### B-005 Reject invalid colours instead of silently changing imported schemes  `P2`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when (original): imports accept exactly nine six-digit hex colours with optional leading `#`, keep valid schemes in mixed batches, and report which files or entries were skipped and why. Verify valid single and list round trips, short and long palettes, and invalid hex.
- Done when (sharpened 2026-12-20, sprint 261220-calm-glade):
  1. An entry is valid when it is six hex digits with an optional leading `#`; a scheme is valid with exactly nine valid entries. Validation lives outside the views.
  2. A mixed import adds every valid scheme and shows one message naming each skipped file or scheme (name or position) with the reason (count, or which entry is not a colour).
  3. `./test.sh` covers: single and list files written by Export import back unchanged; 8 and 10 colours rejected; `GGGGGG`, `12345` and `#1234567` rejected; a mixed list imports only its valid schemes.
  4. Export output and the loading of saved schemes are unchanged; the README import paragraph matches the behaviour.
  5. `./build.sh` passes with no new warnings.
- Notes: `Sources/SettingsView.swift` imports any non-empty colour array; `Sources/Palette.swift` silently pads or truncates it and substitutes grey for unparsable colours.
- Promoted: 2026-12-20 · by: 261220-fluid-heron
- Started: 2026-12-20
- Done: 2026-12-20 · evidence: (1) `Sources/SchemeImport.swift`, no UI; (2) `importSchemes` collects skips from every file and shows one alert with a line per skipped file or scheme (position, name, reason), invalid JSON and unreadable files included (read in the diff); (3) `./test.sh` 20 passed, 0 failed on main after merge, `Tests/ImportTests.swift` covers round trips, 8 and 10 colours, GGGGGG, 12345, #1234567, mixed list; (4) `Palette(hexStrings:)` and export untouched, README import paragraph updated; (5) `./build.sh` 2 warnings (baseline) · commit 8eed572, merge 4832250
- Released: v1.4.1

### B-004 Make day preview stop when the user returns to Now or scrubs  `P2`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when (original): while a day preview plays, Now is available and restores live colours immediately; moving the slider stops playback and shows the chosen time immediately. Verify on the desktop and in Settings with Day Cycle selected.
- Done when (sharpened 2026-12-20, sprint 261220-calm-glade):
  1. Moving the slider during a day preview stops playback and the shown time is the slider's hour at once; `./test.sh` checks `previewStart` is nil and the current date equals the scrubbed hour.
  2. Now is enabled while a preview plays, and pressing it stops playback and returns to live time; `./test.sh` checks both state flags are cleared and the date is the real time.
  3. Seen in the running app with Day Cycle selected, in Settings and on the desktop: both changes take effect immediately.
  4. `./build.sh` passes with no new warnings.
- Notes: `Sources/WallState.swift` checks playback before the scrubbed hour; `TimeCard` disables Now whenever no scrubbed hour is set.
- Promoted: 2026-12-20 · by: 261220-fluid-heron
- Started: 2026-12-20
- Done: 2026-12-20 · evidence: (1)(2) `./test.sh` 15 passed, 0 failed on main after merge (`Tests/WallStateTests.swift`); (3) lead's live check of the b-004 build under the desktop lock with settings backed up and restored, Day cycle selected, driven by UI scripting: during Play a day, Now is enabled and pressing it returns Settings preview and desktop window to the live night colours; moving the slider to 13:00 shows midday colours in both at once and they hold 4 s later; (4) `./build.sh` 2 warnings (baseline) · commit 59565ea, merge 003a340
- Released: v1.4.1

### B-002 Preserve the active wallpaper when a sync fails  `P1`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when (original): forcing a write or wallpaper-apply failure leaves that display’s active still and backing file intact and reports the failure; a successful retry switches to the new still before cleaning up the previous file.
- Done when (sharpened 2026-12-20, sprint 261220-calm-glade):
  1. The write-then-apply-then-clean-up logic lives outside `AppDelegate`, with the file write and the wallpaper apply injectable, and `syncSystemWallpaper` uses it.
  2. `./test.sh` covers: a failed write leaves the previous still on disk and never calls apply; a failed apply leaves the previous still on disk and the display on it; a success applies the new still first and only then removes the previous one.
  3. Each failure is logged once per display with `os.Logger` (subsystem `io.github.coachsteff.dayshade`, category `wallpaper`), with the display id and the error; no dialog.
  4. `./build.sh` passes with no new warnings.
- Notes: `Sources/App.swift`, `syncSystemWallpaper` removes old stills before writing or applying their replacement, and ignores apply errors.
- Promoted: 2026-12-20 · by: 261220-fluid-heron
- Started: 2026-12-20
- Done: 2026-12-20 · evidence: (1) `Sources/WallpaperSync.swift`, called at `Sources/App.swift:214`; (2) `./test.sh` 10 passed, 0 failed on main after merge, covering write failure, apply failure, apply-before-cleanup; (3) `os.Logger` wallpaper category, one error per display, no dialog; (4) `./build.sh` 2 warnings (baseline) · commit 88ef19f, merge 7a57845
- Released: v1.4.1

### B-009 Add a test runner so logic can be checked from the command line  `P1`
- Added: 2026-12-20 · source: sprint 261220-calm-glade (no tests existed; B-002 to B-006 need them)
- Done when: `./test.sh` builds the sources without `main.swift` plus `Tests/*.swift` and exits 0 when all checks pass, non-zero when one fails; README and AGENTS.md point to it.
- Done: 2026-12-20 · evidence: `./test.sh` prints "1 passed, 0 failed", exit 0; a forced failing check exits 1; README section and AGENTS.md line added.
- Changelog: none, internal

### B-001 Bring the repo to the public-repo standard and switch to releases  `P2`
- Added: 2026-12-13 · source: Steff, rule R27 and the public-repo standard (session 261213-ivory-flint)
- Done when:
  1. The `go-public` skill's scan (secrets in tree and history, client and partner names, names of Steff's other apps, home paths) finds nothing, or what it found is removed.
  2. The existing copyleft licence stays (Steff, 13 Dec 2026: keep GPL/AGPL), in the name of Steff Vanhaverbeke, and `gh repo view --json licenseInfo` names it.
  3. `TRADEMARKS.md` reserves the CoachSteff name, logos, marks and the "Designed by CoachSteff" signature; bundled third-party code carries its own licence file, checked on its registry.
  4. `CONTRIBUTING.md` and a notice under the README title say: an example for educational purposes, copy and adapt freely, no issues or pull requests; GitHub issues are switched off.
  5. `CHANGELOG.md` follows Keep a Changelog, the manifest carries the version, and a first annotated tag with a GitHub release exists (`release` skill); `AGENTS.md` points to the release process.
- Notes: do this the next time someone works on this repo (Steff, 13 Dec 2026: no big-bang rollout). Reference: CoachSteff/designed-by-coachsteff.
- Done: 2026-12-15 · evidence: scan of tree and history found no secrets, emails or home paths; `LICENSE` (AGPL) and `LICENSE-DOCS` (CC BY-SA 4.0) unchanged; `TRADEMARKS.md`, `CONTRIBUTING.md`, README notice, `CHANGELOG.md` in Keep a Changelog, tags v1.3.0 and v1.4.0 with GitHub releases, issues off.
- Released: v1.4.0

## Dropped
### B-016 Find out why the menu bar icon does not appear on macOS 27  `P2`
- Dropped: 2026-12-21 · why: Steff sees the icon; the agent's window-list check was wrong, not the app.

