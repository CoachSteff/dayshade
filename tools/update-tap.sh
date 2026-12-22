#!/bin/bash
# Puts a release's version and DMG checksum into the Homebrew tap's cask and commits it there.
#   tools/update-tap.sh --check                 only checks that the tap checkout is usable
#   tools/update-tap.sh <version> <dmg file>    rewrites Casks/dayshade.rb and commits it in the tap
# The tap is the checkout of CoachSteff/homebrew-tap next to this repository (../homebrew-tap);
# DAYSHADE_TAP_DIR overrides that. It never pushes: publishing the tap is a separate, deliberate step.
set -euo pipefail
cd "$(dirname "$0")/.."

TAP="${DAYSHADE_TAP_DIR:-../homebrew-tap}"
CASK="$TAP/Casks/dayshade.rb"
fail() { echo "update-tap: $*" >&2; exit 1; }

[[ -d $TAP/.git || -f $TAP/.git ]] || fail "no tap checkout at $TAP (clone CoachSteff/homebrew-tap there, or set DAYSHADE_TAP_DIR)"
[[ -f $CASK ]] || fail "$CASK is missing"
if [[ ${1:-} == "--check" ]]; then exit 0; fi

VERSION="${1:-}"; DMG="${2:-}"
[[ $VERSION =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "usage: update-tap.sh <version> <dmg file> | --check"
[[ -f $DMG ]] || fail "$DMG not found"

SHA="$(shasum -a 256 "$DMG" | awk '{print $1}')"
sed -E -i '' \
  -e "s/^( *version )\"[^\"]*\"$/\1\"$VERSION\"/" \
  -e "s/^( *sha256 )\"[^\"]*\"$/\1\"$SHA\"/" "$CASK"
# `brew uninstall` must quit a running Dayshade, else it survives its own removal. Stanza order: after app, before zap.
QUIT='  uninstall quit: "io.github.coachsteff.dayshade"'
if ! grep -qxF "$QUIT" "$CASK"; then
  QUIT="$QUIT" awk '{ print } /^  app / { print ""; print ENVIRON["QUIT"] }' "$CASK" > "$CASK.tmp"
  cat "$CASK.tmp" > "$CASK" && rm "$CASK.tmp"
fi
grep -qxF "$QUIT" "$CASK" || fail "uninstall quit line not added to $CASK"
grep -q "^  version \"$VERSION\"$" "$CASK" || fail "version line not updated in $CASK"
grep -q "^  sha256 \"$SHA\"$" "$CASK" || fail "sha256 line not updated in $CASK"

git -C "$TAP" add Casks/dayshade.rb
if git -C "$TAP" diff --cached --quiet; then
  echo "Tap already has Dayshade $VERSION; nothing to commit"
else
  git -C "$TAP" commit -q -m "dayshade $VERSION" -- Casks/dayshade.rb
  echo "Tap updated to Dayshade $VERSION ($SHA) and committed in $TAP; not pushed"
fi
