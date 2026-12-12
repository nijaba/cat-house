// TPU mesh mat under the cushion (designed 2026-11-29; printed and in use).
// A 2 mm layer over the floor ribs, with fingers that reach down between the ribs to the floor slab, so the
// mat fills the floor instead of bridging it. Slots clear the ribs, the seam ribs, the leg and centre bosses
// and the bowtie keys. The tile is modelled solid; the mesh comes from the slicer: no top or bottom layers,
// so the infill is open right through and water still reaches the drains in the slab.
// Slicer (release/cat_cottage_H2D_cushion_mat.3mf): TPU 95A HF on the 0.6 mm nozzle, 0.42 mm layers, 0 top and
// 0 bottom shell layers, 1 wall, gyroid infill graded from 20 % in the top to 10 % at the bottoms of the fingers,
// from the external spool. Printed upside down (the cushion side on the bed), so nothing overhangs.
// The interior (430 x 430) is too big for the bed, so the mat is four tiles, one per corner module. The floor
// ribs run front to back in every corner, so the floor is symmetric about its two centre lines, not its
// diagonals: a tile turned 90 degrees would put its fingers across the ribs. Two tiles print as modelled
// (back right, and front left turned 180 degrees); the other two are its mirror image, part "print_mirrored"
// (back left, and front right turned 180 degrees). The project file has one plate of each.
// Corrected 2026-12-08; the first note said four identical tiles turned 90 degrees.
// Usage: openscad -o stl/cushion_mat_tile.stl -D 'part="print"' tools/cushion_mat.scad
//        openscad -o stl/cushion_mat_tile_mirrored.stl -D 'part="print_mirrored"' tools/cushion_mat.scad
part = "tile"; // [tile, print, print_mirrored, floor, section]

// from cat_house.scad (cushion 400 + 2 x flange_d 10 + cushion_clear 10)
iw = 430;          // interior width and depth
flange_d = 10;     // seam flanges stand this far in from the walls
flange_hw = 2.65;  // half-width of a seam flange (flange_t 5 / 2 + gap 0.15)
rib_h = 8;         // ribs stand this tall on the slab; their tops are z = 0
rib_w = 3;
rib_xs = [40, 75, 110, 145, 180];   // rib centres; ribs run front to back (along y)
seam_rib = [0.15, 3.15];            // seam ribs along both seams (x and y), on this module's side
leg_xy = [180, 180]; leg_d = 24;    // leg boss
ctr_xy = [30, 30];   ctr_d = 18;    // boss by the floor's centre
key_k = 107.5;                      // bowtie keys straddle the seams at (0, key_k) and (key_k, 0)
key_l = 27; key_w = 17.7;           // half-length across the seam, half-width along it, with the key's 2 mm stopper

mat_t = 2;         // height added above the rib tops (2026-11-29: 2 mm, down from 5)
wall_cl = 1;       // clearance to the walls
seam_cl = 0.5;     // gap between neighbouring tiles
notch_cl = 1;      // clearance round the seam flanges
cl = 0.5;          // clearance round the ribs, bosses and keys (per side)

a0 = seam_cl/2;                    // tile edge on the seam side (world)
a1 = iw/2 - wall_cl;               // tile edge on the wall side (world)

// tile geometry is in world coordinates for the back-right (+x, +y) quadrant
module outline() difference() {
  translate([a0, a0]) square([a1 - a0, a1 - a0]);
  // seam flanges, at the seam end of each wall
  translate([-1, iw/2 - flange_d - notch_cl]) square([flange_hw + notch_cl + 1, flange_d + notch_cl + 1]);
  translate([iw/2 - flange_d - notch_cl, -1]) square([flange_d + notch_cl + 1, flange_hw + notch_cl + 1]);
}

// what stands up from the slab, grown by the clearance
module floor_obstacles() offset(delta = cl) {
  for (x = rib_xs) translate([x - rib_w/2, 0]) square([rib_w, iw/2]);
  translate([seam_rib[0], 0]) square([seam_rib[1] - seam_rib[0], iw/2]);
  translate([0, seam_rib[0]]) square([iw/2, seam_rib[1] - seam_rib[0]]);
  translate(leg_xy) circle(d = leg_d, $fn = 48);
  translate(ctr_xy) circle(d = ctr_d, $fn = 48);
  translate([0, key_k - key_w]) square([key_l, 2*key_w]);
  translate([key_k - key_w, 0]) square([2*key_w, key_l]);
}

module tile() {
  translate([0, 0, 0]) linear_extrude(mat_t) outline();                                  // over the rib tops
  translate([0, 0, -rib_h]) linear_extrude(rib_h + 0.01) difference() { outline(); floor_obstacles(); }  // fingers
}

if (part == "tile") translate([-a0, -a0, rib_h]) tile();                   // as installed, base at z = 0
if (part == "print") translate([-a0, a1, mat_t]) rotate([180, 0, 0]) tile();  // upside down for printing
if (part == "print_mirrored") mirror([1, 0, 0]) translate([-a0, a1, mat_t]) rotate([180, 0, 0]) tile();  // for the back-left and front-right corners
if (part == "floor") {
  // the four tiles in place, over the slab, ribs, bosses and keys (grey)
  for (sx = [-1, 1], sy = [-1, 1]) scale([sx, sy, 1]) {
    color("#00A6A0") tile();
    color("#BBBBBB") {
      translate([0, 0, -rib_h]) linear_extrude(rib_h) offset(delta = -cl) floor_obstacles();
      translate([-flange_hw, iw/2 - flange_d, -rib_h]) cube([2*flange_hw, flange_d, 30]);
      translate([-iw/2 - 5, iw/2, -rib_h - 5]) cube([iw + 10, 5, 35]);
      translate([0, 0, -rib_h - 5]) cube([iw/2, iw/2, 5]);
    }
  }
}
if (part == "section") intersection() {   // a cut across the ribs, seen from the front
  union() {
    color("#00A6A0") tile();
    color("#BBBBBB") {
      translate([0, 0, -rib_h]) linear_extrude(rib_h) offset(delta = -cl) floor_obstacles();
      translate([iw/2, 0, -rib_h - 5]) cube([5, iw/2, 35]);
      translate([0, 0, -rib_h - 5]) cube([iw/2, iw/2, 5]);
    }
  }
  translate([-5, 60, -20]) cube([iw/2 + 15, 20, 40]);
}
