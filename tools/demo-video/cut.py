#!/usr/bin/env python3
"""cut.py <cut.json> <out folder>: the draft cut, without titles, from the takes in $WORK/takes.

cut.json is a list of shots: {"shot": 1, "take": "A1", "in": 2.0, "out": 9.5, "speed": 1}. speed > 1 plays that
stretch faster (the whole-day preview). Writes draft.mp4 (1920x1080, 60 fps, h264, no audio), shots.json with
the boundaries (film second, take, take second) and sheet.png, one frame per second of the draft."""
import json, os, subprocess, sys

spec, out = json.load(open(sys.argv[1])), sys.argv[2]
takes = os.path.join(os.environ.get('WORK', '/tmp/dayshade-demo'), 'takes')
os.makedirs(out, exist_ok=True)
inputs, parts, rows, t = [], [], [], 0.0
for i, s in enumerate(spec):
    speed = s.get('speed', 1)
    inputs += ['-i', os.path.join(takes, s['take'] + '.mov')]
    parts.append(f"[{i}:v]trim={s['in']}:{s['out']},setpts=(PTS-STARTPTS)/{speed},fps=60,"
                 f"scale=1920:1080:flags=lanczos,setsar=1[v{i}]")
    length = (s['out'] - s['in']) / speed
    rows.append({'shot': s['shot'], 'film_start': round(t, 3), 'film_end': round(t + length, 3), 'take': s['take'],
                 'take_start': s['in'], 'take_end': s['out'], 'speed': speed, 'note': s.get('note', '')})
    t += length
graph = ';'.join(parts) + ';' + ''.join(f'[v{i}]' for i in range(len(spec))) + f'concat=n={len(spec)}[v]'
draft = os.path.join(out, 'draft.mp4')
subprocess.run(['ffmpeg', '-v', 'error', '-y', *inputs, '-filter_complex', graph, '-map', '[v]', '-an', '-c:v', 'libx264',
                '-crf', '16', '-preset', 'slow', '-pix_fmt', 'yuv420p', '-colorspace', 'bt709', '-color_primaries', 'bt709',
                '-color_trc', 'bt709', '-movflags', '+faststart', draft], check=True)
json.dump({'draft': 'draft.mp4', 'fps': 60, 'duration': round(t, 3), 'shots': rows}, open(os.path.join(out, 'shots.json'), 'w'), indent=1)
subprocess.run([os.path.join(os.path.dirname(os.path.abspath(__file__)), 'sheet.sh'), draft, os.path.join(out, 'sheet.png'), '1', '6', '480'], check=True)
print(f'{draft}: {t:.2f} s, {len(rows)} shots')
