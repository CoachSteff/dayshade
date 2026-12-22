# How Dayshade works

A short map of the code for anyone changing it. Everything lives in `Sources/`; `build.sh` compiles it with `swiftc` into an app bundle, with no Xcode project and no packages.

## The picture

The wallpaper is one SwiftUI view, `WallpaperView`, drawn in a borderless window per display.

- **Window level.** Each window sits at `kCGDesktopWindowLevel`: above the system wallpaper, below the Finder's desktop icons. It ignores mouse events, so clicks reach the desktop. Windows are rebuilt when displays change (`AppDelegate.buildWindows`).
- **Presenting mode.** *Hide Desktop Icons* moves the same windows to `kCGDesktopIconWindowLevel + 1`, just above the icons and still far below normal windows (level 0), and lets them take mouse events so the hidden files can't be clicked (`AppDelegate.place`). No second window, so it costs no extra CPU and switches at once. The windows are non-activating `NSPanel`s, so a click on the covered desktop doesn't steal focus. `WallState.presenting` is never saved: quitting or a crash removes the windows and the icons are back, and Finder's own `CreateDesktop` preference is never touched. The optional shortcut is one of four recordable ones, described under *Keyboard shortcuts* below.
- **Keyboard shortcuts.** *Hide desktop icons*, *Pause animation*, *Next colour scheme* and *Open Settings* each take an optional system-wide shortcut, recorded in Settings › General and off by default. `ShortcutAction` (`Shortcut.swift`) lists them with their Carbon hot key id (1 to 4; 1 is the one B-036 used) and titles; the value, its display string and validation are `Shortcut` in the same file. They are stored as separate fields of `WallSettings` (`presentingKey`, `pauseKey`, `nextSchemeKey`, `openSettingsKey`, reached through `settings[shortcut:]`), so older blobs load with the new ones unset and `presentingKey` keeps its stored form and old-switch rule. The app holds one `HotKey` per action (`App.swift`), Carbon's `RegisterEventHotKey`, which needs no Accessibility permission. `WallState.recordShortcut(_:for:)` refuses a combination without ⌘, ⌃ or ⌥, one another action already has (the message names it) and one macOS refuses, each leaving every shortcut as it was; otherwise it registers it before saving. `WallState.shortcutsToRegister` gives `AppDelegate.applyShortcuts` what to register: nothing while Settings records, and a hand-edited duplicate only for the first action. A shortcut runs the same method as its menu item, and its menu item shows it as the key equivalent; *Next colour scheme* is `WallSettings.nextScheme` (Day Cycle, then each scheme in menu order, wrapping).
- **Gradient.** A 3 × 3 `MeshGradient` in the perceptual colour space. The four corners stay put; the edge midpoints slide along their edges and the centre wanders, on sine waves with periods of four to seven minutes (`meshPoints`). The outer ring of colours also sways back and forth around the edge (`meshColors`), so the light drifts without turning the composition upside down.
- **Frame rate.** A `TimelineView` drives frames at 30, 20 or 10 fps (Settings › General), capped at 10 in Low Power Mode. It pauses when the screen sleeps, the session is inactive, or the window is fully covered (`NSWindow.occlusionState`).
- **Overlays.** Grain is a tiled noise image in overlay blend. Bars (`BarShape`) and logos (`LogoImage`) are positioned from fractions of the screen, so the same code draws the desktop, the Settings preview and exported stills.

## Colour

`Palette.swift` holds the maths.

