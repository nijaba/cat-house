// TPU boot with disc magnets sealed inside, for the leg feet, to hold the house on a steel table (designed
// 2026-12-11; first one printed and fitted the same day). One per corner leg, and one on the centre leg so all five feet stand at the same height.
// The boot is a cup that pulls over the Ø84 foot, with no glue: a floor, a wall round the foot's 4 mm rim, and a
// sleeve that hugs the 45 degree cone above the rim for `sleeve_h` (6 mm; 10 in the first print), a little undersize (`grip`) so it
// squeezes the cone. The first print's sleeve opened 20 mm narrower than the rim, and a whole ring that narrow would
// not go over the rim even softened in hot water (the first print, 2026-12-11). Three slits cut down the sleeve
// made it go on, just, and it then held well: so the sleeve now has `n_slits` slits, `slit_w` wide, down to the
// top of the rim, and its petals flex out over the rim. Start one petal over the rim and work round. A 3 mm hole in the middle of the floor lets the air out as it goes on (and any water out after).
// The magnets (10 x 2 mm discs, 12 per boot: 8 on an outer ring, 4 on an inner one) are sealed in the floor: the
// print PAUSES once the pockets are complete, the magnets go in, and the printer closes them over with `roof`.
// Only a 0.3 mm skin (one layer, `skin`) lies between each magnet and the table, since a neodymium magnet's pull falls off
// fast with any gap; TPU all round keeps them dry, so they can't rust.
// Each boot raises the house by `fl` (3.6 mm). The on-legs tunnel stands on its own feet and its house bolts sit
// in +/-2 mm upright slots: if it stands on the table too, it needs pads of the same height under its feet.
// Print: TPU 95A, floor down, no supports, no brim, layer height `lh` with a first layer of `lh`. The sleeve's
// inside overhangs at 45 degrees, which TPU prints cleanly. (A foaming TPU's thin skin and roof are less reliably
// watertight; 68D is too stiff to stretch over the rim.)
// Add a pause in Bambu Studio before the layer the console prints as "pause before" (layer 11, 3.3 mm with 0.3 mm
// layers); check in the preview that the pockets are still open on the layer below it. At the pause, press a
// magnet into each pocket, all the same way up, flat on the pocket's floor and below its top; then resume.
// release/cat_cottage_H2D_magnet_boot.3mf has it set up: H2D 0.6 nozzle, Bambu TPU 95A, 0.3 mm layers, 3 walls,
// gyroid 15 %, and that pause (about 27 g and 1 h 45 min a boot). With other layers, set `lh` and move the pause.
// Print one boot first and check a magnet's fit and that the roof closes cleanly over the magnets.
// Usage: openscad -o stl/magnet_boot.stl -D 'part="boot"' tools/magnet_boot.scad
//        part="section" shows it on a foot, cut in half.
part = "section"; // [boot, section]

mag_d = 10;         // magnet diameter
mag_h = 2;          // magnet thickness
pocket_d = 10.4;    // the magnet drops in
lh = 0.3;           // layer height (and first layer height) the boot is sliced with
skin = lh;          // under the magnets, between them and the table: one layer
pocket_clear = 0.7; // the pocket is this much deeper than the magnet (0.4 in the first print, 2026-12-11: the
                    // magnets stood slightly proud, so 0.3 more)
pocket_h = ceil((mag_h + pocket_clear)/lh - 1e-6)*lh;   // whole layers
roof = 2*lh;        // printed over the magnets after the pause
n_outer = 8;        // magnets on a ring at r_outer
r_outer = 30;
n_inner = 4;        // inner ring, clear of the outer ring and of the leg's nut pocket
r_inner = 14;

foot_d = 84;        // cat_house.scad leg_foot_d: a 4 mm disc, then a 45 degree cone up into the leg
foot_rim = 4;
clear = 0;          // radial clearance round the foot's rim (a snug fit)
grip = 0.4;         // the sleeve is this much (horizontally) inside the cone's surface: it squeezes the cone
wall = 2.4;         // thickness of the wall and (square to the cone) of the sleeve
sleeve_h = 6;       // how far the sleeve runs up the cone above the rim (its top opening is then 12 mm narrower
                    // than the rim; 10 in the first print, which held more than it needed)
vent_d = 3;
n_slits = 3;        // slits down the sleeve, so it goes over the rim
slit_w = 1.5;
fl = skin + pocket_h + roof;   // floor: skin, sealed pockets, roof
pause_layer = round((skin + pocket_h)/lh) + 1;
echo(str("pause before layer ", pause_layer, " (z = ", pause_layer*lh, " mm); floor ", fl, " mm; ", n_outer + n_inner, " magnets"));

r_in = foot_d/2 + clear;
r_out = r_in + wall;
ch = 0.8;           // chamfers on the outer edges
$fn = 128;

zr = fl + foot_rim;                // top of the rim: the sleeve starts here
zt = zr + sleeve_h;                 // top of the sleeve
rs = r_in - grip;                   // the sleeve's inside, at zr (then in 1:1 as it rises)
ro = rs + wall*sqrt(2);             // the sleeve's outside, at zr
module boot() difference() {
  rotate_extrude() polygon([
    [vent_d/2, 0], [r_out - ch, 0], [r_out, ch], [r_out, zr + ro - r_out],
    [ro - sleeve_h, zt], [rs - sleeve_h, zt], [rs, zr], [r_in, zr], [r_in, fl], [vent_d/2, fl]]);
  for (i = [0 : n_outer - 1]) rotate(i*360/max(n_outer, 1)) translate([r_outer, 0, skin]) cylinder(d = pocket_d, h = pocket_h, $fn = 48);
  for (i = [0 : n_inner - 1]) rotate(180/max(n_outer, 1) + i*360/max(n_inner, 1)) translate([r_inner, 0, skin]) cylinder(d = pocket_d, h = pocket_h, $fn = 48);
  for (i = [0 : n_slits - 1]) rotate(90 + i*360/max(n_slits, 1)) translate([r_in - sleeve_h - 2, -slit_w/2, zr]) cube([r_out - r_in + sleeve_h + 5, slit_w, sleeve_h + 1]);
}

// the leg's foot, as in cat_house.scad
module foot() {
  cylinder(d = foot_d, h = foot_rim);
  translate([0, 0, foot_rim]) cylinder(d1 = foot_d, d2 = 30, h = (foot_d - 30)/2);
}

assert(r_outer + pocket_d/2 < r_in - 1, "outer magnets reach the wall");
assert(ro > r_out, "sleeve thinner than the wall");
assert(rs - sleeve_h > 30 + 1, "sleeve runs off the top of the cone");
assert(n_inner == 0 || r_inner - pocket_d/2 > 10/sqrt(3) + 0.5, "inner magnets over the leg's nut pocket");
assert(n_inner == 0 || n_outer == 0 || norm([r_outer, 0] - r_inner*[cos(180/n_outer), sin(180/n_outer)]) > pocket_d + 5, "inner and outer magnets too close");

if (part == "boot") boot();
if (part == "section") difference() {
  union() {
    color("#5b6b78") boot();
    color("#A7ABAD") translate([0, 0, fl]) foot();
    color("#c0c4c8") { for (i = [0 : n_outer - 1]) rotate(i*360/max(n_outer, 1)) translate([r_outer, 0, skin]) cylinder(d = mag_d, h = mag_h);
      for (i = [0 : n_inner - 1]) rotate(180/max(n_outer, 1) + i*360/max(n_inner, 1)) translate([r_inner, 0, skin]) cylinder(d = mag_d, h = mag_h); }
  }
  translate([-100, -200, -1]) cube([200, 200, 100]);
}
