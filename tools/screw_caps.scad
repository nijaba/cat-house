// TPU caps over the screw heads on the roof (designed 2026-12-09, not yet printed). One part each, pressed on
// over a screw that is already tightened.
// The head sits flat on its bonded washer, so there is no undercut to snap under. The cap grips two things
// instead: its open end is a band 0.25 mm undersize that squeezes the washer's steel rim all round, and six ribs
// inside squeeze the side of the head. For a cap that stays on for good, put a pea-sized dab of the clear outdoor
// silicone on the head first: the excess fills a groove inside the cap above the washer and, cured, keys the cap
// on and seals the screw as well. It comes off with a knife round the bottom edge.
// Two sizes, by fastener:
//  - "roofing": #8 x 1" pan-head roofing screws with bonded EPDM washers (10 on the fixed slope, 3 in each gable
//    top and 2 in the eave per panel; also the 4 on the lid's latch keepers and the 8 on the tunnel roofs).
//  - "m4": the ridge beam's 4 M4 x 25 button heads with M4 bonded sealing washers, 62 mm from the ridge line.
// Lid clearance, checked 2026-12-09 in cat_house.scad: cylinders 20.6 x 9.2 (roofing) and 17.9 x 7.8 (m4) on every
// fixed-slope seat are clear of the lid, ridge caps, seam cap and keepers at every 15 degrees from 0 to 135 (the lid
// rests at about 118; at 135 they would need to be 5 mm taller to touch). These caps fit inside those cylinders.
// MEASURE before printing, on a snugged screw of each kind: the washer's outside diameter (the steel), its height
// above the seat, the head's diameter and the head's height above the washer. Set them in sizes[] below, then
// print one cap and try it: it should need a firm push and not lift off by hand.
// TPU 95A (90A grips less, 64D-68D won't stretch over the washer). Print upside down, top on the bed; no supports.
// Usage: openscad -o stl/screw_cap_roofing.stl -D 'size="roofing"' tools/screw_caps.scad
//        openscad -o stl/screw_cap_m4.stl -D 'size="m4"' tools/screw_caps.scad
//        part="section" shows it cut in half over the screw.
part = "print"; // [print, section]
size = "roofing"; // [roofing, m4]

// [name, washer diameter, washer height above the seat (snugged), head diameter, head height above the washer]
sizes = [["roofing", 12.7, 2.4, 8.0, 3.2],
         ["m4",      10.0, 2.0, 7.6, 2.2]];
function sz(i) = sizes[search([size], sizes)[0]][i];
wd = sz(1); wh = sz(2); hd = sz(3); hh = sz(4);

squeeze = 0.25;    // the band is this much under the washer's radius
wall = 1.6;        // side wall over the washer
top_t = 1.4;
head_cl = 0.6;     // over the head
groove = 0.8;      // silicone groove above the washer, out from the washer's radius
rib_w = 1.2; rib_in = 0.25;   // six ribs, reaching this far inside the head's radius
$fn = 96;

r1 = wd/2 + wall;                 // outside
h = wh + hh + head_cl + top_t;    // from the seat up
echo(str(size, ": cap ", 2*r1, " across, ", h, " tall above the seat"));

module cap() difference() {
  rotate_extrude() polygon([[0, 0], [r1, 0], [r1, h - 0.8], [r1 - 0.8, h], [0, h]]);
  // band over the washer: a 45 degree lead-in at the open end, then 0.25 mm undersize up to the washer's top;
  // above it the silicone groove, then a flat step in to the head's cavity (it faces up when printed)
  rotate_extrude() polygon([[0, -1], [wd/2 + 0.5, -1], [wd/2 + 0.5, 0], [wd/2 - squeeze, 0.75],
    [wd/2 - squeeze, wh], [wd/2 + groove, wh + groove], [wd/2 + groove, wh + 1.2],
    [hd/2 + 0.5, wh + 1.2], [hd/2 + 0.5, h - top_t], [0, h - top_t]]);
}
// six ribs inside, on the head's side
module ribs() intersection() {
  for (a = [0:60:359]) rotate(a) translate([hd/2 - rib_in, -rib_w/2, wh + 1.2]) cube([1, rib_w, h - top_t - wh - 1.19]);
  cylinder(r = r1 - 0.5, h = h);
}
module cap_full() { cap(); ribs(); }

if (part == "print") translate([0, 0, h]) rotate([180, 0, 0]) cap_full();
if (part == "section") difference() {
  union() {
    color("#F4F4F1") cap_full();
    color("#888") { cylinder(d = wd, h = wh); translate([0, 0, wh]) cylinder(d = hd, h = hh); }
  }
  translate([0, -50, -1]) cube(100);
}
