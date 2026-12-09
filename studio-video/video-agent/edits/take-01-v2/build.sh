#!/usr/bin/env bash
# v2 verticale 9:16 pour TikTok, construite à partir du master v1 : accroche « LICENCIÉ » en ouverture, puis la vidéo entière.
set -euo pipefail
SRC=work/master.mp4
ffmpeg -y -i $SRC -i work/header.png -filter_complex "
[0:v]split=2[va][vb];[0:a]asplit=2[aa][ab];
[va]trim=44.62:46.5,setpts=PTS-STARTPTS[hv];[aa]atrim=44.62:46.5,asetpts=PTS-STARTPTS,afade=t=out:st=1.7:d=0.18[ha];
[vb]trim=0:71.4,setpts=PTS-STARTPTS[mv];[ab]atrim=0:71.4,asetpts=PTS-STARTPTS[ma];
[hv][ha][mv][ma]concat=n=2:v=1:a=1[cv][ca];
[cv]split=2[c1][c2];
[c1]scale=-2:1920,crop=1080:1920,boxblur=40:2,eq=brightness=-0.22:saturation=0.8[bg];
[c2]scale=1242:-2,crop=1080:ih[fg];
[bg][fg]overlay=0:610[l];[l][1:v]overlay=0:0,format=yuv420p[vout];
[ca]loudnorm=I=-14:TP=-1:LRA=11[aout]" \
 -map "[vout]" -map "[aout]" -r 30 -c:v libx264 -preset medium -crf 21 -maxrate 8M -bufsize 16M -pix_fmt yuv420p -c:a aac -b:a 192k -ar 48000 -movflags +faststart output/montage-v2-tiktok.mp4
