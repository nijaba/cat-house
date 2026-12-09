// TPU caps over the screw heads on the roof (designed 2026-12-09, not yet printed).
// A cap can't grip a screw that is already in: the head sits flat on its bonded washer and the washer's EPDM fills
// the space under its steel, so there is no edge to snap under. So each cap is two parts:
//  - a base: a thin disc that goes under the screw's bonded washer, with a low rim round the washer and a bead
//    round the top of the rim. The screw clamps it to the roof's round seat, so it can't come off.
//  - a cap: a cup that pushes down over the rim; a lip inside its open end snaps under the bead. It needs a flat
//    screwdriver in the seam to pry it off, and nothing to grab from outside.
// Two sizes, by fastener:
//  - "roofing": #8 x 1" pan-head roofing screws with bonded EPDM washers (10 on the fixed slope, 3 in each gable
//    top and 2 in the eave per panel; also the 4 on the lid's latch keepers and the 8 on the tunnel roofs).
//  - "m4": the ridge beam's 4 M4 x 25 button heads with M4 bonded sealing washers. These sit 62 mm from the ridge
//    line. Checked 2026-12-09 in cat_house.scad: both sizes, as full cylinders on every fixed-slope seat (roofing
//    20.6 x 9.2, m4 17.9 x 7.8), are clear of the lid, ridge caps, seam cap and keepers at every 15 degrees from
//    0 to 135 (the lid rests at about 118); at 135 they would need to be 5 mm taller to touch.
// MEASURE before printing: the washer's outside diameter (steel or rubber, whichever is bigger, with the screw
// snugged), and how high the screw head's top stands above the washer's underside. Set them in sizes[] below.
// TPU: base in the stiffest you have (64D-68D: it is clamped under the screw for good and must not creep), cap
// in 95A (it has to stretch over the bead). Print the base flat, rim up; the cap upside down, top on the bed.
// No supports. 0.4 mm nozzle preferred (the bead and lip are 0.6 mm), 0.12-0.16 mm layers, 100 % infill.
// Usage: openscad -o stl/screw_cap_roofing_base.stl -D 'part="base"' -D 'size="roofing"' tools/screw_caps.scad
//        openscad -o stl/screw_cap_roofing_cap.stl  -D 'part="cap"'  -D 'size="roofing"' tools/screw_caps.scad
//        (same with size="m4"); part="pair" shows the two assembled, cut in half.
part = "pair"; // [base, cap, pair]
size = "roofing"; // [roofing, m4]

// [name, washer outside diameter, head top above the washer's underside (screw snugged), shank clearance]
sizes = [["roofing", 12.7, 6.0, 4.6],
         ["m4",      10.0, 4.6, 4.5]];
function sz(i) = sizes[search([size], sizes)[0]][i];
wd = sz(1); hh = sz(2); hole = sz(3);

base_t = 1.2;      // disc under the washer
rim_cl = 0.4;      // gap round the washer, per side
rim_w = 1.4;       // rim wall
rim_h = 2.4;       // rim height above the disc
bead = 0.6;        // bead out from the rim, and the cap's lip in under it
cap_w = 1.4;       // cap wall
cap_cl = 0.15;     // cap bore over the rim, per side
top_t = 1.4;       // cap top
head_cl = 0.6;     // over the screw head
$fn = 96;

rim_r0 = wd/2 + rim_cl;                // rim inside
rim_r1 = rim_r0 + rim_w;               // rim outside, below the bead
bead_z = base_t + rim_h - bead;        // the bead's flat underside, where the cap's lip catches
cap_r0 = rim_r1 + bead + cap_cl;       // cap bore, clear of the bead
lip_r = rim_r1 + cap_cl;               // the lip's inside, clear of the rim wall: it overlaps the bead by bead - cap_cl
cap_r1 = cap_r0 + cap_w;               // cap outside, and the disc's
cap_h = base_t + hh + head_cl + top_t; // from the seat up
echo(str(size, ": cap ", 2*cap_r1, " across, ", cap_h, " tall above the seat"));

// rim with a bead round its top: chamfered above (the cap rides over it), flat below (the catch)
module base() difference() {
  union() {
    cylinder(r = cap_r1, h = base_t);
    rotate_extrude() polygon([[rim_r0, 0], [rim_r1, 0], [rim_r1, bead_z], [rim_r1 + bead, bead_z],
      [rim_r1 + bead, bead_z + 0.15], [rim_r1, base_t + rim_h], [rim_r0, base_t + rim_h]]);
  }
  translate([0, 0, -1]) cylinder(d = hole, h = base_t + 2, $fn = 32);
}

// the cap, the right way up; its open end sits on the disc. The lip ramps out at 45 degrees at the open end and
// has a flat top that sits under the bead.
module cap() rotate_extrude() polygon([[0, cap_h], [0, cap_h - top_t], [cap_r0, cap_h - top_t],
  [cap_r0, bead_z - 0.05], [lip_r, bead_z - 0.05], [lip_r, base_t + (cap_r0 - lip_r)], [cap_r0, base_t],
  [cap_r1, base_t], [cap_r1, cap_h - 0.8], [cap_r1 - 0.8, cap_h]]);

if (part == "base") base();
if (part == "cap") translate([0, 0, cap_h]) rotate([180, 0, 0]) cap();
if (part == "pair") difference() {
  union() { color("#00A6A0") base(); color("#F4F4F1") cap(); }
  translate([0, -50, -1]) cube(100);
}
