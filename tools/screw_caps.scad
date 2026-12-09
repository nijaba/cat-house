// TPU caps over the screw heads on the roof (designed 2026-12-09, not yet printed). Two parts each:
//  - a base: a thin disc with a low rim and a bead round the rim's top. It goes UNDER THE SCREW HEAD, ON TOP of
//    the bonded washer's steel: the head clamps it there, so it can't come off.
//  - a cap: a cup that pushes down over the rim; a lip inside snaps under the bead. A short skirt hangs down round
//    the washer and stops 1 mm above the seat: it shades the washer, and the open gap lets water drain out (a
//    skirt down onto the seat would hold water on the seal, and can't sit flat on the shingles past the seat).
//    It needs a flat screwdriver under the skirt to pry it off, and leaves nothing to grab from outside.
// The heads are rounded (pan and button heads), so a cap can't grip a head on its own: the base gives it the edge.
// Why above the washer and not under it: the bonded washer's EPDM face is what seals the hole, against the roof's
// flat seat and round the shank. With the base on top of the washer that seal is untouched: same EPDM, same seat,
// same squeeze. Under the washer, the base would add a second joint (base to seat) with no seal of its own, and
// water running along the shingles could follow it in under the disc to the screw hole.
// The base adds 1.2 mm under the head; the screws still have thread to spare (the M4 x 25 beam bolts about 4 mm).
// Fitting: once the roof is screwed down, take out one screw at a time, put a base on it under the head, and
// drive it back into the same hole until the EPDM just compresses again, as before. Then press the cap on until
// it clicks.
// Two sizes, by fastener:
//  - "roofing": #8 x 1" pan-head roofing screws with bonded EPDM washers (10 on the fixed slope, 3 in each gable
//    top and 2 in the eave per panel; also the 4 on the lid's latch keepers and the 8 on the tunnel roofs).
//  - "m4": the ridge beam's 4 M4 x 25 button heads with M4 bonded sealing washers, 62 mm from the ridge line.
// Lid clearance, checked 2026-12-09 in cat_house.scad: cylinders 20.6 x 9.2 (roofing) and 17.9 x 7.8 (m4) on every
// fixed-slope seat are clear of the lid, ridge caps, seam cap and keepers at every 15 degrees from 0 to 135 (the lid
// rests at about 118; at 135 they would need to be 5 mm taller to touch). These caps fit inside those cylinders.
// Roofing sizes measured on the built house 2026-12-09 (head 8 x 3.5, washer 10 x 2 snugged).
// MEASURE before printing, on a snugged screw of each kind: the head's diameter, the head's height, and the
// washer's height above the seat. Set them in sizes[] below; print one pair first and check the click.
// TPU: base in the stiffest you have (64D-68D: it sits under the head for good and its bead must hold the cap),
// cap in 95A (it has to stretch over the bead). Base flat, rim up; cap upside down, top on the bed. No supports.
// Usage: openscad -o stl/screw_cap_roofing_base.stl -D 'part="base"' -D 'size="roofing"' tools/screw_caps.scad
//        openscad -o stl/screw_cap_roofing_cap.stl  -D 'part="cap"'  -D 'size="roofing"' tools/screw_caps.scad
//        (same with size="m4"); part="section" shows it fitted, cut in half.
part = "section"; // [base, cap, section]
size = "roofing"; // [roofing, m4]

// [name, head diameter, head height, washer height above the seat (snugged), washer diameter, shank clearance]
sizes = [["roofing", 8.0, 3.5, 2.0, 10.0, 4.6],
         ["m4",      7.6, 2.2, 2.0, 10.0, 4.5]];
function sz(i) = sizes[search([size], sizes)[0]][i];
hd = sz(1); hh = sz(2); wh = sz(3); wd = sz(4); hole = sz(5);

base_t = 1.2;      // disc under the head
rim_cl = 0.4;      // gap round the head, per side
rim_w = 1.4;       // rim wall
rim_h = 2.4;       // rim height above the disc
bead = 0.6;        // bead out from the rim, and the cap's lip in under it
cap_w = 1.4;       // cap wall
cap_cl = 0.15;     // clearance, per side
top_t = 1.4;       // cap top
head_cl = 0.6;     // over the head
$fn = 96;

rim_r0 = hd/2 + rim_cl;                // rim inside
rim_r1 = rim_r0 + rim_w;               // rim outside, below the bead
bead_z = base_t + rim_h - bead;        // the bead's flat underside, where the cap's lip catches
cap_r0 = rim_r1 + bead + cap_cl;       // cap bore, clear of the bead
lip_r = rim_r1 + cap_cl;               // the lip's inside, clear of the rim wall: it overlaps the bead by bead - cap_cl
cap_r1 = cap_r0 + cap_w;               // the disc's edge
cap_h = base_t + hh + head_cl + top_t; // from the washer's top up
// short skirt round the disc and the washer, stopping skirt_gap above the seat: it shades the washer but leaves an
// open gap all round, so water that gets in drains and the seal dries out between showers
skirt_cl = 0.2; skirt_w = 1.0; skirt_gap = 1.0;
sk_r0 = cap_r1 + skirt_cl;             // skirt inside, clear of the disc
sk_r1 = sk_r0 + skirt_w;               // cap outside
sk_z = skirt_gap - wh;                 // skirt's bottom edge (the washer's top is z = 0)
echo(str(size, ": cap ", 2*sk_r1, " across, ", cap_h + wh, " tall above the seat, skirt ", skirt_gap, " mm clear of it"));

// disc, and a rim with a bead round its top: chamfered above (the cap rides over it), flat below (the catch)
module base() difference() {
  union() {
    cylinder(r = cap_r1, h = base_t);
    rotate_extrude() polygon([[rim_r0, 0], [rim_r1, 0], [rim_r1, bead_z], [rim_r1 + bead, bead_z],
      [rim_r1 + bead, bead_z + 0.15], [rim_r1, base_t + rim_h], [rim_r0, base_t + rim_h]]);
  }
  translate([0, 0, -1]) cylinder(d = hole, h = base_t + 2, $fn = 32);
}

// the cap, the right way up (the washer's top at z = 0); it sits on the disc, and its skirt hangs past it. The lip ramps out at 45 degrees at the open end and
// has a flat top that sits under the bead.
module cap() rotate_extrude() polygon([[0, cap_h], [0, cap_h - top_t], [cap_r0, cap_h - top_t],
  [cap_r0, bead_z - 0.05], [lip_r, bead_z - 0.05], [lip_r, base_t + (cap_r0 - lip_r)], [cap_r0, base_t],
  [sk_r0, base_t], [sk_r0, sk_z], [sk_r1, sk_z], [sk_r1, cap_h - 0.8], [sk_r1 - 0.8, cap_h]]);

if (part == "base") base();
if (part == "cap") translate([0, 0, cap_h]) rotate([180, 0, 0]) cap();   // top on the bed
if (part == "section") difference() {
  union() {
    color("#00A6A0") translate([0, 0, wh]) base();
    color("#F4F4F1") translate([0, 0, wh]) cap();
    color("#888") { cylinder(d = wd, h = wh); translate([0, 0, wh + base_t]) cylinder(d = hd, h = hh); }
  }
  translate([0, -50, -1]) cube(100);
}
