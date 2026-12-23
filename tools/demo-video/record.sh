#!/bin/bash
# record.sh <scene a to i> <take name>: records the running app at Retina, 60 fps, into $WORK/takes, while
# scenes/<scene>.mouse drives the pointer over VNC (boot.sh keeps the client connected).
. "$(dirname "$0")/common.sh"; set -e
scene=$1; take=$2
case $scene in
  a) secs=36; state=before;  open="-presenting NO";;                                   # shots 1 to 3
  b) secs=32; state=before;  open="-presenting YES -openSettings YES -settingsPane logos";;  # shot 4
  c) secs=98; state=colours; open="-presenting YES -openSettings YES -settingsPane colors";; # shot 5
  d) secs=28; state=brand;   open="-presenting YES";;                                   # shot 6
  e) secs=72; state=ocean;   open="-presenting YES";;                                   # shot 5, alternative
  f) secs=38; state=hidden;  open="-presenting NO";;                                    # v2 shots A to C
  g) secs=34; state=yours;   open="-presenting YES -openSettings YES -settingsPane logos";;  # v2 shot D
  h) secs=98; state=two;     open="-presenting YES -openSettings YES -settingsPane colors";; # v2 shot E
  i) secs=24; state=twobrand; open="-presenting YES";;                                  # v2 shot F
esac
case $scene in b|c|g) prep="$HERE/scenes/settings.prep";; h) prep="$HERE/scenes/h.prep";; *) prep=;; esac
case $scene in a|b|f|g) START="${START:-1100 640}";; *) START="${START:-1919 640}";; esac
g put "$HERE/guest-config.sh"
g run "for p in \$(pgrep -x Dayshade) \$(pgrep -x Stage); do kill \$p; done; sleep 1; zsh /tmp/guest-config.sh $state
  echo version \$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' /Applications/Dayshade.app/Contents/Info.plist)
  open -a Dayshade --args $open; sleep 6"
if [ -n "$prep" ]; then lines=(); while IFS= read -r l; do lines+=("$l"); done < <(grep -v '^#' "$prep" | grep .); "$HERE/v.sh" "${lines[@]}"; fi
"$HERE/v.sh" "move $START .3" "wait .5"
g run "rm -f /tmp/rec.log /tmp/$take.mov
  open -n -g --stdout /tmp/rec.log --stderr /tmp/rec.log /Applications/Stage.app --args rec /tmp/$take.mov $secs 60 ${MBPS:-150}
  for i in \$(seq 40); do grep -q -e first -e ERR /tmp/rec.log && break; sleep .25; done; cat /tmp/rec.log; perl -MTime::HiRes=time -e 'printf \"guest %.3f\n\", time'" | tee "$WORK/takes/$take.log"
echo "host $(perl -MTime::HiRes=time -e 'printf "%.3f", time') mouse starts" >> "$WORK/takes/$take.log"
grep -v '^#' "$HERE/scenes/$scene.mouse" | grep . > "$WORK/tmp.mouse"; n0=$(wc -l < "$WORK/vnc.log")
lines=(); while IFS= read -r l; do lines+=("$l"); done < "$WORK/tmp.mouse"; "$HERE/v.sh" "${lines[@]}"
tail -n +$((n0+1)) "$WORK/vnc.log" >> "$WORK/takes/$take.log"
g run "for i in \$(seq 240); do grep -q -e done -e ERR -e error /tmp/rec.log && break; sleep .5; done; cat /tmp/rec.log" | tee -a "$WORK/takes/$take.log"
g get "/tmp/$take.mov" "$WORK/takes/$take.mov"
ffprobe -v error -select_streams v -show_entries stream=codec_name,width,height,nb_frames,duration -of csv "$WORK/takes/$take.mov"
