# AGENTS.md

Pointers only; the substance lives in the documents below.

- What the app is, how to build, install and use it: [README.md](README.md)
- How the code fits together: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- What changed per version: [CHANGELOG.md](CHANGELOG.md)
- Build and install: `./build.sh` (add `install` to copy to ~/Applications and launch)
- Signed and notarized build: `./build.sh release`, described in the README under "Release build"
- Website: `tools/deploy-website.sh` after every release and every change in `website/`
- Tests: `./test.sh`, described in the README
- Badges and website pills: `swift tools/badges.swift` after a version bump or badge change; `./test.sh` checks them
- Press kit (`website/press/`): `tools/press-kit.sh` rebuilds the zip after `tools/badges.swift` or a change to the page; `./test.sh` checks it
- Clean macOS 15 test machine (Tart, shared lock, random MAC): [docs/testing/vm.md](docs/testing/vm.md)
- Visual checks without screen recording: `--render` and `-snapshotSettings`, both in the README
- Changes ship as releases: BACKLOG.md, CHANGELOG.md, the release skill.
- Brand, licences and what may be copied: [TRADEMARKS.md](TRADEMARKS.md), [CONTRIBUTING.md](CONTRIBUTING.md)
