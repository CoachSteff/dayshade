#!/bin/bash
# desk.sh: makes the dummy desktop (made-up file names, generated pictures, empty documents) as $WORK/desk.tgz.
. "$(dirname "$0")/common.sh"; set -e
D="$WORK/desk"; rm -rf "$D"; mkdir -p "$D"; cd "$D"
for f in "Agenda.pdf" "Budget (old).xlsx" "Budget NEW new.xlsx" "Download (1).zip" "Download.zip" "Final v7 REALLY final.docx" \
  "Final v7 copy.docx" "Final v8.docx" "Manual printer.pdf" "Notes from Tuesday.docx" "Numbers do not touch.xlsx" "Scan 004.pdf" \
  "Slides draft 3 fixed.pptx" "Slides draft 3.pptx" "Team lunch ideas.txt" "To do (real).txt" "To do.txt" "untitled 2.txt" "untitled.txt"; do
  echo "dummy file" > "$f"; done
for d in "New folder" "New folder (3)" "Old stuff" "Screenshots" "Sort this later" "temp" "temp 2"; do mkdir "$d"; : > "$d/x.txt"; done
pic() { ffmpeg -v error -y -f lavfi -i "$2" -frames:v 1 "$1"; }
i=0; for day in 11 12 13 14 15 16; do i=$((i+1)); pic "Screenshot 2026-12-$day at 09.1$i.0$i.png" "gradients=s=900x560:c0=0x2b3a55:c1=0x$((40+i*9))6070:seed=$i"; done
pic "IMG_2041.jpg" "gradients=s=900x700:c0=0x6a8caf:c1=0xe8c07d:seed=7"
pic "IMG_2042.jpg" "gradients=s=900x700:c0=0x335c46:c1=0xa7c957:seed=8"
pic "cat.jpg" "gradients=s=900x700:c0=0x8d6e63:c1=0xf2d0a4:seed=9"
pic "banner test.png" "gradients=s=1200x400:c0=0xd1495b:c1=0x00798c:seed=10"
pic "sketch 4.png" "mandelbrot=s=900x700"
COPYFILE_DISABLE=1 tar czf "$WORK/desk.tgz" -C "$D" .; ls "$D" | wc -l
