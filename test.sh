#!/bin/bash
# Builds the app's sources (without main.swift) together with Tests/*.swift and runs them.
# Then checks that the badges in README.md and on the website, and the version on the press page, match
# tools/badges.swift, and that the press kit zip matches the press page.
# Finally exercises tools/update-tap.sh against a throwaway tap.
# Exits non-zero when any check fails.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build
SOURCES=$(ls Sources/*.swift | grep -v '/main.swift$')
swiftc -swift-version 5 -target arm64-apple-macos15 -o build/DayshadeTests $SOURCES Tests/*.swift
build/DayshadeTests
swift tools/badges.swift --check
tools/press-kit.sh --check
# The tap update the release runs: rewrites version and sha256 and adds the uninstall quit line in a
# throwaway tap, commits, never needs a remote.
TAPTEST="$(mktemp -d)"
trap 'rm -rf "$TAPTEST"' EXIT

mkdir -p "$TAPTEST/tap/Casks"
printf 'cask "dayshade" do\n  version "0.0.1"\n  sha256 "0000"\n\n  app "Dayshade.app"\nend\n' > "$TAPTEST/tap/Casks/dayshade.rb"
git -C "$TAPTEST/tap" init -q && git -C "$TAPTEST/tap" add -A \
  && git -C "$TAPTEST/tap" -c user.name=t -c user.email=t@example.com commit -q -m init
printf 'dmg' > "$TAPTEST/x.dmg"
export DAYSHADE_TAP_DIR="$TAPTEST/tap"
tools/update-tap.sh 9.9.9 "$TAPTEST/x.dmg" >/dev/null
git -C "$TAPTEST/tap" -c user.name=t -c user.email=t@example.com log -1 --format=%s | grep -qx "dayshade 9.9.9"
grep -q "sha256 \"$(shasum -a 256 "$TAPTEST/x.dmg" | awk '{print $1}')\"" "$TAPTEST/tap/Casks/dayshade.rb"
BUNDLE_ID="$(sed -n 's/.*<key>CFBundleIdentifier<\/key><string>\(.*\)<\/string>.*/\1/p' build.sh)"
grep -qxF "  uninstall quit: \"$BUNDLE_ID\"" "$TAPTEST/tap/Casks/dayshade.rb" \
  || { echo "tap update check failed: the cask does not quit $BUNDLE_ID on uninstall"; exit 1; }
tools/update-tap.sh 9.9.9 "$TAPTEST/x.dmg" >/dev/null
[[ $(grep -c "uninstall quit:" "$TAPTEST/tap/Casks/dayshade.rb") == 1 ]] \
  || { echo "tap update check failed: uninstall quit written twice"; exit 1; }
DAYSHADE_TAP_DIR="$TAPTEST/missing" tools/update-tap.sh --check 2>/dev/null && { echo "update-tap should fail without a tap"; exit 1; }
echo "tap update check passed"
