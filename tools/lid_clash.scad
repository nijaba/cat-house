// Clash check for the lid swinging open: exports what the lid's parts share with the fixed slope at open_angle
// (nothing, if they clear). tools/lid_sweep.sh runs it from 0 to 135 degrees.
// e.g. openscad -o /tmp/clash.stl -D 'pair="seam"' -D open_angle=115 tools/lid_clash.scad   ("Current top level object is empty" = clear)
//   seam:  the lid's ridge caps, saddle, panels and seam cap against the fixed slope's seam cap and the two upstands
//          (the check that was missing: at full length the fixed seam cap stopped the lid at 109.5 degrees)
//   ears:  the same lid parts against the fixed panels: the stop ears land on them (hinge_stop), and nothing should
//          touch before they do
// Positive control: -D seam_cap_end=31 -D seam_chamfer=0 (the caps and upstands as first built) hits from 109.5.
include <../cat_house.scad>
part = "none";
pair = "seam"; // [seam, ears]
module lid_parts() lid_open(open_angle) {
  for (sy = [-1, 1]) roof_panel(lid_sx, sy, holes = false);
  ridge_cap(-1); ridge_cap(1); ridge_cap(-1, true);
  if (seam_cap) side_frame(lid_sx) seam_cap_local(eave_of(lid_sx));
}
// the fixed panels cropped to their upstands (above the shingles, within the seam's width)
module fixed_upstands() intersection() {
  for (sy = [-1, 1]) roof_panel(hinge_sx, sy);
  side_frame(hinge_sx) translate([0, ysplit - seam_t - gap - 0.5, seam_cap_zb()]) cube([400, 2*(seam_t + gap + 0.5), 100]);
}
// near the ridge only (the lid's parts never reach further down the fixed slope)
module near_ridge() intersection() { translate([ax_x() - 100, -400, ax_z() - 80]) cube([220, 800, 200]); children(); }
if (pair == "seam") near_ridge() intersection() {
  lid_parts();
  union() { fixed_upstands(); if (seam_cap) side_frame(hinge_sx) seam_cap_local(eave_of(hinge_sx)); }
}
if (pair == "ears") near_ridge() intersection() { lid_parts(); for (sy = [-1, 1]) roof_panel(hinge_sx, sy); }
