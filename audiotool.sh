#!/bin/sh
# Small ffmpeg wrappers. Needs ffmpeg on PATH.
#   audiotool.sh trim in.mp3 START END out.mp3     (times like 00:01:30 or 90)
#   audiotool.sh mp3 in.wav out.mp3 [KBPS]         (default 192)
#   audiotool.sh join out.mp3 a.mp3 b.mp3 ...
set -eu
cmd=${1:-}; [ $# -gt 0 ] && shift
case "$cmd" in
  trim) [ $# -eq 4 ] || { echo "usage: trim in start end out"; exit 1; }
        ffmpeg -hide_banner -y -ss "$2" -to "$3" -i "$1" -c:a libmp3lame -q:a 2 "$4" ;;
  mp3)  [ $# -ge 2 ] || { echo "usage: mp3 in out [kbps]"; exit 1; }
        ffmpeg -hide_banner -y -i "$1" -vn -c:a libmp3lame -b:a "${3:-192}k" "$2" ;;
  join) [ $# -ge 3 ] || { echo "usage: join out in1 in2 ..."; exit 1; }
        out=$1; shift; set -- "$@"
        args=""; n=0; filt=""
        for f in "$@"; do args="$args -i $f"; filt="$filt[$n:a]"; n=$((n+1)); done
        # shellcheck disable=SC2086
        ffmpeg -hide_banner -y $args -filter_complex "${filt}concat=n=$n:v=0:a=1[a]" -map "[a]" -c:a libmp3lame -q:a 2 "$out" ;;
  *) echo "usage: audiotool.sh trim|mp3|join ..."; exit 1 ;;
esac
