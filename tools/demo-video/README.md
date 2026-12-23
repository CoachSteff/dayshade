# Demo video

Records the public Dayshade release in a throwaway macOS 15 VM (Tart), in dark mode, as clean takes without titles, and cuts a draft in shot order. The voice, titles, subtitles and end card are added later by the CoachSteff.live Studio. Only made-up content appears: a dummy desktop (`desk.sh`), two invented brands (`brands/`, made by `logos.swift`) and the neutral app. The machine is called "Mac", the user is the image's `admin`, and the place is Lisbon.

Set `WORK` to a folder outside the repository first: takes, binaries, the dummy desktop, contact sheets and the VM token go there. The shared VM rules are in [docs/testing/vm.md](../../docs/testing/vm.md).

## The film (version 2, B-070)

| Shot | Scene | What happens |
|---|---|---|
| 1 | a | A desktop crowded with files, the pointer heading for the menu bar |
| 2 | a | Dayshade menu › Hide Desktop Icons, the files vanish |
| 3 | a | The calm wallpaper with the Northwind Learning logo, held |
| 4 | b | Settings › Logos: Northwind Learning moved on the grid, then Studio Lumen switched on and placed |
| 5 | c | Settings › Colours: Import… `Northwind Learning.json` (nine colours, README format), picked; then Preview a Whole Day, sped up in the cut |
| 6 | d | The clean desktop in the brand's colours with its logo, held |
| 5 (alt) | e | Preview a Whole Day with the Ocean theme's Day cycle: a kept scheme only dims a little through the day in dark mode, the theme cycle shows the day better |

### The retake after Steff's review (23 December 2026)

Your Logo first, Northwind Learning added in front of the viewer, no Studio Lumen. `cut-v2-retake.json` cuts the draft.

| Shot | Scene | What happens |
|---|---|---|
| A | f | The crowded desktop with no logo (state `hidden`: Show Logos and Bars off), the pointer heading for the menu bar |
| B | f | Menu › Hide Desktop Icons, then menu › Show Logos and Bars: no single action does both, so the built-in Your Logo appears about 1.4 s after the files vanish |
| C | f | The calm wallpaper with only Your Logo, held |
| D | g | Settings › Logos with Your Logo listed: Add Logo… › Brands › `Northwind Learning.svg` › Open, then the new logo dragged to the bottom left |
| E | h | Settings › Colours: Import… `Northwind Learning.json`, then Preview a Whole Day |
| F | i | The calm desktop in the Northwind colours with Your Logo and Northwind |

`guest-config.sh` writes the settings each scene starts from, in the shape Settings stores them.

## Steps

1. **New VM.** Take the lock `/tmp/tart-vm.lock`. `tart clone ghcr.io/cirruslabs/macos-sequoia-vanilla:latest dayshade-b070`, then `tart set dayshade-b070 --random-mac --cpu 8 --memory 12288 --display 3840x2160px@218 --no-display-refit`.
2. **Prepare.** `desk.sh` makes the dummy desktop. First boot by hand: `tart run --no-graphics --no-audio --no-clipboard --vnc-experimental dayshade-b070 > $WORK/tart.log 2>&1 &`, then `g.sh adopt` (it may need a second try: the first SSH login after boot is sometimes refused), `build-tools.sh`, and in the guest `zsh /tmp/guest-setup.sh; ~/demo/mode; zsh /tmp/guest-install.sh`. Shut it down (`sudo shutdown -h now`); dark mode and the 1920x1080 Retina mode hold from the next boot. From then on use `boot.sh`. Files in the guest's `/tmp` do not survive the restart, so the tools, logos and scheme live in `~/demo`.
3. **Allow the recorder.** In the guest's System Settings › Privacy & Security › Screen & System Audio Recording, add `/Applications/Stage.app`, driving the VM with `v.sh` (`v.sh "move x y .4" click "shot out.png"`; points on the 1920x1080 desktop). The first recording asks once to bypass the window picker and the prompt lands in that take: Allow (`v.sh "move 959 460 .4" click`) and record it again.
4. **First open.** `open /Applications/Dayshade.app` in the guest and choose Open in the Gatekeeper dialog, then quit it.
5. **Record.** `record.sh a A1`, `record.sh b B1`, `record.sh c C1`, `record.sh d D1` (and `record.sh e E1`); the retake is `record.sh f F1` to `record.sh i I1`. Scenes b, c and g first run `scenes/settings.prep`, which lifts the Settings window and makes it taller so the logo list and the whole grid fit; the window remembers nothing between launches. Scene h runs `scenes/h.prep` instead: the same, plus opening the Import panel once and cancelling it, because the first open panel after a launch takes about 5 s and the scripted clicks would land before it. If the settings in `guest-config.sh` do not decode, Dayshade silently starts from its defaults: check a screenshot before trusting a take. Tart's VNC ignores the scroll wheel, which is why the window is resized instead of scrolled. What the pointer does is in `scenes/`; each take's log has the guest's first-frame time and the time of every pointer command.
6. **Cut.** Write a `cut.json` with each shot's take, in and out seconds (and `speed` for the day preview), then `cut.py cut.json <folder>`: `draft.mp4`, `shots.json` and `sheet.png` (one frame per second, six per row). Look at every frame.
7. `tart stop dayshade-b070`, `tart delete dayshade-b070`, release the lock.

macOS shows its own purple screen-recording indicator in the menu bar during every take.
