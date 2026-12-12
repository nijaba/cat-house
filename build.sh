#!/bin/bash
# Export every printable part to stl/ and render the previews in renders/.
# Usage: ./build.sh [stl|png|all]   (default: all)
set -euo pipefail
cd "$(dirname "$0")"
# OpenSCAD: $OPENSCAD, the macOS app, openscad on the PATH or the Linux flatpak (tools/find_tools.py), as an array
# of arguments; the flatpak is also given any folder named here outside the repository
find_openscad() {
  local cmd; cmd="$(python3 -I tools/find_tools.py openscad "$@")" || exit 1
  OS=(); while IFS= read -r a; do OS+=("$a"); done <<< "$cmd"
}
find_openscad
what="${1:-all}"
mkdir -p stl renders

parts=(corner_fl corner_fr corner_bl corner_br roof_fl roof_fr roof_bl roof_br
       ridge_front ridge_back ridge_pair ridge_beam ridge_beam_end ridge_beam_spacer ridge_saddle seam_cap door_surround door_inner_ring tunnel_body tunnel_roof tunnel_ramp tunnel_ramp_roof tunnel_base door_drill_jig roof_drill_jig leg center_leg
       bowtie_key fence_house_cleat fence_post_cleat fence_standoff tree_plate support_bracket landing latch_keeper latch_keeper_mirrored latch_hook latch_hook_mirrored prop_rod prop_socket prop_bracket prop_clip window_retainer hatch_frame hatch_flap)

if [[ "$what" == stl || "$what" == all ]]; then
  jobs_max=$(sysctl -n hw.ncpu 2>/dev/null || nproc 2>/dev/null || echo 4)
  run() { "${OS[@]}" -o "stl/$1.stl" "${@:2}" cat_house.scad >/dev/null 2>"stl/.$1.log" && echo "ok   $1" || echo "FAIL $1 (see stl/.$1.log)"; }
  for p in "${parts[@]}"; do
    while (( $(jobs -r | wc -l) >= jobs_max )); do sleep 1; done
    run "$p" -D "part=\"$p\"" &
  done
  # mount-side (right) corners and roof panels: bolt holes, no windows, short eave (tree or fence)
  for p in corner_fr corner_br roof_fr roof_br door_surround seam_cap tunnel_body; do run "${p}_mount" -D "part=\"$p\"" -D 'mount="fence"' & done
  # entrance tunnel turned away from the mount (for a wall): landing on the free side, its corner module, the tunnel
  for p in corner_fl landing tunnel_body tunnel_roof; do run "${p}_away" -D "part=\"$p\"" -D 'mount="fence"' -D 'door_tunnel=true' -D 'tun_dir="away"' & done
  wait
fi

if [[ "$what" == png || "$what" == all ]]; then
  common=(--colorscheme=Tomorrow)
  "${OS[@]}" -o renders/assembly_front.png --imgsize=1600,1300 --camera=0,0,110,72,0,330,1650 "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/assembly_back.png --imgsize=1600,1300 --camera=0,0,110,55,0,170,1750 "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/assembly_front_gable.png --imgsize=1600,1300 --camera=0,0,120,68,0,8,1750 "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/assembly_fence_mount.png --imgsize=1600,1300 --camera=60,0,60,74,0,42,2200 -D 'mount="fence"' -D 'show_legs=false' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/assembly_tree_mount.png --imgsize=1600,1300 --camera=60,0,60,74,0,42,2300 -D 'mount="tree"' -D 'show_legs=false' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/tunnel.png --imgsize=1400,1100 --camera=60,-150,110,62,0,35,1500 -D 'mount="fence"' -D 'show_legs=false' -D 'door_tunnel=true' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/tunnel_legs.png --imgsize=1400,1100 --camera=70,-200,40,80,0,18,1750 -D 'door_tunnel=true' -D 'part="tunnel_view"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/tunnel_legs_below.png --imgsize=1400,1100 --camera=60,-305,-10,78,0,30,1050 -D 'door_tunnel=true' -D 'part="tunnel_view"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/tunnel_legs_inside.png --imgsize=1400,1000 --camera=20,-300,90,70,0,200,900 -D 'door_tunnel=true' -D 'part="tunnel_view"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/tunnel_legs_exploded.png --imgsize=1400,1100 --camera=90,-330,60,72,0,28,1500 -D 'door_tunnel=true' -D 'part="tunnel_exploded"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/tunnel_legs_plates.png --imgsize=1800,900 --camera=540,160,60,55,0,20,1500 -D 'part="tunnel_plates"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/door_drill_jig.png --imgsize=1200,1000 --camera=0,-225,120,72,0,25,800 -D 'part="drill_view"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/tunnel_wall.png --imgsize=1400,1100 --camera=-60,-150,110,62,0,325,1500 -D 'mount="fence"' -D 'show_legs=false' -D 'door_tunnel=true' -D 'tun_dir="away"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/landing.png --imgsize=1400,1100 --camera=150,-150,40,62,0,40,1150 -D 'mount="fence"' -D 'show_legs=false' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/roof_open.png --imgsize=1600,1300 --camera=-60,0,170,52,0,22,1900 -D 'open_angle=100' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/prop_propped.png --imgsize=1400,1000 --projection=ortho --camera=-60,-900,330,-60,180,330 -D 'part="prop_view"' -D 'open_angle=100' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/prop_stowed.png --imgsize=1400,900 --projection=ortho --camera=700,-150,420,-205,10,175 -D 'part="prop_view"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/prop_fit_wall.png --imgsize=1400,900 --camera=650,-150,420,-215,30,170 -D 'part="prop_fit_view"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/prop_fit_bracket.png --imgsize=1200,1000 --camera=-10,20,240,-215,170,140 -D 'part="prop_fit_view"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/prop_fit_clip.png --imgsize=1200,1000 --camera=60,-220,240,-215,-40,140 -D 'part="prop_fit_view"' "${common[@]}" cat_house.scad
  "${OS[@]}" -o renders/exploded.png --imgsize=1600,1400 --camera=0,0,150,68,0,330,2500 -D 'part="exploded"' "${common[@]}" cat_house.scad
  # single-part views from the exported STL (needs ./build.sh stl first)
  if [[ -f stl/corner_fl.stl ]]; then
    v="$(mktemp -d -p "${TMPDIR:-/tmp}")/view.scad"
    find_openscad "$(dirname "$v")"
    echo "color(\"#A7ABAD\") import(\"$PWD/stl/corner_fl.stl\");" > "$v"
    "${OS[@]}" -o renders/corner_fl_outside.png --imgsize=1200,1100 --camera=-110,-110,160,70,0,325,1000 "${common[@]}" "$v"
    "${OS[@]}" -o renders/corner_fl_inside.png --imgsize=1200,1100 --camera=-110,-110,160,62,0,140,1000 "${common[@]}" "$v"
  fi
  "${OS[@]}" -o renders/plate_layout.png --imgsize=2000,1300 --camera=880,-360,0,0,0,0,3300 --projection=ortho -D 'part="layout"' "${common[@]}" cat_house.scad
fi
