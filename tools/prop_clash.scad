// Clash check for the prop rod (see "prop rod" in cat_house.scad): exports what an object of the prop shares with an
// obstacle (nothing, if they clear). tools/prop_check.sh runs the whole table, with its positive controls.
// e.g. openscad -o /tmp/c.stl -D 'obj="rod"' -D 'obs="house"' -D a=100 -D t=-1 tools/prop_clash.scad
//   a:   the lid's opening angle; t: the bar's swing (-1: stowed, or propped when a is prop_angle;
//        -2: tdel degrees short of propped)
//   dv:  moves the object (canonical frame: lid on the left; mirrored for a lid on the right)
//   dax: moves the object along the propped bar's axis (+ towards the socket); dpn: along the pivot axis
//   ex:  for obj "screwx", the screws this much longer
include <../cat_house.scad>
part = "none";
obj = "rod"; obs = "house"; a = 0; t = -1; dv = [0, 0, 0]; dax = 0; dpn = 0; ex = 0; tdel = 0;
function tt() = t == -1 ? undef : t == -2 ? pr_th - tdel : t;
module crop() intersection() { pr_xf() translate([-235, -215, 90]) cube([300, 430, 420]); children(); }
// 3 mm foam tape under the closed lid's edges: the eave wall top and both gable tops (canonical, with the lid)
module foam_c() intersection() {
  slope_frame(pr_e) translate([-50, -400, -3]) cube([600, 800, 3]);
  union() { translate([-260, -300, 0]) cube([50, 600, 400]); for (s = [-1, 1]) translate([-300, s > 0 ? idp/2 - 12 : -idp/2 - 20, 0]) cube([300, 32, 400]); }
}
module O() pr_xf() translate(dv + dax*pr_u1 + dpn*pr_n) pr_xf() {
  if (obj == "rod") prop_rod_world(a, tt());
  if (obj == "sweep") for (tt = [prop_stow : 3 : pr_th]) prop_rod_world(a, tt);
  if (obj == "socket") prop_socket_world(a);
  if (obj == "screws") prop_screws_world(a);
  if (obj == "screwx") prop_screws_world(a, ex);
  if (obj == "bracket") { prop_bracket_world(); intersection() { prop_hardware_world(); pr_xf() translate([-iw/2, -400, 0]) cube([200, 800, 400]); } }   // with the pin; the wall bolt goes through the wall
  if (obj == "clip") prop_clip_world();
}
module X() {
  if (obs == "house") crop() { shell(); rafters(); wall_plates(); for (sx = [-1, 1], sy = [-1, 1]) seam_parts(sx, sy); }
  if (obs == "windows") peek_window_world();
  if (obs == "lid") crop() lid_open(a) { for (sy = [-1, 1]) roof_panel(lid_sx, sy, holes = false); ridge_cap(-1); ridge_cap(1); ridge_cap(-1, true);
                                          side_frame(lid_sx) seam_cap_local(pr_e); for (f = [true, false]) latch_keeper_world(f); }
  if (obs == "foam") pr_xf() pr_lid(a) foam_c();
  if (obs == "fixed") crop() { for (sy = [-1, 1]) roof_panel(hinge_sx, sy); side_frame(hinge_sx) seam_cap_local(eave_of(hinge_sx)); for (f = [true, false]) latch_hook_world(f, 0); }
  if (obs == "beam") ridge_beam_world();
  if (obs == "stud") for (f = [true, false]) latch_stud_world(f);
  if (obs == "hatch") { hatch_frame_world(); hatch_flap_world(); }
  if (obs == "tunnel") { translate([0, -idp/2, door_z]) rotate([-90, 0, 0]) door_inner_ring(); tunnel_body_world(); }
  if (obs == "cushion") translate([-cushion_w/2, -cushion_d/2, 0]) cube([cushion_w, cushion_d, cushion_h + 10]);
  if (obs == "rod") prop_rod_world(a, tt());
  if (obs == "socket") prop_socket_world(a);
  if (obs == "screws") prop_screws_world(a);
  if (obs == "bracket") { prop_bracket_world(); prop_hardware_world(); }
  if (obs == "clip") prop_clip_world();
  // outside the lid near the screws: what a screw tip would come out into
  if (obs == "notlid") difference() { pr_xf() pr_lid(a) slope_frame(pr_e) translate([pr_uc - 50, pr_ys - 40, 0.5]) cube([100, 50, 30]);
                                      lid_open(a) for (sy = [-1, 1]) roof_panel(lid_sx, sy, holes = true); }
}
intersection() { X(); O(); }
