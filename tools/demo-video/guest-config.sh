#!/bin/zsh
# guest-config.sh <state>: runs in the VM with Dayshade closed and writes the settings the scene starts from,
# in the shape Settings itself stores them. Logos are copied into the app's logo folder, as Add Logo… does.
#   before   Northwind Learning on, centred; Studio Lumen added but off; the theme's Day cycle (scenes a, b)
#   colours  as after scene b: both logos placed; Day cycle; the brand scheme not yet imported (scene c)
#   brand    Northwind Learning only, centred, its imported colours kept all day (scene d)
#   ocean    Northwind Learning only, centred, the Ocean theme's Day cycle (scene e, an alternative for shot 5)
# Version 2 of the film (after Steff's review): the neutral Your Logo is the first logo, Northwind Learning is
# added in the film, Studio Lumen is gone.
#   hidden   Your Logo only, with Show Logos and Bars off, so the cluttered desktop shows no logo (scene f)
#   yours    Your Logo only (scene g: Add Logo... Northwind Learning, place it)
#   two      Your Logo and Northwind Learning placed as at the end of scene g, Day cycle (scene h: colours)
#   twobrand the same with the imported Northwind scheme kept all day (scene i: closing desktop)
state=${1:-before}
L="$HOME/Library/Application Support/Dayshade/Logos"; mkdir -p "$L"
cp ~/demo/northwind-learning.svg "$L/northwind-learning.svg"; cp ~/demo/studio-lumen.svg "$L/studio-lumen.svg"
logo() { # name file x y w h enabled
  printf '{"id":"%s","name":"%s","path":"%s","rect":{"x":%s,"y":%s,"w":%s,"h":%s},"opacity":0.92,"tint":"original","tintHex":"FFFFFF","shadow":true,"scope":"all","enabled":%s}' \
    "$(uuidgen)" "$1" "$L/$2" "$3" "$4" "$5" "$6" "$7"; }
c() { awk "BEGIN{print $1/24}"; }; r() { awk "BEGIN{print $1/16}"; }
nw_centre=$(logo "Northwind Learning" northwind-learning.svg $(c 8) $(r 7) $(c 8) $(r 2) true)
yours=$(printf '{"id":"%s","name":"Your Logo","path":"builtin:yourlogo","rect":{"x":%s,"y":%s,"w":%s,"h":%s},"opacity":0.92,"tint":"original","tintHex":"FFFFFF","shadow":true,"scope":"all","enabled":true}' "$(uuidgen)" $(c 9) $(r 6) $(c 6) $(r 4))
nw_placed=$(logo "Northwind Learning" northwind-learning.svg $(c 1) $(r 13) $(c 4) $(r 2) true)  # where scene g drags it
case $state in
  before) logos="[$nw_centre,$(logo "Studio Lumen" studio-lumen.svg $(c 16) $(r 11) $(c 6) $(r 2) false)]"; extra='"theme":"classic","scheme":"cycle"';;
  colours) logos="[$(logo "Northwind Learning" northwind-learning.svg $(c 2) $(r 12) $(c 8) $(r 2) true),$(logo "Studio Lumen" studio-lumen.svg $(c 16) $(r 2) $(c 6) $(r 2) true)]"; extra='"theme":"classic","scheme":"cycle"';;
  brand) logos="[$nw_centre]"
    extra='"theme":"classic","scheme":"northwind","schemes":[{"id":"northwind","name":"Northwind Learning","colors":["123E66","1F6F8F","38B6C0","1A5480","1D6088","2E9AAB","0E2E4E","185A80","45C4CC"],"builtin":false}]';;
  ocean) logos="[$nw_centre]"; extra='"theme":"ocean","scheme":"cycle"';;
  hidden) logos="[$yours]"; extra='"theme":"classic","scheme":"cycle","overlaysHidden":true';;
  yours) logos="[$yours]"; extra='"theme":"classic","scheme":"cycle"';;
  two) logos="[$yours,$nw_placed]"; extra='"theme":"classic","scheme":"cycle"';;
  twobrand) logos="[$yours,$nw_placed]"
    extra='"theme":"classic","scheme":"northwind","schemes":[{"id":"northwind","name":"Northwind Learning","colors":["123E66","1F6F8F","38B6C0","1A5480","1D6088","2E9AAB","0E2E4E","185A80","45C4CC"],"builtin":false}]';;
esac
json='{"appearance":"auto",'$extra',"logos":'$logos',"locationMode":"manual","place":"Lisbon, Portugal","latitude":38.72,"longitude":-9.14,"checkForUpdates":false,"showMenuIcon":true,"schemaVersion":1}'
defaults delete io.github.coachsteff.dayshade 2>/dev/null
defaults write io.github.coachsteff.dayshade settings.v1 -data "$(printf %s "$json" | xxd -p | tr -d '\n')"
echo "config $state written"
