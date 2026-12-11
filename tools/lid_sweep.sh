#!/bin/bash
# Swings the lid from 0 to 135 degrees and reports, for each pair in tools/lid_clash.scad, the angles where it touches.
# usage: tools/lid_sweep.sh [extra openscad -D args]   e.g. tools/lid_sweep.sh -D seam_cap_end=31 -D seam_chamfer=0
cd "$(dirname "$0")/.." || exit 1
out=$(mktemp -d); trap 'rm -rf "$out"' EXIT
angles="0 15 30 45 60 75 90 100 105 108 109 109.5 110 112 114 115 116 116.5 117 117.5 118 120 125 130 135"
for pair in seam ears; do for a in $angles; do echo "$pair $a"; done; done |
  xargs -P "$(nproc)" -L1 sh -c 'n="$0/$1_$2"; openscad -o "$n.stl" -D "pair=\"$1\"" -D open_angle=$2 '"$*"' tools/lid_clash.scad > "$n.log" 2>&1
    if [ -s "$n.stl" ]; then echo "$1 $2 touch"; elif grep -q "top level object is empty" "$n.log"; then echo "$1 $2 clear"; else echo "$1 $2 ERROR"; fi' "$out" |
  sort -k1,1 -k2,2g | awk '{ r[$1] = r[$1] sprintf(" %s:%s", $2, $3 == "clear" ? "." : $3 == "touch" ? "X" : "?") } END { for (p in r) print p r[p] }'
