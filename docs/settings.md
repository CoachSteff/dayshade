# Settings

Dayshade sits at desktop level. Your desktop icons, Finder and every window stay on top, and clicks go straight through to the desktop, until you turn on [presenting mode](#presenting).

## The menu bar menu

Click the sun-on-the-horizon icon in the menu bar for:

- **About Dayshade**: opens Settings on its About pane.
- **Update to x.y.z available…**: shown only when a newer release is out; opens its release page.
- **Check for Updates…**: asks GitHub now and tells you whether a newer release is out.
- **Send Feedback…**: opens a new bug report in your browser ([what it fills in](privacy.md#links-you-click)).
- Today's sunrise and sunset, and where the sun is now.
- **Hide Desktop Icons**: [presenting mode](#presenting).
- **Colour Scheme**: switch schemes without opening Settings: Day Cycle, the current theme's seven schemes and your own. *Theme* below them holds every theme's Day Cycle and schemes. *Next Colour Scheme* at the top steps to the next one.
- **Pause Animation**, **Show Logos and Bars**.
- **Preview a Whole Day**: 24 hours of colour in one minute.
- **Settings…** (⌘, unless you record another shortcut for it).

A shortcut recorded in Settings › General shows next to its item.

The live preview at the top of the Settings window shows every change as you make it.

## Colours

The colours move through seven schemes with the real position of the sun: night, dawn, morning, midday, afternoon, golden hour and dusk. A winter day in Belgium looks softer than a summer one, because the sun stays lower.

Eight themes each bring their own seven schemes: Classic (the original colours), Dune (sand, ochre and dusk violet), Monochrome (neutral greys only), Ocean (teals and deep blues), Forest (greens and moss), Mountain (slate, snow and alpine dusk), Sunflower (yellows and warm greens) and Greenfield (fresh greens and sky). Whichever you pick still shades with the sun.

Dark mode uses deep versions of every scheme (jewel tones for Classic; the other themes keep their own hues, and Monochrome stays grey) and crossfades when macOS switches.

- **Appearance**: Auto follows macOS. Light or Dark pins one.
- **Colour schemes**: pick a *Theme*, then Day cycle, which blends that theme's seven schemes with the sun, or any single scheme kept all day. Switching theme while a built-in scheme is kept all day moves to the same time of day in the new theme. Select a scheme to edit its name and its nine colours. The built-in schemes can be reset to their originals; your own can be duplicated, exported and deleted. Changing a built-in scheme also changes that part of the day cycle. See [colour scheme files](colour-scheme-files.md).
- **Feel**: motion from Still up to 500% (the slider gives the slow end more room), vibrance, dark mode depth and a paper-like grain. *Cycle through the day* (off by default) plays the colours through a whole day in a loop, a day in 90 s, 10 min or 1 hour, lingering at dawn and dusk like the website. Pause Animation holds it, turning it off fades back to the real time of day, and *Keep the system wallpaper in step* always saves the real time of day.
- **Time of day**: use your location (approximate, city level, refreshed when your Mac wakes) or search for any place. On first launch the place is the main city of your Mac's time zone (Brussels when the zone is UTC or unknown). *Try a time* scrubs through the day; *Play a day* runs through it in a minute.

## Logos and Bars

Logos are your own marks: SVG, PDF or PNG files. A neutral "Your Logo" placeholder is there by default. Bars are glassy panels on the wallpaper: a strip under the menu bar, a shelf behind the Dock, or zones for files on your desktop.

Every item is a zone on a 24 × 16 grid that stands for your main screen. Violet is the selected item, grey your other items, and a tint marks items from the other pane (teal for bars, blue for logos), so you can line them up.

- Drag a zone to move it.
- Drag its bottom-right corner to resize it.
- Drag across empty cells to redraw the selected zone.
- The pointer shows which of these a drag will do.
- With the keyboard, select an item in the list (Tab with Full Keyboard Access, then Space or Return), Tab to the grid, and use the arrow keys to move it one cell or Shift and the arrow keys to resize it one cell. VoiceOver offers the same moves as actions and reads each position and size.

Menu bar strips and Dock shelves follow the real menu bar and Dock, so they can be selected but not moved. A Dock shelf hides while the Dock hides itself.

## General

### Startup and menu bar

*Open at login* starts Dayshade with your Mac. macOS may ask you to confirm in System Settings › General › Login Items.

*Show icon in the menu bar*: when it is off, open Dayshade again from Applications to get back to Settings.

### Presenting

*Hide desktop icons* covers the files on your desktop with the wallpaper, logos and bars, on every display, including one you plug in while it is on. Clicks on the desktop do nothing, so the hidden files can't be opened by accident. Windows, the menu bar and the Dock work as usual. The menu bar sun turns solid while it is on.

Turn it off, or quit Dayshade, and the icons are back. It never touches Finder or your macOS settings, and it always starts off.

### Keyboard shortcuts

Optional global shortcuts you record yourself for *Hide desktop icons*, *Pause animation*, *Next colour scheme* and *Open Settings*. Each is off by default (⌃⌥⌘P is suggested for the first) and needs no extra permissions.

To set or change a shortcut, click its button and press the new combination. Esc keeps the old one, and ✕ removes it. A shortcut needs ⌘, ⌃ or ⌥, so it can't fire while you type. If another app or macOS already uses the combination, Settings says so and the old shortcut stays. A combination can belong to one action only: recording one that another action has names that action and changes nothing, so clear it there first.

*Next colour scheme* steps through Day Cycle, the current theme's schemes and then your own, in the order of the *Colour Scheme* menu, and wraps back to Day Cycle.

The menu shows each recorded shortcut next to its item (*Hide Desktop Icons*, *Pause Animation*, *Colour Scheme › Next Colour Scheme*, *Settings…*). If you had the old ⌃⌥⌘P switch on, you keep ⌃⌥⌘P for *Hide desktop icons*; if it was off, there is still no shortcut until you record one.

### Animation

*Pause animation*, *Hide logos and bars* and *Frame rate* (30, 20 or 10 frames per second). Drawing stops while the screen sleeps or a full-screen app covers it. In Low Power Mode it draws at most 10 frames per second.

### System wallpaper

*Keep the system wallpaper in step* saves a still every ten minutes and sets it as your macOS wallpaper, so the lock screen and Mission Control match. It replaces your current wallpaper, so it is off by default. Logos and bars are left off that still unless you turn on *Show logos on the login screen* or *Show bars on the login screen*, so the login and lock screen stay a clean gradient.

*Export Current Frame…* saves the current picture as a PNG.

### Updates

*Check for updates automatically* is off by default. Turn it on if you want the daily check. Existing users were switched off once when this changed. [Privacy](privacy.md#the-update-check) says what it sends.

### Reset

*Reset All Settings…* puts every setting back to its default. Logos you added stay on disk but are removed from the wallpaper.

## About

The version, the author, the licences and links, including *Report a bug*. A newer release shows here with a *View Release* button.
