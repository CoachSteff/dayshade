---
title: Backlog — dayshade
project: dayshade
next_id: 12
last_groomed: 2026-12-15
---

## Doing

## Ready
### B-010 Add an About pane to Settings with the "Designed by CoachSteff" signature  `P2`
- Added: 2026-12-20 · source: Steff, session 261220-windy-puma
- Done when:
  1. `Pane` gains an `about` case, last in the sidebar, with its own symbol and tint; selecting it shows the app name, icon, version and build read from the bundle (no hard-coded version).
  2. The pane carries the same facts as `showAbout()` in `Sources/App.swift` (tagline, "Designed by CoachSteff", copyright, AGPL and CC BY-SA licences, logo exclusion, website and source links as clickable links) from one shared source, so the menu's About panel and the pane cannot drift.
  3. Signature and layout follow the Swift/macOS guidance of designed-by-coachsteff (its B-019) once that exists; until then they match the footer of dayshade.coachsteff.live in wording and link targets.
  4. `-snapshotSettings` renders the About pane in light and dark mode and the shots are checked.
  5. `./build.sh` and `./test.sh` pass with no new warnings.
- Notes: depends on designed-by-coachsteff B-019 for criterion 3; the menu's About panel already exists at `Sources/App.swift:222`.
- Promoted: 2026-12-20 · by: 261220-windy-puma
### B-007 Make logo and bar placement usable without a mouse  `P2`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when: keyboard-only and VoiceOver users can select, precisely move, and resize a logo or custom bar within the same 24 × 16 bounds as dragging, and identify the current position and size; system-following bars remain read-only for placement.
- Notes: `Sources/GridPicker.swift` provides drag gestures and snap presets but no equivalent precise move or resize control; Settings rows use tap gestures for selection.
- Promoted: 2026-12-20 · by: 261220-fluid-heron

### B-008 Release display observers when wallpaper windows are rebuilt  `P3`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when: repeated display connect/disconnect and layout changes leave one occlusion observer per current wallpaper window and none for retired windows; current windows still pause and resume as visibility changes.
- Notes: `Sources/App.swift`, `buildWindows` registers block-based occlusion observers that capture per-display state but discards the tokens when window sets are replaced.
- Promoted: 2026-12-20 · by: 261220-fluid-heron

### B-011 Document how agents check the running app without a mouse  `P3`
- Added: 2026-12-20 · source: sprint 261220-calm-glade (B-004's worker could not do its live check; the lead did it with UI scripting)
- Done when: the README testing section describes, under the desktop lock with a `defaults export`/`import` round trip, how to (a) open Settings on a pane (`-openSettings YES -settingsPane colors`), (b) find and press Settings controls with System Events, (c) capture only Dayshade's windows with `screencapture -l <window id>`, never the full screen; and following it reproduces B-004's four checks (slider and Now, in Settings and on the desktop).
- Notes: pick an hour in daylight for colour checks; in December 06:30 and 18:00 both render night colours. Accessibility names of SwiftUI buttons are empty, so controls are found by order.
- Promoted: 2026-12-20 · by: 261220-calm-glade

## Open

## Blocked

## Done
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
