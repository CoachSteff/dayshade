# Command line

The app binary doubles as a renderer and takes launch options for testing and for making pictures. Build it first, as described in [Building](building.md).

## Rendering a picture

A still is handy for previews or a matching lock-screen picture:

```bash
"build/Dayshade.app/Contents/MacOS/Dayshade" --render out.png --hour 7.5 --size 3024x1964
```

Add `--dark` for dark mode. It uses your saved settings; `--theme dune` (or any theme: `classic`, `dune`, `monochrome`, `ocean`, `forest`, `mountain`, `sunflower`, `greenfield`) renders that theme's day cycle instead of your saved scheme. `--size` takes `WIDTHxHEIGHT` (default `2560x1600`) and `--hour` takes a number. Bad input prints the problem and a usage line to standard error and exits with status 2. A path that cannot be written prints the path and the reason and exits with status 1.

## Launch options

These options help when testing:

| Option | Effect |
|---|---|
| `-simulatedHour 19.5` | Pins the clock to that hour |
| `-forceAppearance dark` | Ignores the system appearance (`dark` or `light`), for the wallpaper and for the Settings window and menus |
| `-presenting YES` | Starts with the desktop icons hidden |
| `-openSettings YES -settingsPane colors` | Opens Settings at launch, on that pane (`colors` or `colours`, `logos`, `bars`, `general` or `about`) |
| `-simulatedAppVersion 1.5.0` | Compares releases as if this version were running (the request itself still names the real version) |
| `-simulatedLatestVersion 9.9.9` | Answers the update check with this release instead of asking GitHub: no network, nothing stored. With `-snapshotSettings` it is the only way an update notice appears in the picture |
| `-snapshotSettings out.png -settingsPane logos` | Saves a picture of a Settings pane (`colors`, `logos`, `bars`, `general`, `about`) and quits; it follows `-forceAppearance`, `-snapshotSidebar YES` saves the sidebar instead, and `-snapshotScale 2` renders at twice the size for Retina screens |

## Checking the running app without a mouse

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
