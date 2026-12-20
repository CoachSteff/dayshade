---
title: Backlog — dayshade
project: dayshade
next_id: 9
last_groomed: 2026-12-15
---

## Doing

## Ready
### B-002 Preserve the active wallpaper when a sync fails  `P1`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when: forcing a write or wallpaper-apply failure leaves that display’s active still and backing file intact and reports the failure; a successful retry switches to the new still before cleaning up the previous file.
- Notes: `Sources/App.swift`, `syncSystemWallpaper` removes old stills before writing or applying their replacement, and ignores apply errors.
- Promoted: 2026-12-20 · by: 261220-fluid-heron

### B-003 Keep the selected location when an older request finishes  `P1`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when: delayed automatic fixes, reverse lookups, and errors cannot overwrite a manually chosen place or its UI state; with two overlapping searches only the newest updates results, the spinner, or the message. Verify with out-of-order callback tests.
- Notes: `Sources/Location.swift` and `TimeCard.modeBinding` do not invalidate in-flight work when the user changes modes or searches again.
- Promoted: 2026-12-20 · by: 261220-fluid-heron

### B-004 Make day preview stop when the user returns to Now or scrubs  `P2`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when: while a day preview plays, Now is available and restores live colours immediately; moving the slider stops playback and shows the chosen time immediately. Verify on the desktop and in Settings with Day Cycle selected.
- Notes: `Sources/WallState.swift` checks playback before the scrubbed hour; `TimeCard` disables Now whenever no scrubbed hour is set.
- Promoted: 2026-12-20 · by: 261220-fluid-heron

### B-005 Reject invalid colours instead of silently changing imported schemes  `P2`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when: imports accept exactly nine six-digit hex colours with optional leading `#`, keep valid schemes in mixed batches, and report which files or entries were skipped and why. Verify valid single and list round trips, short and long palettes, and invalid hex.
- Notes: `Sources/SettingsView.swift` imports any non-empty colour array; `Sources/Palette.swift` silently pads or truncates it and substitutes grey for unparsable colours.
- Promoted: 2026-12-20 · by: 261220-fluid-heron

### B-006 Report render command errors without crashing or launching the app  `P2`
- Added: 2026-12-20 · source: app review, session 261220-fluid-heron
- Done when: missing output, malformed or non-positive dimensions, and an unwritable destination produce actionable stderr and a non-zero exit without showing windows or crashing; a valid 640 × 400 render exits zero and writes a PNG of that size.
- Notes: `Sources/main.swift` falls through to normal launch if `--render` lacks a path, indexes dimensions unchecked, and force-tries the output write.
- Promoted: 2026-12-20 · by: 261220-fluid-heron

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

## Open

## Blocked

## Done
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
