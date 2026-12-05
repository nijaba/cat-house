// Clash check for the on-legs tunnel: exports what two parts share (nothing, if they fit).
// e.g. openscad -o /tmp/clash.stl -D 'pair="box_base"' tools/tunnel_clash.scad   ("Current top level object is empty" = no clash)
include <../cat_house.scad>
part = "none";
pair = "box_base"; // [box_base, box_ramp, ramp_base, house, roofs, legs]
module tunnel() { tunnel_landing_local(); tunnel_base_local(); tunnel_ramp_local(); }
if (pair == "box_base") intersection() { tunnel_landing_local(); tunnel_base_local(); }
if (pair == "box_ramp") intersection() { tunnel_landing_local(); tunnel_ramp_local(); }
if (pair == "ramp_base") intersection() { tunnel_ramp_local(); tunnel_base_local(); }
if (pair == "house") intersection() { tunnel(); union() { corner(1, -1); corner(-1, -1); } }
if (pair == "roofs") intersection() { tunnel(); union() { tun_plane() tunnel_roof_local(); tun_ramp_plane() tunnel_ramp_roof_local(); roof_panel(1, -1); roof_panel(-1, -1); } }
if (pair == "legs") intersection() { tunnel(); for (sx = [-1, 1]) translate([sx*leg_xy[0], -leg_xy[1], zb - leg_h]) leg(); }
