#!/usr/bin/env bash
mkdir -p data
printf '{' > data/videos.json
first=1
for f in static/videos/*.mp4; do
  [ -e "$f" ] || continue
  name=$(basename "$f")
  created=$(ffprobe -v quiet -show_entries format_tags=creation_time -of default=nw=1:nk=1 "$f" | cut -dT -f1)
  [ -z "$created" ] && created=$(date -r "$f" +%Y-%m-%d)
  [ $first -eq 0 ] && printf ',' >> data/videos.json
  printf '"%s":"%s"' "$name" "$created" >> data/videos.json
  first=0
done
printf '}\n' >> data/videos.json
