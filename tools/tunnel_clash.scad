// Clash check for the on-legs tunnel: exports what two parts share (nothing, if they fit).
// e.g. openscad -o /tmp/clash.stl -D 'pair="box_base"' tools/tunnel_clash.scad   ("Current top level object is empty" = no clash)
include <../cat_house.scad>
part = "none";
pair = "box_base"; // [box_base, box_ramp, ramp_base, house, roofs, legs, beam_house, beam_roof, beam_lid, beam_self, pin_nut, pin_rod]
module tunnel() { tunnel_landing_local(); tunnel_base_local(); tunnel_ramp_local(); }
if (pair == "box_base") intersection() { tunnel_landing_local(); tunnel_base_local(); }
if (pair == "box_ramp") intersection() { tunnel_landing_local(); tunnel_ramp_local(); }
if (pair == "ramp_base") intersection() { tunnel_ramp_local(); tunnel_base_local(); }
if (pair == "house") intersection() { tunnel(); union() { corner(1, -1); corner(-1, -1); } }
if (pair == "roofs") intersection() { tunnel(); union() { tun_plane() tunnel_roof_local(); tun_ramp_plane() tunnel_ramp_roof_local(); roof_panel(1, -1); roof_panel(-1, -1); } }
if (pair == "legs") intersection() { tunnel(); for (sx = [-1, 1]) translate([sx*leg_xy[0], -leg_xy[1], zb - leg_h]) leg(); }

// ---- ridge beam (ridge_beam, 2 x ridge_beam_end) and its bolts, washers and nuts ----
//   beam_house: against the four corner modules      beam_roof: against the closed roof, caps, saddle, seam caps
//   beam_lid:   against the lid swung open (add -D 'open_angle=115')      beam_self: the beam against its end plates
module rb_hw(y, z, x0, x1) translate([x0, y, z]) rotate([0, 90, 0]) cylinder(d = 9, h = x1 - x0, $fn = 24);   // 9 mm washers
module beam_hardware() scale([hinge_sx, 1, 1]) for (sy = [-1, 1]) scale([1, sy, 1]) {
  rb_hw(rb_bolt[0], rb_bolt[1], rb_x0 + 0.01, rb_x1 + 7);                  // seam bolt: washer and nyloc on the end plate
  for (p = rb_lap) rb_hw(p[0], p[1], rb_x0 - 3.5, rb_x1 + rb_t + 7);       // lap bolts: head, washers, nyloc
}
module beam_all() { ridge_beam_world(); difference() { beam_hardware(); ridge_beam_world(); } }
module lid_parts() { for (sy = [-1, 1]) { roof_panel(lid_sx, sy); ridge_cap(sy); } ridge_cap(-1, true); side_frame(lid_sx) seam_cap_local(eave_of(lid_sx)); for (f = [true, false]) latch_keeper_world(f); }
if (pair == "beam_house") intersection() { beam_all(); union() for (sx = [-1, 1], sy = [-1, 1]) corner(sx, sy); }
if (pair == "beam_roof") intersection() { beam_all(); union() { for (sy = [-1, 1]) roof_panel(hinge_sx, sy); side_frame(hinge_sx) seam_cap_local(eave_of(hinge_sx)); lid_parts(); } }
if (pair == "beam_lid") intersection() { beam_all(); lid_open() lid_parts(); }
if (pair == "beam_self") intersection() { ridge_beam_local(); union() for (sy = [-1, 1]) scale([1, sy, 1]) ridge_beam_end_local(); }

// ---- hinge pin (see README: one rod through both ridge caps) ----
//   pin_nut:  an M4 nut on the pin just outside an end knuckle, against the ridge caps (they clash: the cap is solid there)
//   pin_rod:  a 4 mm rod the full length of the ridge, with a washer and nut outside each roof end, against everything
module pin_axis() side_frame(hinge_sx) translate([u_ax(), 0, w_ax]) rotate([-90, 0, 0]) children();
if (pair == "pin_nut") intersection() { pin_axis() translate([0, 0, hinge_segs(yf, ysplit - gap)[0][0] - 6]) cylinder(d = 7, h = 5, $fn = 6); ridge_cap(-1); }
if (pair == "pin_rod") intersection() {
  pin_axis() { translate([0, 0, yf - 8]) cylinder(d = 4, h = yb - yf + 16, $fn = 20); for (z = [yf - 8, yb + 0.5]) translate([0, 0, z]) cylinder(d = 9, h = 7.5, $fn = 24); }
  union() { for (sx = [-1, 1], sy = [-1, 1]) roof_panel(sx, sy); for (sy = [-1, 1]) ridge_cap(sy); ridge_cap(-1, true); }
}
