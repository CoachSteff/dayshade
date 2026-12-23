#!/bin/zsh
# Runs in the VM: replaces the app with the latest PUBLIC release, downloaded there and quarantined like a browser download.
set -e
for p in $(pgrep -x Dayshade || true); do kill $p; done; sleep 1
rm -rf /Applications/Dayshade.app /tmp/Dayshade.dmg
curl -fsSL -o /tmp/Dayshade.dmg https://github.com/CoachSteff/dayshade/releases/latest/download/Dayshade.dmg
xattr -w com.apple.quarantine "0081;$(printf %x $(date +%s));Safari;" /tmp/Dayshade.dmg
hdiutil attach -nobrowse -noverify -mountpoint /tmp/ds /tmp/Dayshade.dmg >/dev/null
ditto /tmp/ds/Dayshade.app /Applications/Dayshade.app; hdiutil detach /tmp/ds >/dev/null
/usr/libexec/PlistBuddy -c "Print CFBundleShortVersionString" /Applications/Dayshade.app/Contents/Info.plist
xattr -p com.apple.quarantine /Applications/Dayshade.app
spctl --assess --type execute -vv /Applications/Dayshade.app
