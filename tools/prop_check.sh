#!/bin/bash
# Runs the prop rod's clash table (tools/prop_clash.scad) and its positive controls; prints each failure and a total.
#   clear: nothing shared; touch: faces meeting (under 0.5 mm3); hit: a real overlap (the controls, the snap lips)
# usage: tools/prop_check.sh [extra openscad -D args]
#   e.g. tools/prop_check.sh -D 'mount="fence"'                        (mounted house, lid on the left)
#        tools/prop_check.sh -D 'mount="fence"' -D 'mount_side="left"'  (lid on the right: everything mirrored)
cd "$(dirname "$0")/.." || exit 1
out=$(mktemp -d); trap 'rm -rf "$out"' EXIT
extra="-D ridge_beam=true -D door_tunnel=true $*"
table() {
  # obj obs a t expect [-D overrides]
  local o b
  # closed, stowed
  for o in rod socket screws bracket clip; do for b in house windows lid foam fixed beam stud hatch tunnel cushion; do
    e=clear; [[ $o == bracket && $b == house ]] && e=touch; [[ $o == clip && $b == windows ]] && e=touch
    [[ ( $o == socket || $o == screws ) && $b == lid ]] && continue
    echo "$o $b 0 -1 $e"; done; done
  echo "rod bracket 0 -1 clear"; echo "rod clip 0 -1 clear"; echo "rod socket 0 -1 clear"; echo "rod screws 0 -1 clear"
  echo "socket lid 0 -1 touch"
  # propped at prop_angle
  for o in rod socket screws; do for b in house windows lid foam fixed beam stud hatch tunnel cushion bracket clip; do
    [[ ( $o == socket || $o == screws ) && $b == lid ]] && continue
    echo "$o $b 100 -1 clear"; done; done
  echo "rod socket 100 -1 clear"; echo "rod screws 100 -1 clear"; echo "socket lid 100 -1 touch"
  # the lid swinging with the bar stowed
  for a in 20 60 95 109.5 117.5; do
    for b in lid foam socket screws; do echo "rod $b $a -1 clear"; done
    for o in socket screws; do for b in house fixed beam stud; do echo "$o $b $a -1 clear"; done; done
    echo "clip lid $a -1 clear"
  done
  # the bar's swing, lid held at prop_angle and at 109.5 (a house built before 2026-12-10 stops there)
  for a in 100 109.5; do for b in house windows lid foam fixed beam stud bracket socket screws; do echo "sweep $b $a -1 clear"; done
    echo "sweep clip $a -1 hit"; done
  # the last 14 degrees into the socket
  for d in 14 12 10 8 6 4 2; do echo "rod socket 100 -2 clear -D tdel=$d"; done
  # the head is caught: 0.25 mm of play, then the lip (pulled out) or the slot's end (pushed in)
  echo "rod socket 100 -1 clear -D dax=-0.25"; echo "rod socket 100 -1 hit -D dax=-0.8"; echo "rod socket 100 -1 hit -D dax=0.8"
  # the screws' tips stay 1.5 mm inside the lid (here they are under shingles: 3 mm longer is still inside)
  echo "screwx notlid 0 -1 clear -D ex=1.5"; echo "screwx notlid 0 -1 clear -D ex=3"; echo "screwx notlid 0 -1 hit -D ex=6"
  # gaps
  echo "rod house 0 -1 clear -D dv=[-3,0,0]"          # stowed: 3 mm off the wall's middle joint flange
  echo "rod house 0 -1 clear -D dv=[0,0,4]"           # ... and the corbels above
  echo "rod lid 0 -1 clear -D dv=[0,0,15]"            # ... and the closed lid
  echo "rod house 100 -1 clear -D dv=[-1.4,0,1.4]"    # propped: 2 mm off the corbel
  echo "socket house 0 -1 clear -D dv=[0,2.5,0]"      # closed: 2.5 mm off the back rafter
  echo "socket house 0 -1 clear -D dv=[4,0,4]"
  # positive controls
  echo "rod house 100 -1 hit -D dv=[-2.5,0,2.5]"; echo "rod house 0 -1 hit -D dv=[-4,0,0]"; echo "socket house 0 -1 hit -D dv=[0,4,0]"
  echo "bracket house 0 -1 hit -D dv=[-1,0,0]"; echo "clip windows 0 -1 hit -D dv=[-1,0,0]"; echo "clip house 0 -1 hit -D dv=[-4,0,0]"
  echo "socket lid 100 -1 hit -D dv=[1,0,0]"; echo "rod socket 98 -2 hit"; echo "rod clip 0 -1 hit -D dv=[0,0,-1]"
  echo "rod bracket 0 -1 hit -D dpn=0.5"; echo "rod bracket 0 -1 hit -D dpn=-0.5"; echo "rod foam 0 -1 hit -D dv=[-25,0,30]"
  echo "screws house 0 -1 hit -D dv=[0,30,0]"; echo "sweep socket 100 -1 hit -D dv=[0,2,0]"
}
table | xargs -P "$(nproc)" -L1 sh -c '
  o=$0; b=$1; a=$2; t=$3; e=$4; shift 4
  n="'"$out"'/$(echo "$o $b $a $t $*" | tr -c "a-zA-Z0-9.-" _)"
  openscad -o "$n.stl" -D "obj=\"$o\"" -D "obs=\"$b\"" -D a=$a -D t=$t "$@" '"$extra"' tools/prop_clash.scad > "$n.log" 2>&1
  if [ -s "$n.stl" ]; then v=$(python3 -I -c "
import struct,sys
d=open(sys.argv[1],\"rb\").read()
if d[:5]==b\"solid\":
  v=[tuple(map(float,l.split()[1:4])) for l in d.decode().splitlines() if l.strip().startswith(\"vertex\")]
  T=[v[i:i+3] for i in range(0,len(v),3)]
else:
  n=struct.unpack(\"<I\",d[80:84])[0]; T=[[struct.unpack(\"<3f\",d[96+50*i+12*k:108+50*i+12*k]) for k in range(3)] for i in range(n)]
print(round(abs(sum(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]) for a,b,c in T))/6,2))" "$n.stl")
    r=$(python3 -c "print(\"hit\" if $v >= 0.5 else \"touch\")")
  elif grep -q "top level object is empty" "$n.log"; then v=0; r=clear
  else v=-; r=ERROR; fi
  ok=FAIL; [ "$r" = "$e" ] && ok=ok; [ "$e" = touch ] && [ "$r" = clear ] && ok=ok
  echo "$ok $o $b a=$a t=$t $* : $r $v (want $e)"' |
  sort | tee "$out/res" | grep -v "^ok" ; echo "$(grep -c "^ok" "$out/res") ok, $(grep -vc "^ok" "$out/res") failed"
