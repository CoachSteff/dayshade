#!/bin/bash
# Builds "Dayshade.app" into ./build, signed ad hoc for local work.
#   ./build.sh install           also copy it to ~/Applications and launch it
#   ./build.sh release           sign with Developer ID, notarize and staple; makes build/Dayshade-<version>.dmg and .zip
#   ./build.sh release install   both
# A release also records its version and DMG checksum in the Homebrew tap checkout (../homebrew-tap, or
# DAYSHADE_TAP_DIR) and commits it there; it never pushes. See tools/update-tap.sh.
# Release needs DAYSHADE_SIGN_IDENTITY and DAYSHADE_NOTARY_PROFILE, from the environment or from .release.env
# (see docs/building.md, "Release build").
set -euo pipefail
cd "$(dirname "$0")"

RELEASE=0; INSTALL=0
for arg in "$@"; do
  case "$arg" in
    release) RELEASE=1 ;;
    install) INSTALL=1 ;;
    *) echo "Unknown argument: $arg (use release and/or install)" >&2; exit 2 ;;
  esac
done
if [[ $RELEASE == 1 ]]; then
  # The environment wins over .release.env, a git-ignored file that sets the same two variables.
  SIGN_IDENTITY="${DAYSHADE_SIGN_IDENTITY:-}"
  NOTARY_PROFILE="${DAYSHADE_NOTARY_PROFILE:-}"
  if [[ -z "$SIGN_IDENTITY" || -z "$NOTARY_PROFILE" ]] && [[ -f .release.env ]]; then source ./.release.env; fi
  SIGN_IDENTITY="${SIGN_IDENTITY:-${DAYSHADE_SIGN_IDENTITY:-}}"
  NOTARY_PROFILE="${NOTARY_PROFILE:-${DAYSHADE_NOTARY_PROFILE:-}}"
  MISSING=""
  [[ -n "$SIGN_IDENTITY" ]] || MISSING=" DAYSHADE_SIGN_IDENTITY"
  [[ -n "$NOTARY_PROFILE" ]] || MISSING="${MISSING:+$MISSING and} DAYSHADE_NOTARY_PROFILE"
  if [[ -n "$MISSING" ]]; then
    echo "A release build needs$MISSING, set in the environment or in .release.env (see docs/building.md, \"Release build\")." >&2
    exit 1
  fi
fi

VERSION="1.11.1"
# Fail before the slow signing and notarization when the tap checkout is not there.
if [[ $RELEASE == 1 ]]; then tools/update-tap.sh --check; fi
BUILD="$(git rev-list --count HEAD 2>/dev/null || echo 1)"
APP="build/Dayshade.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"

swiftc -O -swift-version 5 -target arm64-apple-macos15 \
  -o "$APP/Contents/MacOS/Dayshade" Sources/*.swift

cp Resources/yourlogo.svg "$APP/Contents/Resources/"

ICONSET=build/AppIcon.iconset
rm -rf "$ICONSET" && mkdir -p "$ICONSET"
for s in 16 32 128 256 512; do
  sips -z $s $s Resources/icon-1024.png --out "$ICONSET/icon_${s}x${s}.png" >/dev/null
  sips -z $((s*2)) $((s*2)) Resources/icon-1024.png --out "$ICONSET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"
rm -rf "$ICONSET"

cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>Dayshade</string>
  <key>CFBundleDisplayName</key><string>Dayshade</string>
  <key>CFBundleIdentifier</key><string>io.github.coachsteff.dayshade</string>
  <key>CFBundleExecutable</key><string>Dayshade</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$VERSION</string>
  <key>CFBundleVersion</key><string>$BUILD</string>
  <key>NSHumanReadableCopyright</key><string>© 2026 Steff Vanhaverbeke. Free software under the GNU AGPL v3 or later.</string>
  <key>LSMinimumSystemVersion</key><string>15.0</string>
  <key>LSUIElement</key><true/>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSLocationUsageDescription</key><string>Dayshade uses your approximate location to match the colours to sunrise and sunset where you are.</string>
  <key>NSLocationWhenInUseUsageDescription</key><string>Dayshade uses your approximate location to match the colours to sunrise and sunset where you are.</string>
</dict>
</plist>
PLIST

if [[ $RELEASE == 1 ]]; then
  codesign --force --options runtime --timestamp \
    --entitlements Resources/Dayshade.entitlements \
    --sign "$SIGN_IDENTITY" "$APP"
  codesign --verify --deep --strict --verbose=2 "$APP"
  ZIP="build/Dayshade-$VERSION.zip"
  rm -f "$ZIP"
  ditto -c -k --keepParent "$APP" "$ZIP"
  xcrun notarytool submit "$ZIP" --keychain-profile "$NOTARY_PROFILE" --wait
  xcrun stapler staple "$APP"
  xcrun stapler validate "$APP"
  # Zip again so the download carries the stapled ticket and opens offline.
  rm -f "$ZIP"
  ditto -c -k --keepParent "$APP" "$ZIP"
  spctl --assess --type execute -vv "$APP"

  # The download most people get: a disk image with Dayshade and a shortcut to Applications to drag it onto.
  DMG="build/Dayshade-$VERSION.dmg"
  STAGE=build/dmg
  rm -rf "$STAGE" "$DMG"
  mkdir -p "$STAGE"
  ditto "$APP" "$STAGE/Dayshade.app"
  ln -s /Applications "$STAGE/Applications"
  diskutil image create from --format UDZO --volumeName "Dayshade" "$STAGE" "$DMG" >/dev/null
  rm -rf "$STAGE"
  codesign --force --timestamp --sign "$SIGN_IDENTITY" "$DMG"
  xcrun notarytool submit "$DMG" --keychain-profile "$NOTARY_PROFILE" --wait
  xcrun stapler staple "$DMG"
  xcrun stapler validate "$DMG"
  spctl --assess --type open --context context:primary-signature -vv "$DMG"
  # Record the release in the Homebrew tap; a failure here fails the release.
  tools/update-tap.sh "$VERSION" "$DMG"
  echo "Built, notarized and stapled $APP; release files $DMG and $ZIP"
else
  codesign --force --sign - "$APP"
  echo "Built $APP"
fi

if [[ $INSTALL == 1 ]]; then
  mkdir -p ~/Applications
  pkill -x "Dayshade" || true
  # The app used to be called THOC Wall; take the old copy out so only one runs.
  pkill -x "THOC Wall" || true
  rm -rf ~/Applications/"THOC Wall.app"
  rm -rf ~/Applications/"Dayshade.app"
  cp -R "$APP" ~/Applications/
  open ~/Applications/"Dayshade.app"
  echo "Installed to ~/Applications and launched"
fi
