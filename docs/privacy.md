# Privacy

Dayshade has no telemetry, analytics or crash reporting. It does not ask you to sign up.

## What it reads

- **Your Mac's appearance and screens**: light or dark mode, the size of each display, the menu bar and the Dock.
- **Your Mac's time zone**, on first launch, to pick a starting place. This uses no network and no location prompt.
- **Your location**, only if you choose *Use my location*.
- **Files you pick**: logos you add and colour scheme files you import.
- **The settings of THOC Wall**, the app's former name, once, if they are there.

Hiding your desktop icons only covers them: Dayshade does not read the files behind them. It needs no Screen Recording or Accessibility permission.

## What goes over the network

On a fresh install Dayshade sends nothing by itself. It uses the network in these cases.

### The update check

Dayshade tells you when a newer release is out. It never downloads or installs anything.

**When it asks**

- At most once a day, and only while *Check for updates automatically* is on in Settings › General. It is off by default.
- Whenever you choose *Check for Updates…* in the menu.

**What it sends**

One request:

```
GET https://api.github.com/repos/CoachSteff/dayshade/releases/latest
User-Agent: Dayshade/<version>
Accept: application/vnd.github+json
```

GitHub refuses API requests without a `User-Agent`. Dayshade adds no cookies, account details or settings. As with any web request, GitHub sees your IP address.

**What it does with the answer**

It reads only the release number (`tag_name`) and the address of the release page (`html_url`). When that release is newer than yours, the menu shows *Update to x.y.z available…*, and Settings › About shows the same line with a *View Release* button. Both open the release page, where you download it yourself. When you are offline or GitHub answers with an error, nothing changes.

### Your location

Only if you choose *Use my location*. macOS finds an approximate position, and Dayshade asks Apple's geocoding service for the name of the place. This happens again at launch, after your Mac or screen wakes, when you switch back to your user account, and when you press *Update Location*. Search for a place instead, and it stops.

### Place search

The text you search for goes to Apple's geocoding service.

### Links you click

Links, such as *View Release* or the website, open in your browser. *Send Feedback…* and *Report a bug* open a new bug report on GitHub with your Dayshade and macOS versions filled in.

## What it stores

Everything stays on your Mac:

- **Settings**, in the user defaults domain `io.github.coachsteff.dayshade`. They include the place name and its latitude and longitude, rounded to two decimals.
- **The time of the last update check** (`updateLastCheck`), in the same domain, so a restart does not ask again.
- **Logos you add**, copied to `~/Library/Application Support/Dayshade/Logos`.
- **Stills** for the system wallpaper, in `~/Library/Application Support/Dayshade/Stills`, only if you turn on *Keep the system wallpaper in step*.