- Colours are blended in **OKLab**, which keeps the midpoint between two colours bright instead of muddy grey.
- **Day cycle.** `Sun.swift` computes the sun's elevation from the date and your latitude and longitude (NOAA's low-precision formula, no network needed). `paletteForSun` maps elevation to a blend of the seven schemes of the selected theme. Above the horizon it works relative to today's highest sun, so short winter days still reach midday colours.
- **Themes** (`Themes.swift`, B-043). `Theme.all` lists eight themes of seven schemes each. Classic keeps the original ids (`dawn`, `night`), the others prefix theirs (`dune.night`), so old settings and edits carry over. `WallSettings.theme` picks the one the day cycle blends (`cyclePalette`); `pickScheme` also selects the scheme's theme and `selectTheme` keeps a kept scheme's time of day. `ColorSchemeItem.builtins` is every theme's seven; on load, built-ins missing from a stored list are added and edits and own schemes kept. Each theme's Night keeps a hue family of its own so the themes stay apart after dark; `ThemeTests` checks the night mean colours, light and deepened, by pairwise OKLab distance (B-045).
- **Dark mode** is a transform, not a second set of schemes. `Lab.deepened` lowers lightness and keeps chroma. Darkened oranges read as brown and darkened greens as olive, so for Classic it shifts warm hues towards wine-rose and greens towards teal. The other themes (`naturalNight`) keep their hues with a calmer chroma, moving only ochre and yellow towards copper and yellow-green towards leaf green; a grey stays a grey. The *Dark mode depth* slider blends between the original and the deepened colour.
- **Crossfades.** Switching light and dark fades over four seconds, switching schemes over one and a half (`WallState.darkness`, `WallState.palette`).

## State and settings

- `WallState` (`@Observable`) holds the live state: the saved `WallSettings`, pause flags, the scrubbed or previewed time, and the animation clock. Changing the Motion slider re-anchors the clock, so speed changes without a jump.
- `WallSettings` (`Settings.swift`) is one `Codable` struct saved as JSON in user defaults under `settings.v1`. On load the stored keys are laid over the defaults, so settings saved by an older version keep working when fields are added.
- `WindowState` describes one display: its size, the menu bar height and the Dock insets, read from `NSScreen.frame` and `visibleFrame`. Menu bar strips and Dock shelves use these, through `barFrame`.

## Settings window

`SettingsView.swift` holds the five panes (Colours, Logos, Bars, General, About), hosted in a normal `NSWindow` because the app is a menu bar accessory. The About pane reads `AboutInfo` (`AboutInfo.swift`), which holds the credits and links and takes version and build from the bundle. The selected pane lives in `SettingsNavigator` (`SettingsNavigator.swift`), shared by the window and `AppDelegate`, so the menu's *About Dayshade* switches an open window to About. The `-snapshotSidebar` picture goes through `VibrantSnapshot` (`VibrantSnapshot.swift`): `cacheDisplay` skips the vibrant colour matrices the window server applies to the sidebar, so it redoes them. The selected row's highlight is a black fill whose matrix gives a faint grey, baked into the layer for one `cacheDisplay`; a label's matrix recolours what lies beneath its text, masked by the text, so the labels are drawn in a second pass for their masks and worked out per pixel. Every layer is put back afterwards.

- **Live preview.** Pinned above the scrolling cards. It redraws at 2 fps, or 15 while *Play a day* runs. Settings changes still show immediately, because they trigger a redraw on their own. A full-speed preview in a window this size cost about 1.3% CPU per frame.
- **Placement grid.** `ZoneGrid` (`GridPicker.swift`) draws every logo or bar as tinted cells and turns a drag into a move, a corner resize or a redraw. The pointer style tells you which, before you press.
- **Update notice.** `UpdateChecker` (`UpdateCheck.swift`) holds the notice the menu and the About pane show. The pure parts sit in `UpdateCheck` and `AppVersion`: reading the tag (`v1.6.0`, `1.6`, `1.6.0-beta.1`), comparing versions, reading GitHub's answer, and the once-a-day rule. The network sits behind `UpdateBackend`, the same seam as `LocationBackend`: `GitHubUpdateBackend` makes one GET with an ephemeral session, `SimulatedUpdateBackend` answers `-simulatedLatestVersion` without one. The last-check time is stored when the request goes out, so a failing network still asks at most once a day.
- **Location.** `LocationService` (`Location.swift`) uses Core Location for an approximate fix and `CLGeocoder` for search and place names. It only prompts when you choose *Use my location*.

## Lessons kept in the code

- A SwiftUI `.shadow` on an animating view is re-blurred every frame. Put the shadow on a static shape behind it (see `PreviewCard`).
- `ImageRenderer` renders `MeshGradient` correctly, which is what makes `--render`, *Export Current Frame* and the system wallpaper sync possible.
