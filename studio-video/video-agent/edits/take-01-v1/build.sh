#!/usr/bin/env bash
# Assemble la v1 (voir NOTES.md). À lancer depuis ce dossier, après titles/render.mjs.
set -euo pipefail
SRC=../../takes/take-01.mov; END=71.4
W="between(t,54.2,54.27)+between(t,55.57,55.64)+between(t,56.57,56.64)+between(t,57.37,57.44)+between(t,58.17,58.24)+between(t,58.9,58.97)+between(t,59.67,59.74)"
BOOM="aevalsrc='0.9*sin(2*PI*(62-30*t)*t)*exp(-3.5*t)':s=48000:c=stereo"
mkdir -p output
ffmpeg -y -i $SRC \
 -itsoffset 2.2 -framerate 30 -i titles/t1/%04d.png -itsoffset 19.84 -framerate 30 -i titles/t2/%04d.png \
 -itsoffset 44.63 -framerate 30 -i titles/t3/%04d.png -itsoffset 61.27 -framerate 30 -i titles/t4/%04d.png \
 -f lavfi -t 1.2 -i "$BOOM" -f lavfi -t 1.2 -i "$BOOM" \
 -filter_complex "
[0:v]trim=0:$END,setpts=PTS-STARTPTS,fps=30,scale=1920:1080,format=yuv420p,split=3[v][b][s];
[b]crop=1220:560:700:0,boxblur=28:3[bl];
[v][bl]overlay=700:0:enable='between(t,44.5,45.9)'[v1];
[s]crop=w=1824:h=1026:x='48+40*sin(t*47)':y='27+24*cos(t*53)',scale=1920:1080[sh];
[v1][sh]overlay=0:0:enable='between(t,56.8,58.6)'[v2];
[v2]eq=contrast=1.08:saturation=1.12,curves=r='0/0 0.25/0.22 0.75/0.8 1/1':g='0/0 0.5/0.5 1/0.98':b='0/0.05 0.25/0.28 0.75/0.7 1/0.92',vignette=PI/5[g];
[g]colorchannelmixer=rr=0.9:rg=0.3:rb=0.1:gr=0.12:gg=0.12:gb=0.05:br=0.1:bg=0.08:bb=0.08:enable='between(t,44.63,44.93)+between(t,54.2,54.45)'[r];
[r]eq=brightness=0.55:enable='$W'[f];
[f][1:v]overlay=0:0:eof_action=pass:enable='between(t,2.2,5.1)'[o1];
[o1][2:v]overlay=0:0:eof_action=pass:enable='between(t,19.84,22.94)'[o2];
[o2][3:v]overlay=0:0:eof_action=pass:enable='between(t,44.63,46.53)'[o3];
[o3][4:v]overlay=0:0:eof_action=pass:enable='between(t,61.27,64.27)'[o4];
[o4]noise=alls=7:allf=t+u,fade=t=out:st=70.8:d=0.6,format=yuv420p[vout];
[0:a]atrim=0:$END,asetpts=PTS-STARTPTS,aresample=48000,afade=t=out:st=70.6:d=0.8[a0];
[5:a]adelay=44630|44630[a1];[6:a]adelay=54200|54200[a2];
[a0][a1][a2]amix=inputs=3:normalize=0:duration=first,loudnorm=I=-14:TP=-1:LRA=11[aout]" \
 -map "[vout]" -map "[aout]" -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -c:a aac -b:a 192k -ar 48000 -movflags +faststart output/montage-v1.mp4
ffmpeg -y -i output/montage-v1.mp4 -c:v libx264 -preset slow -crf 23 -maxrate 6M -bufsize 12M -pix_fmt yuv420p -c:a copy -movflags +faststart output/montage-v1-partage.mp4
