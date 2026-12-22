# Testing in a clean macOS 15 virtual machine

Used for first-open, Homebrew and demo-recording checks on a Mac that never had Dayshade
(B-022, B-055, B-057, B-066). The virtual machines run with [Tart](https://tart.run).

## Setup on the build Mac

- Tart: `brew install openai/tools/tart`.
- Always `export TART_HOME="/Volumes/Small Beast SSD/tart-vms"` (the internal drive is too small).
- Base image `ghcr.io/cirruslabs/macos-sequoia-vanilla:latest` (about 28 GB), kept between tests.

## One test run

1. **Take the shared lock first.** `/tmp/tart-vm.lock` is shared by every project on this Mac that
   runs Tart (Dayshade and Agentshade), so two virtual machines never run at once:
   ```bash
   until mkdir /tmp/tart-vm.lock 2>/dev/null; do sleep 15; done
   echo "dayshade <item> $(date -Iseconds)" > /tmp/tart-vm.lock/owner
   ```
   Release it (`rm -rf /tmp/tart-vm.lock`) in every exit path. The older `/tmp/dayshade-tart.lock`
   is no longer used on its own; take `/tmp/tart-vm.lock` instead.
2. **Clone, then give the clone its own network address:**
   ```bash
   tart clone ghcr.io/cirruslabs/macos-sequoia-vanilla:latest <name>
   tart set <name> --random-mac
   ```
   Without `--random-mac`, two clones of the same image can get the same IP address, and SSH
   commands land in the other machine (seen 22 Dec 2026).
3. `tart run <name> --no-graphics &` (or with graphics when the screen is needed), then
   `ssh admin@$(tart ip <name>)` with password `admin` (`sshpass`; retry once on
   "Too many authentication failures").
4. In the guest, before any first-open test: `sudo spctl --global-enable` (the image ships with
   Gatekeeper off) and check `spctl --status` says "assessments enabled".
5. Drive the guest over SSH where possible. For clicks, drive the Tart window from the host
   (CGEvent); capture only that window (`screencapture -l <windowid>`), never the host screen.
6. `tart stop <name>`, `tart delete <name>`, keep the base image, release the lock.

Results go in `docs/launch/` (example: `vm-retest-v1.11.0.md`).
