#!/bin/bash
# Publishes website/ to dayshade.coachsteff.live and checks the result. Run it after every release
# (the release pill must show the new version) and after any change in website/.
#   tools/deploy-website.sh            deploy and verify
#   tools/deploy-website.sh --check    verify only: live equals website/ and shows the version in build.sh
# Needs SSH access to the host alias in DAYSHADE_WEB_TARGET's default (set up per Mac in ~/.ssh/config).
set -euo pipefail
cd "$(dirname "$0")/.."

TARGET="${DAYSHADE_WEB_TARGET:-hostinger-web:/var/www/sites/dayshade.coachsteff.live/public/}"
URL="${DAYSHADE_WEB_URL:-https://dayshade.coachsteff.live/}"
VERSION="$(sed -n 's/^VERSION="\(.*\)"/\1/p' build.sh)"

swift tools/badges.swift --check

if [[ "${1:-}" != "--check" ]]; then
  rsync -rt --delete --exclude='.DS_Store' website/ "$TARGET"
fi

DIFF="$(rsync -rcn --delete --itemize-changes --exclude='.DS_Store' website/ "$TARGET")"
if [[ -n "$DIFF" ]]; then echo "Live site differs from website/:"; echo "$DIFF"; exit 1; fi

PAGE="$(curl -fsS "$URL")"
grep -q "v$VERSION" <<<"$PAGE" || { echo "Live page does not show v$VERSION"; exit 1; }
grep -q 'releases/latest/download/Dayshade.dmg' <<<"$PAGE" || { echo "Live page has no download link"; exit 1; }
echo "Website live and in step: $URL shows v$VERSION and the download link"
