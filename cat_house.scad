// Cat Cottage (model files, OpenSCAD source, renders and documentation): https://github.com/nijaba/cat-house
// This work is licensed under the Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License (CC BY-NC-SA 4.0); see LICENSE.
// =====================================================================
//  Cat Cottage: a parametric outdoor cat house for 3D printing
//  Plain OpenSCAD (2021.01 or newer), no libraries.
//  Target printer: Bambu Lab H2D, single nozzle, 325 x 320 x 325 mm.
//
//  Units are mm. World axes: x = width (left/right), y = depth
//  (front is -y, back is +y), z = up. Floor top (the rib tops) is z = 0.
//
//  Render one part:   -D 'part="corner_fl"'   (see the list below)
//  Defaults assume a 40 x 40 cm (16 in) square cushion or a 40 cm round
//  pet bed, up to about 10 cm thick.
// =====================================================================

/* [What to render] */
// assembly, exploded, layout, or one printable part
part = "assembly"; // [assembly, exploded, layout, corner_fl, corner_fr, corner_bl, corner_br, roof_fl, roof_fr, roof_bl, roof_br, ridge_front, ridge_back, ridge_saddle, ridge_pair, ridge_beam, ridge_beam_end, ridge_beam_spacer, seam_cap, door_surround, door_inner_ring, tunnel_body, tunnel_roof, tunnel_ramp, tunnel_ramp_roof, tunnel_base, door_drill_jig, roof_drill_jig, leg, center_leg, bowtie_key, fence_house_cleat, fence_post_cleat, fence_standoff, tree_plate, support_bracket, landing, latch_keeper, latch_keeper_mirrored, latch_hook, latch_hook_mirrored, prop_rod, prop_socket, prop_bracket, prop_clip, window_retainer, hatch_frame, hatch_flap]
// Optional mount on one eave (long side) wall, so the door in the front gable stays reachable from the
// tree or fence. Anything but "none" adds bolt holes to the two corner modules on that side, drops the
// windows there and shortens the roof overhang on that side.
mount = "none"; // [none, tree, fence]
// Which eave wall carries the mount, seen from the front
mount_side = "right"; // [right, left]
// Preview only: show the cushion inside
show_cushion = true;
// Preview only: show the legs (you can use legs and a mount together)
show_legs = true;

/* [Cushion and interior] */
// Cushion width (x). 400 = 40 cm / 16 in square cushion or round bed
cushion_w = 400;
// Cushion depth (y)
cushion_d = 400;
// Preview only: cushion thickness
cushion_h = 80;
// Free space around the cushion
cushion_clear = 10;
// Interior height of the side walls above the floor
wall_h = 180;

/* [Shell] */
wt = 5;          // wall core thickness
slab_t = 5;      // floor slab thickness
rib_h = 8;       // floor ribs: the cushion sits on these, water drains under it; they also stiffen the floor
rib_w = 3;
rib_pitch = 35;
flange_d = 10;   // inner bolt flanges at the module seams
flange_t = 5;
gap = 0.15;      // half of the clearance at each seam
pitch = 30;      // roof pitch, degrees

/* [Siding and trim] */
relief = 3.5;    // how far trim boards stand proud of the wall core
clap = 2.5;      // lap-siding board butt thickness
clap_h = 20;     // lap-siding board height
batten_pitch = 25; // board-and-batten spacing in the gables
seam_cover = 12; // half-width of the batten that covers each seam
windows = true;  // decorative shuttered windows on the side walls

/* [Roof] */
roof_t = 6;
eave_ov = 50;    // overhang past the side walls
front_ov = 70;   // overhang past the front gable (shelters the door)
back_ov = 35;
shingle_e = 26;  // fish-scale shingle exposure
shingle_w = 30;
shingle_t = 2.6;
seam_h = 20;     // standing seam (20 mm makes it a rib that carries a 20 kg point load at mid-slope) that joins the front and back roof panels
seam_t = 4;
seam_cap = true;  // printed U-cap over each standing seam, so rain can't reach the joint from above
ridge_leg = 40;
ridge_t = 4;
rake_w = 14;

/* [Opening roof] */
// One roof slope lifts like a lid: a knuckle hinge on the other slope just below the ridge, and two
// hook latches on the gable ends. The lid is the slope away from the mount.
roof_hinge = true;
hinge_r = 5;         // knuckle radius
hinge_pin = 4.5;     // hole for a 4 mm stainless rod or M4 threaded rod
hinge_seg = 18;      // knuckle length
hinge_gap = 0.6;
hinge_stop = 134;    // stop-ear design angle: the lid comes to rest at about 117 degrees, past its ~111 degree balance point (126 stopped it at ~109; 2026-11-25)
latch_x = 150;       // keeper position from the centre line (on the lid side)
latch_pivot_x = 115; // hook pivot: the M4 hole in the gable wall (the turn button's until 2026-12-09)
latch_pivot_z = 204.5;
latch_press = 1.5;   // the hook draws the lid down this far onto its foam (at the pivot): half the 3 mm tape
latch_pin = [14, 45, 6.5]; // the keeper's pin: distance from the pivot, angle up from outboard, diameter
latch_track_r = 17.25; // outer wall of the hook's track (pin distance + radius). 0.5 less draws the lid down about 0.5 more
latch_nut_t = 3.2;   // sets the hook's distance from the wall (drawn as two plain M4 nuts; built as washer + nyloc + EPDM washer)
latch_pull = 3;      // how far the hook can lift off the pin (the first fitting's spring travel; used by the clash checks)
rib_u = 14;          // weather rib on the fixed slope, under the ridge cap, this far up-slope from the hinge axis
// Prop rod: a straight printed bar, hinged at the back corner of the lid-side wall, that props the lid at
// prop_angle. Stowed, it lies along that wall under the closed lid, in a clip on the front window's retainer bolt.
prop = true;          // preview only: draw it in the assembly (propped when open_angle is prop_angle, otherwise stowed)
// Below the ~117 the lid rests at on its stop ears and the ~111 balance point, so the lid's weight keeps the rod in
// compression; and below the ~109.5 stop of a house built before 2026-12-10, so it works on those too.
prop_angle = 100;
prop_s = 120;         // socket: the rod's head this far down the lid from the hinge axis' foot on the lid's underside
prop_w = 12;          // ... and this far below the underside
prop_pz = 158;        // pivot height; it sits 20 mm in from the wall, under the back eave corbel
prop_bar = 14;        // square bar, chamfered on its long edges
prop_chamfer = 2;
prop_stow = 1;        // stowed angle off the line of the wall, which keeps the bar 3 mm off the wall's middle joint
prop_ear_t = 7;       // socket's screw ears, under the screw head: an 11 mm screw then goes 4 mm into the 6 mm lid

/* [Ridge beam] */
// Optional beam inside the house, under the fixed slope's ridge edge. Nothing else carries the ridge at mid-span:
// the panels, the ridge caps and the standing seams all end at the same joint. A beam and two end plates
// (ridge_beam, 2 x ridge_beam_end), hung from the gable seam flanges on their z = 245 bolts.
ridge_beam = false;
rb_t = 6;            // beam web
rb_end_t = 5;        // end plates, between the seam flange and the beam
rb_len = 400;        // the beam alone fits the bed on the diagonal; with the drops to the bolts on it, it would not
rb_depth = [60, 41]; // underside below the apex: middle, ends
rb_fl = [14, 5];     // top flange under the roof panel: reach, thickness
rb_clear = 0.2;      // gap left under the roof panel; push the beam up against it before tightening
// spacers between the beam's tabs and the panel, for a roof that sits higher than the model (2026-12-08: the
// owner's fixed slope left an 8 mm gap at all four tabs). Measure the gap, set this 0.2 mm under it, print 4.
rb_spacer = 7.8;

/* [Escape hatch] */
// One-way flap in the back wall: the cat can push it open from inside; from outside it only closes
// harder against its frame. Magnets and a gasket keep wind from rattling or lifting it.
hatch = true;
hatch_w = 140;       // clear opening
hatch_h = 140;
hatch_x = -100;      // centre of the opening (left half of the back wall)
hatch_z0 = 25;       // sill height above the floor
hatch_gasket = 1.5;  // closed-cell foam tape between the frame and the flap: 1/16" nominal (sets the hinge position)
// air left over the tape when the flap is shut (2026-12-07): with none, the magnets couldn't squeeze tape that came
// a little over 1.5 mm, plus the hinge rod's play, and the flap wouldn't close. Only the flap moved; the frame's hinge
// lugs are where they were, so an installed frame keeps working.
hatch_air = 0.5;
hatch_magnet = [6.3, 3.2]; // pocket for 6 x 3 mm neodymium discs (use [8.3, 3.2] for 8 x 3 if wind lifts the flap)

/* [Peek window] */
// The windows are glazed, so you can see the cushion from outside.
peek_window = true;
peek_all = true;     // true: glaze every window (2 when mounted, 4 on legs); false: only the front one on the lid side
pane_alpha = 0.45;   // preview only: pane transparency
pane_t = 2;          // 2 mm UV-stable polycarbonate, cut to (win_w + 7) x (win_h + 7)
print_supports = true; // breakaway combs under the window heads, hatch top and door top, printed with the corners
bk_gap = 0.3;       // air gap between a comb and the surface it holds: one 0.30 mm layer
bk_t = 1.2;         // rib and spine thickness: two 0.6 mm lines
bk_pitch = 7;       // rib spacing: the surface bridges this far between ribs
bk_side = 1;        // clearance from the sides of the opening, so the slicer keeps the outlines apart
bk_ramp_top = 1.5;  // solid top of the ramp windows' combs, under their sloped ceilings
bk_tab_h = 0.6;     // tabs the comb stands on: two layers, snipped off afterwards
bk_tabs = true;     // false only for the clearance check
open_angle = 0;      // preview only: show the lid opened by this many degrees
hatch_open_angle = 0; // preview only: show the escape flap opened by this many degrees

/* [Entrance] */
door_d = 160;      // clear opening, fine for a 5 kg cat
door_sill = 40;    // sill height above the floor: keeps splash and the cushion in
surround_w = 28;
hood_depth = 45;   // rain hood over the entrance
sill_depth = 28;   // outside step / drip ledge
// Optional cornered entrance tunnel: replaces the door surround. The cat goes in at a mouth facing the
// mount side (on the landing when mounted), turns a corner and reaches the door, so wind can't drive rain
// straight in. Its roof slopes down towards the mouth to pass under the house's front overhang.
door_tunnel = false;
tun_wi = 150;       // inside width (out from the wall)
tun_t = 4;          // wall thickness
tun_floor_t = 6;    // floor thickness (20 kg on one spot past the landing's edge: see STRUCTURAL.md)
tun_roof_t = 6;     // roof plate under the shingles (a cat jumping onto it)
tun_end = -90;      // closed end, outer face (x, mount side positive); keeps clear of the roof-latch hook
tun_run = 150;      // mouth (x): 150 keeps it dry up to 22 mph wind from any side (see RAIN.md)
tun_z0 = 204;       // top of the walls at the house wall, above the door centre line
tun_ax = 9;         // roof slope down towards the mouth (degrees)
tun_ay = 3;         // and outwards
tun_dir = "mount";  // [mount, away] mouth towards the mount (post or tree: the cat comes along the landing),
                    // or away from it (a wall: the landing moves to the free side and runs past the corner as a porch)
tun_ground = mount == "none";   // on legs the tunnel is a landing on a vaulted base plus a ramp to the ground; mounted, it sits on the landing ledge
tun_step_x = 90;                // on legs: where the landing ends and the ramp starts, just past the door
tun_ramp_a = 27;                // on legs: ramp angle down to the ground (its underside meets the ground at tun_ramp_end)
tun_ramp_lip = 1;               // on legs: the ramp starts this far below the landing, so water runs off the landing onto it
tun_land_tilt = 1.5;            // on legs: the landing's top falls this much (degrees) towards the ramp, away from the door, so water drains
tun_ramp_end = 300;             // on legs: the ramp's mouth (x)
tun_ramp_ax = 20;               // on legs: the ramp roof's slope, steeper so it passes under the house's eave
tun_base_post = [26, 22];       // on legs, the base under the landing: pillar size (along the house, out from it)
tun_base_foot = 46;             // and the flared feet: width on the ground
tun_base_foot_h = 14;           //   and height of the flare (45 degrees or steeper)
tun_base_crown = 4;             // thickness left over the vaults' crown
tun_base_inset = 1;             // the base stands this far in from the landing's faces (a drip edge)
tun_base_spring = 26;           // height above the ground where the arches leave the pillars
tun_bolt_a = 40;                // the tunnel's four house bolts sit on the door's bolt circle, this many degrees above and below the horizontal
tun_bolt_slot = 2;              // on legs, their holes in the landing box are upright slots, +/- this much
tun_fit = 0.4;                  // gap left between the box and the ramp at the joint
tun_siding = true;              // siding grooves and window trim on the tunnel's outer wall, to match the house
tun_windows = tun_ground;       // clear 2 mm polycarbonate windows in the outer wall (on legs: 70 x 80 openings, panes 78 wide x 88 tall); on by default for the on-legs tunnel
tun_lintel_z = 155; // underside of the lintel over the mouth (mouth clear height = this - door_sill - tun_floor_t)

/* [Legs and floor] */
leg_h = 60;
leg_foot_d = 84;     // wide foot for sand or soft soil (0 = the original narrow foot); 84 clears the tunnel's ramp
drain_d = 6;

/* [Mount] */
rail_len = 300;
// French cleat: the house cleat (on the house) hooks over the mount cleat (on the fence, or on the tree plate).
// Stack from the house wall to the mounting surface:
cleat_t = 30;
cleat_zh = 110;      // top of the 45 degree bevel at the house side
cleat_top = 148;     // top of the house cleat (just under the eave louvres)
standoff_z = [2, 46]; // lower standoff that bears on the mounting surface
cleat_bolt_z = [120, 138];
standoff_bolt_z = [12, 36];
lock_xs = [-95, 95]; // lock screws from inside: top through the house cleat, bottom through the standoff
lock_z = [129, 24];
tree_back_t = 25;    // tree plate backing behind the cleat; V-groove and strap channels on its back
tree_plate_bottom = -160; // the plate runs below the house so the support brackets can bolt to it
strap_w = 26;        // 25 mm ratchet strap or hose clamps
strap_t = 6;
// Support brackets under the floor when mounted (required): see STRUCTURAL.md
show_brackets = true;
brackets = "steel";  // [steel, printed] bought steel shelf brackets, or the printable support_bracket (print 2)
bracket_arm = 305;   // 12 in shelf bracket
bracket_leg = 200;   // 8 in
pb_arm = 300;        // printed bracket: arm length from the mounting surface
pb_leg = 200;        // upright height under the floor
pb_flange = 12;      // thickness of the arm and upright flanges
pb_w = 36;           // flange width (the print height)
pb_web = 7;          // web on one side of the flanges
bracket_screw_z = [-40, -95, -145]; // screws or M5 bolts through the upright (matches the tree plate)
bracket_bolt_d = [220, 280];        // M6 bolts up through the floor's centre-leg holes, from the mounting surface
mount_eave_ov = 15; // roof overhang on the mount side, so the eave clears the post or trunk
// L-shaped landing ledge at door-sill height, from beside the mount around the front corner to the door
landing = true;      // only used when mount is not "none"
landing_w = 95;      // walking width
landing_t = 8;
landing_x0 = 8;      // runs to the middle of the door (the lowest point of the opening); replaces the door step
// the ledge ends flush with the mounting surface (wall, fence board, post or trunk), never past it

/* [Hardware clearances] */
m4 = 4.5;
m5 = 5.5;
m6 = 6.5;
pilot = 3.4;       // for #8 / 4.2 mm stainless self-tapping screws
screw_clear = 4.8;

/* [Printer] */
bed = [325, 320, 325]; // Bambu Lab H2D, single nozzle

/* [Hidden] */
$fn = 48;
iw = cushion_w + 2*flange_d + cushion_clear;   // interior width
idp = cushion_d + 2*flange_d + cushion_clear;  // interior depth
hx = iw/2 + wt;
hy = idp/2 + wt;
zb = -(slab_t + rib_h);
tp = tan(pitch);
function roof_z(x) = wall_h + (hx - abs(x))*tp;
apex = roof_z(0);
x_eave = hx + eave_ov;
yf = -(hy + front_ov);
yb = hy + back_ov;
ysplit = (yf + yb)/2;
door_r = door_d/2;
door_z = door_sill + door_r;
R_out = door_r + surround_w;
// per-side eave (the mount side gets a short overhang)
mount_sx = mount_side == "left" ? -1 : 1;
function eave_of(sx) = (mount != "none" && sx == mount_sx) ? mount_eave_ov : eave_ov;
function xe(e) = hx + e;
function ze(e) = wall_h - e*tp;
function Lu_e(e) = (xe(e) + roof_t + shingle_t)/cos(pitch) + 2;
function Lsh_e(e) = xe(e)/cos(pitch) - ridge_leg - 4;
function u_ridge_e(e) = Lsh_e(e) + 4 + ridge_leg/2;
function roof_len_e(e) = (xe(e) + roof_t*sin(pitch))/cos(pitch) + 1;
landing_on = landing && mount != "none";
landing_bolt_xs = [115, 165, 201];
// the side the landing (and the tunnel's mouth) is on
entry_sx = (door_tunnel && tun_dir == "away") ? -mount_sx : mount_sx;
landing_x_end = entry_sx == mount_sx ? hx + cleat_t - 1 : hx + 80;   // away from a wall it runs past the corner as a porch
landing_bolt_z = 26;
lid_sx = mount != "none" ? -mount_sx : -1;   // the slope that opens
hinge_sx = -lid_sx;                           // the slope that carries the hinge
hinge_on = roof_hinge;
function u_ax() = Lsh_e(eave_of(hinge_sx)) + 6;
w_ax = roof_t + hinge_r + 0.5;
// knuckle segments along one ridge-cap length: [start, end, owner] with owner 0 = fixed panel, 1 = lid (cap)
function hinge_segs(v0, v1) = let(n0 = floor((v1 - v0 - 20 + hinge_gap)/(hinge_seg + hinge_gap)),
    n = n0 % 2 == 1 ? n0 : n0 - 1, len = n*(hinge_seg + hinge_gap) - hinge_gap, a = (v0 + v1 - len)/2)
  [for (i = [0 : n - 1]) [a + i*(hinge_seg + hinge_gap), a + i*(hinge_seg + hinge_gap) + hinge_seg, i % 2]];
function win_on(f) = windows && !(mount != "none" && f == (mount_sx > 0 ? 2 : 3));
rib_xs = [for (k = [1:30]) if (5 + k*rib_pitch < iw/2 - 6) 5 + k*rib_pitch];
leg_xy = [iw/2 - 35, idp/2 - 35];
key_xk = iw/4;
key_yk = idp/4;
vz0 = wall_h + 14;          // bottom of the gable louvres
win_zc = 85;
win_w = 70;
win_h = 90;
mount_holes = mount != "none";
// roof screws for the left slope (mirrored for the right): gable cores, then eave corbels
// (70: a third gable screw higher up on the fixed slope, the owner's request 2026-12-07; clash-checked clear of the
// ridge caps, the lid and its latch keepers through the lid's whole swing. 40 is used only without a hinge: on the
// fixed slope it would sit under the ridge cap's knuckles)
roof_screws_left = concat(
  [for (s = [40, 70, 140, 195], sy = [-1, 1]) [-s, sy*(idp/2 + 1.5)]],
  [for (y = [-(idp/2 - 40), -35, 35, idp/2 - 40]) [-(hx - wt/2), y]]
);
corbel_ys = [-(idp/2 - 40), -35, 35, idp/2 - 40];
rail_xs = [-130, -60, 60, 130];

// ---- fit checks ------------------------------------------------------
module_h = apex - zb;
module_w = hx + relief + 4 + seam_cover;
roof_len = (x_eave + (roof_t)*sin(pitch))/cos(pitch) + 1;
roof_dep = (yb - yf)/2;
assert(module_h <= bed[2], str("Corner modules are ", module_h, " mm tall; the bed allows ", bed[2]));
assert(module_w <= bed[1], str("Corner modules are ", module_w, " mm wide; the bed allows ", bed[1]));
assert(roof_len <= bed[0] && roof_dep <= bed[1], str("Roof panels are ", roof_len, " x ", roof_dep));
echo(str("Interior ", iw, " x ", idp, " mm; corner module ", module_w, " x ", module_w, " x ", module_h,
         " mm; roof panel ", roof_len, " x ", roof_dep, " mm"));

// =====================================================================
//  Helpers
// =====================================================================
module slope_frame(e = eave_ov) translate([-xe(e), 0, ze(e)]) rotate([0, -pitch, 0]) children();
module unslope_left(e = eave_ov) rotate([0, pitch, 0]) translate([xe(e), 0, -ze(e)]) children();
module unslope_right(e = eave_ov) rotate([0, -pitch, 0]) translate([-xe(e), 0, -ze(e)]) children();
// mount frame: local y = outward from the mount wall, local x = along it
// frame of the slope on world side sx (-1 left, +1 right): local u up the slope, w out of the roof
module side_frame(sx) scale([sx < 0 ? 1 : -1, 1, 1]) slope_frame(eave_of(sx)) children();
module mount_xf() translate([mount_sx*hx, 0, 0]) rotate([0, 0, mount_sx > 0 ? -90 : 90]) children();
module screw_xf(p) translate([p[0], p[1], roof_z(p[0])]) rotate([0, -pitch, 0]) children();

// Face frame: local x = along the wall, local y = outward, z = up.
// f: 0 front, 1 back, 2 right, 3 left
module face_xf(f) {
  if (f == 0) translate([0, -hy, 0]) rotate([0, 0, 180]) children();
  if (f == 1) translate([0, hy, 0]) children();
  if (f == 2) translate([hx, 0, 0]) rotate([0, 0, -90]) children();
  if (f == 3) translate([-hx, 0, 0]) rotate([0, 0, 90]) children();
}
function face_len(f) = f < 2 ? 2*hx : 2*hy;

// prism along local x, centred, section given as [outward, z] points
module prism_a(len, pts) translate([-len/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(len) polygon(pts);

module teardrop2d(r) intersection() {
  hull() { circle(r, $fn = 120); translate([0, r*sqrt(2)]) square(0.01, center = true); }
  translate([-2*r, -2*r]) square([4*r, 3*r]);
}

// slanted louvre slot through a wall (outside opening lower than inside). The slats slope at about 56 degrees,
// steeper than 45, because their thin undersides sagged at 45 degrees on the first corners (2026-11-27).
louvre_k = 1.5;  // rise per mm of depth: tan of the slats' angle from horizontal
module louvre(a0, w, z0, h)
  multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [0, -louvre_k, 1, 0], [0, 0, 0, 1]])
    translate([a0, -wt - 1, z0]) cube([w, wt + relief + 4, h]);

module bowtie2d() polygon([[-25, -15], [0, -8], [25, -15], [25, 15], [0, 8], [-25, 15]]);

module envelope() rotate([90, 0, 0]) linear_extrude(height = 1200, center = true)
  polygon([[-500, zb - 60], [500, zb - 60], [500, roof_z(500)], [0, apex], [-500, roof_z(500)]]);

module quadrant(sx, sy)
  translate([sx > 0 ? gap : -600, sy > 0 ? gap : -600, -200]) cube([600 - gap, 600 - gap, 900]);

// =====================================================================
//  House body (whole house, before it is cut into four corner modules)
// =====================================================================
module shell() difference() {
  translate([-hx, -hy, zb]) cube([2*hx, 2*hy, apex - zb + 10]);
  translate([-iw/2, -idp/2, zb + slab_t]) cube([iw, idp, 600]);
}

module ribs() for (s = [-1, 1], x = rib_xs)
  translate([s*x - rib_w/2, -idp/2, zb]) cube([rib_w, idp, slab_t + rib_h]);

// sloped seats under the roof, inside the gables (45 degree undersides print without support)
module rafters() for (sx = [-1, 1], sy = [-1, 1]) scale([sx, sy, 1])
  translate([-hx, 0, wall_h]) rotate([0, -pitch, 0]) rotate([90, 0, 90])
    linear_extrude(hx/cos(pitch) + 2)
      polygon([[-idp/2 - 1, 1], [-idp/2 + 20, 1], [-idp/2 - 1, -21]]);

module wall_plates() {
  x3 = hx - wt - 16; z3 = roof_z(x3);
  for (sx = [-1, 1]) scale([sx, 1, 1]) rotate([90, 0, 0]) linear_extrude(height = idp, center = true)
    polygon([[x3, z3 + 2], [x3, z3], [hx - wt, z3 - 16], [hx - 0.5, z3 - 16], [hx - 0.5, wall_h + 2]]);
  // deeper corbels where the eave screws go in
  xc = hx - wt - 50; zc = roof_z(xc);
  for (sx = [-1, 1], y = corbel_ys) scale([sx, 1, 1]) translate([0, y, 0]) rotate([90, 0, 0])
    linear_extrude(height = 24, center = true)
      polygon([[xc, zc + 2], [xc, zc], [hx - wt, zc - 50], [hx - 0.5, zc - 50], [hx - 0.5, wall_h + 2]]);
}

// V-groove lap boards: the 45 degree chamfers print without support and read as shadow lines
module clapboards(len, ztop)
  for (z0 = [zb : clap_h : ztop])
    prism_a(len, [[0, z0], [0.4, z0], [clap, z0 + clap - 0.4], [clap, z0 + clap_h - clap + 0.4],
                  [0.4, z0 + clap_h], [0, z0 + clap_h]]);

module gable_battens(len)
  for (a = [-floor(len/2/batten_pitch)*batten_pitch : batten_pitch : len/2])
    translate([a - 2, 0, wall_h]) cube([4, 2, apex - wall_h + 10]);

module belt(len)
  prism_a(len + 2*relief, [[0, wall_h - relief], [relief, wall_h], [relief, wall_h + 8], [0, wall_h + 8 + relief]]);

module base_band(len)
  prism_a(len + 2*relief, [[0, zb], [relief, zb], [relief, zb + 14], [0, zb + 14 + relief]]);

module corner_trims(f, len) for (s = [-1, 1])
  translate([s > 0 ? len/2 - 22 : -len/2 - relief, 0, zb])
    cube([22 + relief, relief, (f < 2 ? wall_h : wall_h + 10) - zb]);

module window_clear(ac) translate([ac - 76, 0.01, win_zc - win_h/2 - 14]) cube([152, 12, win_h + 36]);

module window(ac) {
  zt = win_zc + win_h/2 + 6;
  zs = win_zc - win_h/2 - 6;
  difference() {
    translate([ac - win_w/2 - 6, 0, zs]) cube([win_w + 12, relief, win_h + 12]);
    translate([ac - win_w/2, -1, win_zc - win_h/2]) cube([win_w, 10, win_h]);
  }
  translate([ac - 2, 0, win_zc - win_h/2]) cube([4, 2.5, win_h]);
  translate([ac - win_w/2, 0, win_zc - 2]) cube([win_w, 2.5, 4]);
  // drip cap: sloped top sheds water, 45 degree underside
  translate([ac, 0, 0]) prism_a(win_w + 24, [[0, zt - 5], [5, zt], [5, zt + 3], [0, zt + 8]]);
  // sill: top slopes away from the wall
  translate([ac, 0, 0]) prism_a(win_w + 20, [[0, zs - 7], [7, zs], [0, zs + 3]]);
  // shutters with louvre grooves; each groove's top slopes at 45 degrees so it prints without sagging
  for (s = [-1, 1]) translate([ac + s*(win_w/2 + 6 + 3 + 14) - 14, 0, win_zc - win_h/2])
    difference() {
      cube([28, 2.5, win_h]);
      for (gz = [6 : 7 : win_h - 8]) translate([14, 0, 0])
        prism_a(22, [[1.5, gz], [3.5, gz], [3.5, gz + 3], [1.5, gz + 1]]);
    }
}

module vent_clear(ac) translate([ac - 30, 0.01, vz0 - 6]) cube([60, 12, 52]);

module vent_frame(ac) {
  difference() {
    translate([ac - 24, 0, vz0 - 4]) cube([48, relief, 38.5]);
    translate([ac - 20, -1, vz0]) cube([40, 10, 30.5]);
  }
  translate([ac, 0, 0]) prism_a(56, [[0, vz0 + 34.5 - 5], [5, vz0 + 34.5], [0, vz0 + 34.5 + 6]]);
}

module face_dressing(f) {
  len = face_len(f);
  difference() {
    union() {
      clapboards(len, f < 2 ? wall_h : wall_h + 10);
      if (f < 2) { gable_battens(len); belt(len); }
      base_band(len);
      corner_trims(f, len);
    }
    if (f >= 2 && win_on(f)) for (ac = [-hy/2, hy/2]) window_clear(ac);
    if (f == 1) for (ac = [-75, 75]) vent_clear(ac);
  }
  if (f >= 2 && win_on(f)) for (ac = [-hy/2, hy/2]) window(ac);
  if (f == 1) for (ac = [-75, 75]) vent_frame(ac);
}

module body() union() {
  shell();
  ribs();
  rafters();
  wall_plates();
  for (f = [0:3]) face_xf(f) face_dressing(f);
}

// =====================================================================
//  Corner modules
// =====================================================================
module seam_parts(sx, sy) {
  // side seam flange (y = 0)
  translate([sx > 0 ? iw/2 - flange_d : -iw/2 - 0.5, sy > 0 ? gap : -gap - flange_t, zb])
    cube([flange_d + 0.5, flange_t, wall_h - 20 - zb]);
  // front/back seam flange (x = 0)
  translate([sx > 0 ? gap : -gap - flange_t, sy > 0 ? idp/2 - flange_d : -idp/2 - 0.5, zb])
    cube([flange_t, flange_d + 0.5, apex - zb + 5]);
  // floor seam ribs
  translate([sx > 0 ? gap : -gap - rib_w, sy > 0 ? 0 : -idp/2, zb]) cube([rib_w, idp/2, slab_t + rib_h]);
  translate([sx > 0 ? 0 : -iw/2, sy > 0 ? gap : -gap - rib_w, zb]) cube([iw/2, rib_w, slab_t + rib_h]);
  // leg bosses
  translate([sx*leg_xy[0], sy*leg_xy[1], zb]) cylinder(d = 24, h = slab_t + rib_h);
  translate([sx*30, sy*30, zb]) cylinder(d = 18, h = slab_t + rib_h);
  // seam battens: left modules cover the front/back seams, front modules cover the side seams
  if (sx < 0) translate([-seam_cover, sy < 0 ? -hy - relief : hy, zb])
    cube([2*seam_cover, relief, apex - zb + 10]);
  if (sy < 0) translate([sx < 0 ? -hx - relief : hx, -seam_cover, zb])
    cube([relief, 2*seam_cover, wall_h + 10 - zb]);
}

function drain_pts(sx, sy) = [
  for (x = [5 + rib_pitch/2 : rib_pitch : iw/2 - 8], y = [20 : 35 : idp/2 - 8])
    if (norm([x - leg_xy[0], y - leg_xy[1]]) > 18 && norm([x - 30, y - 30]) > 16
        && !(abs(x - key_xk) < 22 && y < 32) && !(abs(y - key_yk) < 22 && x < 32))
      [sx*x, sy*y]
];

module door_cut() translate([0, -hy, door_z]) rotate([90, 0, 0])
  linear_extrude(height = 80, center = true) teardrop2d(door_r + 4);

module module_cuts(sx, sy) {
  if (sy < 0) {
    door_cut();
    // the door ring's six bolt holes through the wall core (2026-12-04: they were missing, so the door surround, the
    // inner ring and the tunnel could not be bolted without drilling); each corner cuts the ones on its side
    for (a = [0 : 60 : 300]) translate([(door_r + 14)*cos(a), -hy - relief - 1, door_z + (door_r + 14)*sin(a)])
      rotate([-90, 0, 0]) cylinder(d = m4, h = relief + wt + 2, $fn = 16);
    // and the on-legs tunnel's four (2026-12-05), on the same circle; the door surround or the tunnel's boss covers
    // whichever set is not used
    for (b = tun_bolts) translate([b[0], -hy - relief - 1, b[1]]) rotate([-90, 0, 0]) cylinder(d = m4, h = relief + wt + 2, $fn = 16);
    // clear the siding where the door surround sits
    translate([0, -hy - 0.01, door_z]) rotate([90, 0, 0]) cylinder(r = R_out + 2, h = relief + 8, $fn = 120);
    // clear the inner flange where the inner ring sits
    translate([0, -idp/2 + 0.01, door_z]) rotate([-90, 0, 0]) cylinder(r = R_out + 2, h = flange_d + 1, $fn = 120);
    // 45 degree undersides where the seam flange and (left modules) the seam batten resume above the door,
    // so neither starts as a flat overhang at the seam
    let(ct = door_z + R_out + 2) {
      translate([-gap - flange_t - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(2*(gap + flange_t + 1))
        polygon([[-idp/2 - 0.6, ct - 1], [-idp/2 + flange_d + 1.5, ct - 1], [-idp/2 + flange_d + 1.5, ct + flange_d + 1.5],
                 [-idp/2 - 0.6, ct - 0.6]]);
      if (sx < 0) translate([0, -hy + 0.01, 0]) rotate([90, 0, 0]) linear_extrude(relief + 1)
        polygon([[0, ct - 1], [seam_cover + 1, ct - 1], [seam_cover + 1, ct + seam_cover + 1], [0, ct]]);
    }
  }
  if (sy > 0) face_xf(1) for (ac = [-75, 75], i = [0:4]) louvre(ac - 20, 40, vz0 + i*6.5, 3.5);
  face_xf(sx > 0 ? 2 : 3) for (ac = [-hy/2, hy/2], i = [0:2]) louvre(ac - 30, 60, 151 + i*6.5, 3.5);
  // floor drains
  for (p = drain_pts(sx, sy)) translate([p[0], p[1], zb - 1]) cylinder(d = drain_d, h = slab_t + 2, $fn = 16);
  // bowtie key pockets
  for (s = [-1, 1]) {
    translate([0, s*key_yk, zb - 1]) linear_extrude(slab_t + rib_h + 2) offset(delta = 0.15) bowtie2d();
    translate([s*key_xk, 0, zb - 1]) rotate([0, 0, 90]) linear_extrude(slab_t + rib_h + 2) offset(delta = 0.15) bowtie2d();
  }
  // leg bolts, countersunk from inside
  for (p = [[sx*leg_xy[0], sy*leg_xy[1]], [sx*30, sy*30]]) translate([p[0], p[1], 0]) {
    translate([0, 0, zb - 1]) cylinder(d = m6, h = 20);
    translate([0, 0, -3.5]) cylinder(d1 = m6, d2 = 13.5, h = 3.51);
  }
  // seam bolts (2026-12-06, from the owner's assembly: 2 per side seam, 2 at the front, 3 at the back were plenty;
  // the old top one at z = 280 had no room for a nut between the rafters, so it is gone at both gables)
  for (z = [25, 135]) translate([sx*(iw/2 - flange_d/2), 0, z]) rotate([90, 0, 0]) cylinder(d = m4, h = 30, center = true);
  // (z = 255: the ridge beam end plate's second bolt, 2026-12-07; empty without the beam)
  for (z = (sy < 0 ? [5, 245, 255] : [5, 125, 245, 255]))
    translate([0, sy*(idp/2 - flange_d/2), z]) rotate([0, 90, 0]) cylinder(d = m4, h = 30, center = true);
  // pilot holes for the roof screws
  for (s = [-1, 1], p = roof_screws_left) scale([s, 1, 1]) screw_xf(p) translate([0, 0, -22]) cylinder(d = pilot, h = 23, $fn = 16);
  // room for the neighbour's seam batten
  if (sx > 0) translate([-0.01, sy < 0 ? -hy - 12 : hy + 0.01, zb - 1]) cube([seam_cover + 0.4, 12 - 0.01, 600]);
  if (sy > 0) translate([sx > 0 ? hx + 0.01 : -hx - 12, -0.01, zb - 1]) cube([12 - 0.01, seam_cover + 0.4, 600]);
  // glazed peek window: opening through the wall core, a pocket for the pane on the inside, 4 clamp bolts
  if (peek_on(sx, sy)) face_xf(sx < 0 ? 3 : 2) let(ac = peek_ac(sx, sy)) {
    translate([ac - win_w/2, -wt - 1, win_zc - win_h/2]) cube([win_w, wt + 1.01, win_h]);
    translate([ac - win_w/2 - 4, -wt - 1, win_zc - win_h/2 - 4]) cube([win_w + 8, 1 + pane_t, win_h + 8]);
    for (dx = [-1, 1], dz = [-1, 1]) translate([ac + dx*(win_w/2 + 3), -wt - 1, win_zc + dz*(win_h/2 - 10)])
      rotate([-90, 0, 0]) cylinder(d = 3.4, h = wt + relief + 3, $fn = 12);
  }
  // escape hatch: opening, flat pad for the frame, frame bolts
  if (hatch && sy > 0 && sx * hatch_x > 0) {
    // opening with 45 degree top corners, hidden behind the frame: its 98 mm top stands on a breakaway comb (print_supports)
    translate([0, hy + 19, 0]) rotate([90, 0, 0]) linear_extrude(wt + 20)
      polygon([[hx0, hatch_z0], [hx1, hatch_z0], [hx1, hz1 - 21], [hx1 - 21, hz1], [hx0 + 21, hz1], [hx0, hz1 - 21]]);
    translate([hf[0] - 1, hy + 0.01, hatch_z0 - 13]) cube([hf[1] - hf[0] + 2, 12, hz1 + 23 - (hatch_z0 - 13)]);
    for (b = hatch_bolts) translate([b[0], hy - wt - 1, b[1]]) rotate([-90, 0, 0]) cylinder(d = m4, h = wt + 10, $fn = 16);
  }
  // latch-hook pivots on the lid side of both gables
  if (hinge_on && sx == lid_sx) translate([sx*latch_pivot_x, sy*hy, latch_pivot_z]) rotate([90, 0, 0])
    cylinder(d = m4, h = 3*wt + 10, center = true, $fn = 16);
  // landing ledge: flat pads and bolt holes on the front-corner module of the mount side
  if (landing_on && sx == entry_sx && sy < 0) scale([entry_sx, 1, 1]) {
    translate([76, -hy - 15, zb - 1]) cube([hx + 20 - 76, 15 - 0.01, door_sill + 1 - zb + 1]);
    for (x = landing_bolt_xs) translate([x, -hy - 10, landing_bolt_z]) rotate([-90, 0, 0]) cylinder(d = m5, h = wt + 20, $fn = 16);
  }
  // mount on the eave wall: flat pads for the house cleat and the standoff, bolt and lock-screw holes
  if (mount_holes && sx == mount_sx) mount_xf() {
    for (b = [[standoff_z[0] - 1, standoff_z[1] + 1], [cleat_zh - 1, cleat_top + 1]])
      translate([-rail_len/2 - 2, 0.01, b[0]]) cube([rail_len + 4, 12, b[1] - b[0]]);
    for (x = rail_xs, z = concat(cleat_bolt_z, standoff_bolt_z)) translate([x, -wt - 1, z]) rotate([-90, 0, 0]) cylinder(d = m5, h = wt + 20);
    for (x = lock_xs, z = lock_z) translate([x, -wt - 1, z]) rotate([-90, 0, 0]) cylinder(d = 5.2, h = wt + 20);
  }
}

module corner(sx, sy) difference() {
  union() {
    intersection() { body(); quadrant(sx, sy); envelope(); }
    intersection() { seam_parts(sx, sy); envelope(); }
  }
  module_cuts(sx, sy);
}

// =====================================================================
//  Roof
// =====================================================================
module shingles(vA, vB, Lsh) {
  r = (shingle_w - 2)/2;
  for (k = [0 : ceil(Lsh/shingle_e) - 1]) {
    u0 = k*shingle_e;
    u1 = min((k + 1)*shingle_e + r, Lsh);
    if (u1 > u0 + 1) intersection() {
      hull() {
        translate([u0, vA, roof_t - 0.01]) cube([0.01, vB - vA, shingle_t]);
        translate([u1 - 0.01, vA, roof_t - 0.01]) cube([0.01, vB - vA, 0.6]);
      }
      translate([0, 0, roof_t - 0.1]) linear_extrude(shingle_t + 0.2) intersection() {
        translate([u0, vA]) square([u1 - u0, vB - vA]);
        for (j = [-1 : ceil((vB - vA)/shingle_w) + 1]) hull() {
          vc = vA + (j + (k % 2)*0.5)*shingle_w;
          translate([u0 + r, vc]) circle(r = r, $fn = 32);
          translate([u0 + r, vc - r]) square([shingle_e + 0.01, 2*r]);
        }
      }
    }
  }
}

module panel_local(v0, v1, front, e, holes = true) {
  Lu = Lu_e(e);
  Lsh = Lsh_e(e);
  vA = front ? v0 + rake_w : v0 + seam_t;
  vB = front ? v1 - seam_t : v1 - rake_w;
  translate([0, v0, 0]) cube([Lu, v1 - v0, roof_t]);
  shingles(vA, vB, Lsh);
  // rake board along the gable edge
  translate([0, front ? v0 : v1 - rake_w, roof_t - 0.01]) cube([Lsh, rake_w, shingle_t + 1]);
  // standing seam
  difference() {
    translate([0, front ? v1 - seam_t : v0, roof_t - 0.01]) hull() {
      translate([6, 0, 0]) cube([Lsh - 8, seam_t, seam_h]);
      cube([1, seam_t, 2]);
    }
    // the top corner at the ridge end is chamfered (2026-12-10): square, it touched the lid's ridge caps at 117 degrees
    let(T = roof_t - 0.01 + seam_h, c = seam_chamfer) translate([0, (front ? v1 - seam_t : v0) + seam_t + 1, 0]) rotate([90, 0, 0])
      linear_extrude(seam_t + 2) polygon([[Lsh - 2 - c, T + 1], [Lsh - 2 - c, T], [Lsh - 2, T - c], [Lsh - 1, T - c], [Lsh - 1, T + 1]]);
    if (holes) for (u = [40, Lsh/2, Lsh - 30]) translate([u, front ? v1 : v0, roof_t + 10])
      rotate([90, 0, 0]) cylinder(d = m4, h = 3*seam_t, center = true);
  }
}

// Seam cap (slope frame): an inverted U that slips over the two upstands of a standing seam and is held by
// the seam's own bolts. With a silicone bead between the upstands that makes two seals in a row.
seam_cap_cl = 0.15;   // was 0.4: the test print measured 0.8 mm of play in total (2026-11-25)
seam_cap_wall = 2;
// The caps end this far up-slope of their top bolt's centre (2026-12-10; they were 30.15, past the upstands' end).
// Full length, the fixed slope's cap stopped the lid at 109.5 degrees, before it reached balance: its top end, 28 mm
// above the panel, met the lid's ridge caps coming over. Ending 20 past the bolt (8 short of the upstands' end) it
// clears them up to the stop ears at about 117. Both slopes and the mounted size get it: one part fits either side.
// The bare upstand ends get a silicone fillet (README, assembly), and their top corner a 3 mm chamfer (seam_chamfer).
seam_cap_end = 20;
seam_chamfer = 3;
function seam_cap_zb() = roof_t + shingle_t + 0.6;   // walls stop just above the shingles
module seam_profile(Lsh) polygon([[0, roof_t], [0, roof_t + 2], [1, roof_t + 2], [6, roof_t + seam_h], [Lsh - 2, roof_t + seam_h], [Lsh - 2, roof_t]]);
module seam_cap_local(e) {
  Lsh = Lsh_e(e);
  hi = seam_t + gap + seam_cap_cl;   // inner half-width
  module ext(w) translate([0, ysplit, 0]) rotate([90, 0, 0]) linear_extrude(2*w, center = true) children();
  difference() {
    intersection() {
      ext(hi + seam_cap_wall) offset(r = seam_cap_cl + seam_cap_wall, $fn = 16) seam_profile(Lsh);
      translate([-50, ysplit - 50, seam_cap_zb()]) cube([Lsh - 30 + seam_cap_end + 50, 100, 100]);
    }
    ext(hi) offset(delta = seam_cap_cl) seam_profile(Lsh);
    for (u = [40, Lsh/2, Lsh - 30]) translate([u, ysplit, roof_t + 10]) rotate([90, 0, 0]) cylinder(d = m4 + 0.2, h = 40, center = true, $fn = 16);
  }
}
module seam_cap_print(e) {
  W = seam_t + gap + seam_cap_cl + seam_cap_wall;
  wtop = roof_t + seam_h + seam_cap_cl + seam_cap_wall;
  translate([seam_cap_cl + seam_cap_wall, ysplit + W, wtop]) rotate([180, 0, 0]) seam_cap_local(e);
}

function ridge_hole_vs(front) = front ? [yf + 30, (yf + ysplit)/2, ysplit - 14] : [ysplit + 14, (ysplit + yb)/2, yb - 30];

// holes = false only for the open-lid preview, where OpenSCAD's preview mis-draws the holed underside
module roof_panel(sx, sy, holes = true) {
  front = sy < 0;
  v0 = front ? yf : ysplit + gap;
  v1 = front ? ysplit - gap : yb;
  e = eave_of(sx);
  is_lid = hinge_on && sx == lid_sx;
  is_hinge = hinge_on && sx == hinge_sx;
  scale([-sx, 1, 1]) difference() {
    union() {
      intersection() {
        slope_frame(e) panel_local(v0, v1, front, e, holes);
        // the lid's ridge edge stops 4 mm short so it clears the fixed slope as it swings open
        translate([-350, -330, 100]) cube([350 - (is_lid ? 4 : 0), 660, 300]);
      }
      // screw pads on the fixed slope only: the lid is held by its hinge and latches, so it has no storm screws
      // (not the gable screw nearest the ridge on the hinge slope: its pad would sit under the ridge cap's knuckles)
      if (!is_lid) for (p = roof_screws_left) if (p[1] > v0 + 5 && p[1] < v1 - 5 && !(is_hinge && abs(p[0]) < 50))
        screw_xf(p) translate([0, 0, roof_t - 0.2]) cylinder(d = 16, h = shingle_t + 0.8);
      if (is_hinge) slope_frame(e) panel_knuckles(v0, v1);
      // flat seats for the optional ridge beam's bolts: drilled from below through the beam's tabs when it is fitted
      if (is_hinge) for (y = rb_scr_ys) if (y > v0 + 10 && y < v1 - 10)
        screw_xf([-rb_scr_x, y]) translate([0, 0, roof_t - 0.2]) cylinder(d = 16, h = shingle_t + 0.8);
      // weather rib under the ridge cap: wind-driven rain can't creep past it to the ridge gap
      if (is_hinge) slope_frame(e) translate([u_ax() + rib_u - 1.5, v0, roof_t - 0.1]) cube([3, v1 - v0, 2.1]);
      if (is_lid) for (p = keeper_screws(front)) screw_xf(p) translate([0, 0, roof_t - 0.2]) cylinder(d = 16, h = shingle_t + 0.8);
    }
    if (holes && !is_lid) for (p = roof_screws_left) if (!(is_hinge && abs(p[0]) < 50)) screw_xf(p) translate([0, 0, -1]) cylinder(d = screw_clear, h = roof_t + shingle_t + 5, $fn = 16);
    if (holes) if (!is_hinge) for (v = ridge_hole_vs(front)) slope_frame(e) translate([u_ridge_e(e), v, -1]) cylinder(d = m4, h = roof_t + 20, $fn = 16);
    if (is_hinge) slope_frame(e) translate([u_ax(), 0, w_ax]) rotate([90, 0, 0]) cylinder(d = hinge_pin, h = 1200, center = true, $fn = 20);
    if (holes) if (is_lid) for (p = keeper_screws(front)) screw_xf(p) translate([0, 0, -1]) cylinder(d = screw_clear, h = roof_t + shingle_t + 5, $fn = 16);
  }
}

// fixed-slope knuckles (slope frame of that panel, before mirroring)
module panel_knuckles(v0, v1) for (sg = hinge_segs(v0, v1)) if (sg[2] == 0) translate([u_ax(), sg[0], 0]) {
  translate([-hinge_r, 0, roof_t - 0.1]) cube([2*hinge_r, sg[1] - sg[0], w_ax - roof_t + 0.1]);
  translate([0, 0, w_ax]) rotate([-90, 0, 0]) cylinder(r = hinge_r, h = sg[1] - sg[0], $fn = 32);
}

// lid-side knuckles on the ridge cap, with stop ears that land on the fixed slope at hinge_stop degrees
// (slope frame of the fixed side: u up the slope, w out of the roof; opening turns u towards w)
module cap_knuckles(v0, v1) {
  t0 = roof_t + 0.2;
  for (sg = hinge_segs(v0, v1)) if (sg[2] == 1) {
    L = sg[1] - sg[0];
    hull() {
      translate([u_ax(), sg[0], w_ax]) rotate([-90, 0, 0]) cylinder(r = hinge_r, h = L, $fn = 32);
      translate([u_ax() + hinge_r + 2, sg[0], t0]) cube([0.1, L, ridge_t]);
    }
    translate([u_ax(), sg[0], w_ax]) rotate([0, -(196.6 - hinge_stop), 0]) translate([0, 0, -3]) cube([14, L, 6]);
  }
}

// screws run along the roof normal, which leans towards the ridge, so they sit towards the eave side
function keeper_screws(front) = [for (x = [latch_x - 2, latch_x + 8]) [-x, (front ? -1 : 1)*(hy + 10)]];

// hinge axis in world coordinates, and the preview transform that swings the lid open
function ax_xl() = let(e = eave_of(hinge_sx)) -xe(e) + u_ax()*cos(pitch) - w_ax*sin(pitch);
function ax_x() = hinge_sx > 0 ? -ax_xl() : ax_xl();
function ax_z() = let(e = eave_of(hinge_sx)) ze(e) + u_ax()*sin(pitch) + w_ax*cos(pitch);
module lid_open(a = open_angle) translate([ax_x(), 0, ax_z()]) rotate([0, hinge_sx*a, 0]) translate([-ax_x(), 0, -ax_z()]) children();

// ---- roof latch ----
// A keeper screwed under the lid's gable overhang carries a pin; a hook on an M4 stud in the gable wall catches it.
// The pin sits in a pocket through the hook. Lifting the lid pushes the pin out from the pivot, into the pocket's
// side, which cannot turn the hook. To close, turn it down: the pin climbs a ramp into the track on the hook's back,
// the track's lead-in draws the lid down onto its foam, and the hook drops over the pin. To open, turn it firmly
// 75 degrees towards the ridge.
// As built (2026-12-10, no spring): from outside, an M4 x 25 with its head and a washer in the hook's cup, the hook,
// a washer, a nyloc (sets the hook's play), an EPDM sealing washer, the wall, then a washer and a nyloc inside.
// The washer behind the hook is what lets it ride off the pin; without it the hook could not be opened. The
// geometry below was drawn for the first fitting (two plain nuts and a spring on an M4 x 35) and is unchanged. (Until 2026-12-09 a turn button pressed on a foot of the keeper; lifting the lid
// turned it open.)
// Drawn for a lid on the left at the front gable, in the wall's plane: 2D x is world x, 2D y is world z, and d is
// the distance out from the wall core's face (flat at the pivot; the battens stand 2 mm proud). The _world modules
// mirror it to the other gable or to a lid on the right, so the back gable takes the mirrored parts.
lp = [-latch_pivot_x, latch_pivot_z];
latch_plate = [2*latch_nut_t, 2*latch_nut_t + 6];      // hook plate, d: its back rests on the outer nut
latch_web = [latch_plate[0] - 4, latch_plate[0] - 0.8]; // keeper web along the wall, over the battens
latch_pin_top = latch_plate[0] + 4.5;                   // the pin reaches 4.5 mm into the hook's pocket
latch_chan = 2.5;                                       // depth of the track in the hook's back
latch_open = 75;                                        // the hook turned open
latch_psi = [5, 30, 70];   // hook: the track's mouth, the end of its lead-in, the plate's far edge (from outboard, up)
latch_r = [8, 22];         // hook: hub and plate radius
function lpol(r, psi) = r*[-cos(psi), sin(psi)];
// the hinge axis in this frame, the way the lid lifts at the pivot, and the lid angle with the foam pressed latch_press
function latch_ax() = [abs(ax_x()), ax_z()];
function latch_m() = let(v = lp - latch_ax()) [v[1], -v[0]]/norm(v);
function latch_a() = latch_press/latch_m()[1]/norm(lp - latch_ax())*180/PI;
module latch_lidrot(a) translate([latch_ax()[0], 0, latch_ax()[1]]) rotate([0, a, 0]) translate([-latch_ax()[0], 0, -latch_ax()[1]]) children();
module latch_ext(d) translate([0, -hy - d[0], 0]) rotate([90, 0, 0]) linear_extrude(d[1] - d[0]) children();
module latch_frame(front) scale([lid_sx < 0 ? 1 : -1, front ? 1 : -1, 1]) children();

// Keeper: hangs under the lid's gable overhang, screwed through the lid with two roofing screws. Its web and pin are
// drawn with the lid latched (foam pressed latch_press), then turned back with the lid to the model's resting pose.
module latch_keeper_world(front = true) latch_frame(front) difference() {
  union() {
    intersection() {
      latch_ext([latch_web[0], 16]) polygon([[-latch_x - 12, 199], [-latch_x + 12, 199], [-latch_x + 12, 300], [-latch_x - 12, 300]]);
      envelope();
    }
    intersection() {
      latch_lidrot(-latch_a()) {
        latch_ext(latch_web) difference() {
          intersection() {
            translate([-latch_x + 9, latch_pivot_z - 3.5]) square([latch_x - latch_pivot_x - 2, 60]);
            translate(lp) rotate(atan2(latch_m()[1], latch_m()[0]) - 90) translate([-100, 0]) square([200, 100]);  // lid side of the pivot
          }
          translate(lp) circle(r = 6.5, $fn = 40);
        }
        latch_ext([latch_web[0], latch_pin_top]) translate(lp + lpol(latch_pin[0], latch_pin[1])) circle(d = latch_pin[2], $fn = 40);
      }
      translate([0, 0, -0.6]) envelope();
    }
  }
  for (p = keeper_screws(true)) screw_xf(p) translate([0, 0, -15]) cylinder(d = pilot, h = 16, $fn = 16);
}

// Hook, in its own frame: centred on the pivot, back face at z = 0, outward +z, drawn latched. 2D as lp above.
// rot > 0 turns it towards open (towards the ridge).
function latch_rin(psi) = let(rm = latch_track_r + 2.8)   // the lead-in rises 2.8 mm over 25 degrees
  psi >= latch_psi[1] ? latch_track_r : latch_track_r + (rm - latch_track_r)*(latch_psi[1] - psi)/(latch_psi[1] - latch_psi[0]);
module latch_chan2d(a0, a1) let(rc = latch_track_r - latch_pin[2] - 2.1)
  polygon(concat([for (a = [a0 : 1 : a1]) lpol(latch_rin(a), a)], [for (a = [a1 : -1 : a0]) lpol(rc, a)]));
module latch_hook_local() let(t = latch_plate[1] - latch_plate[0], pin = latch_track_r - latch_pin[2]/2, psi = latch_pin[1],
                              c = latch_chan, p0 = latch_psi[0]) difference() {
  union() {
    linear_extrude(t) {
      circle(r = latch_r[0], $fn = 48);
      polygon(concat([[0, 0]], [for (a = [p0 : 1 : latch_psi[2]]) lpol(latch_r[1], a)]));
    }
    cylinder(r = latch_r[0], h = 10.5, $fn = 48);
    translate([0, 0, 8]) cylinder(r1 = latch_r[0], r2 = 10.5, h = 2.5, $fn = 48);   // knob, to pull it out by
  }
  translate([0, 0, -1]) cylinder(d = m4, h = 30, $fn = 16);
  translate([0, 0, c]) cylinder(d = 10.4, h = 30, $fn = 40);                          // cup for the spring
  translate([0, 0, -1]) linear_extrude(c + 1) latch_chan2d(p0 - 1, psi);             // the track the pin rides in
  // the pocket, through; room for the pin to drop latch_press + 0.3 further, when the foam is squashed flat
  translate([0, 0, -1]) linear_extrude(t + 2) {
    hull() for (k = [0, latch_press + 0.3]) translate(lpol(pin, psi) - k*latch_m()) circle(d = latch_pin[2] + 0.7, $fn = 40);
    latch_chan2d(psi - 4, psi + 3);
  }
  hull() {   // the mouth: a ramp up from a slot through the plate to the track, so turning it closed lifts it over the pin
    translate([0, 0, -1]) linear_extrude(t + 2) latch_chan2d(p0 - 1, p0 + 0.5);
    translate([0, 0, -1]) linear_extrude(c + 1) latch_chan2d(p0 - 1, p0 + 9);
  }
}
module latch_hook_world(front = true, rot = 0, pull = 0) latch_frame(front)
  translate([lp[0], -hy - latch_plate[0] - pull, lp[1]]) rotate([90, 0, 0]) rotate([0, 0, -rot]) latch_hook_local();
// the stud's end: nyloc and washer, about 28.5 mm out from the wall on an M4 x 35 (for the clash checks)
module latch_stud_world(front = true) latch_frame(front) translate([lp[0], -hy, lp[1]]) rotate([90, 0, 0]) {
  cylinder(r = 4.5, h = latch_plate[0], $fn = 24);                 // the two nuts
  cylinder(r = 2, h = 28.5, $fn = 16);
  translate([0, 0, latch_plate[0] + 12.5]) cylinder(r = 4.5, h = 6, $fn = 24);   // washer and nyloc, 2 mm above the knob
}

// ---- prop rod (2026-12-11) ----
// The open lid rests only about 6 degrees past its balance point, so a gust or a bump from the fixed side can blow it
// shut. A bar hinged on a bracket at the back corner of the lid-side wall swings up and its head slides sideways
// (towards the back gable) into a T-slot socket on the lid's underside, propping the lid at prop_angle. The lid's
// weight keeps the bar in compression, and the socket's lip catches the head if it is pulled or pushed. Stowed, the bar
// lies along the wall under the corbels, snapped into a clip on the front window's top retainer bolt.
// One new hole: an M4 through the wall for the bracket, which is its own drill guide. The socket is solvent-welded
// to the lid, with two backup screws that go 4 mm into the 6 mm lid (no holes through the roof).
// Drawn for a lid on the left (canonical frame); pr_xf mirrors it for a lid on the right, and the printed bracket,
// socket and clip are then mirror images (print_part mirrors them).
// The pivot's one axis is square to both the stowed and the propped bar, so a single swing of ~91 degrees takes it
// from one to the other; it ends 1 degree past the top of its arc, so gravity holds the head in the socket.
// Clash checks with positive controls: tools/prop_clash.scad, run by tools/prop_check.sh.
module pr_xf() scale([lid_sx < 0 ? 1 : -1, 1, 1]) children();
pr_e = eave_of(lid_sx);
pr_ax = [lid_sx < 0 ? ax_x() : -ax_x(), ax_z()];          // hinge axis, canonical
module pr_lid(a) translate([pr_ax[0], 0, pr_ax[1]]) rotate([0, a, 0]) translate([-pr_ax[0], 0, -pr_ax[1]]) children();
pr_uF = (pr_ax[0] + xe(pr_e))*cos(pitch) + (pr_ax[1] - ze(pr_e))*sin(pitch);   // hinge axis' foot, up the lid's underside
pr_uc = pr_uF - prop_s;                                    // the socket's centre, up the slope
function pr_lc(u, w) = [-xe(pr_e) + u*cos(pitch) - w*sin(pitch), ze(pr_e) + u*sin(pitch) + w*cos(pitch)];
function pr_rot(p, a) = let(d = p - pr_ax) pr_ax + [d[0]*cos(a) + d[1]*sin(a), -d[0]*sin(a) + d[1]*cos(a)];
pr_P = [-iw/2 + 20, idp/2 - 40, prop_pz];                  // pivot: under the back corbel (corbel_ys)
pr_ys = pr_P[1] + 6;                                       // the head 6 mm towards the gable: the bar ends just over centre
pr_S = let(p = pr_rot(pr_lc(pr_uc, -prop_w), prop_angle)) [p[0], pr_ys, p[1]];
pr_L = norm(pr_S - pr_P);                                  // pin to head
pr_e1 = [0, -1, 0];                                        // the stowed bar's direction (before prop_stow)
pr_u1 = (pr_S - pr_P)/pr_L;
pr_n = cross(pr_e1, pr_u1)/norm(cross(pr_e1, pr_u1));      // pivot axis
pr_e2 = cross(pr_n, pr_e1);
pr_th = atan2(pr_u1*pr_e2, pr_u1*pr_e1);                   // swing from the wall line to propped (~91)
pr_neck = [prop_bar/2, 8];   // the neck is the bar's top half (the notch is on the bed face): depth, length.
                             // Until 2026-12-11 the neck was the bed half: then the socket's lip hung from its root
                             // with its lowest edge in mid-air as printed, and needed support. Now the lip grows up
                             // out of the socket's wall; on the rod, the neck bridges the notch (about 6 mm).
pr_head = 5;
pr_slant = 16;               // the head's inner face leans this far over the notch half, longer next to the neck:
                             // the socket's lip face against it is then 47 degrees off flat as printed, not 31
pr_tng = 8;                  // tongue thickness at the pivot, on the bed half
pr_tz = -prop_bar/2 + pr_tng/2;
pr_cl = 0.4;                 // clearance round the head and neck in the socket
pr_xn = pr_L - pr_head - pr_neck[1];
pr_bolt = [pr_P[1], 112];    // [y, z] of the new M4 through the wall
pr_clip = [-hy/2 + win_w/2 + 3, win_zc + win_h/2 - 10];   // the front window's top retainer bolt nearer the middle
pr_cx = pr_P[1] - pr_clip[0];                              // the clip's station along the stowed bar
pr_ear_v = pr_ys - 8;
pr_ear_us = [pr_uc - 31, pr_uc + 31];
pr_scr = [3.8, 11, 9.5, 3];  // #8 dome-head sheet-metal screw: thread, length under the head, head diameter, height
module pr_checks() {
  assert(hinge_on, "prop rod: it needs the hinged lid");
  assert(peek_window && win_on(lid_sx < 0 ? 3 : 2), "prop rod: its clip needs the lid side's front peek window (the retainer bolt)");
}

module pr_pivot_xf() multmatrix([[pr_e1[0], pr_e2[0], pr_n[0], pr_P[0]], [pr_e1[1], pr_e2[1], pr_n[1], pr_P[1]],
                                 [pr_e1[2], pr_e2[2], pr_n[2], pr_P[2]], [0, 0, 0, 1]]) children();
module pr_rod_xf(t) pr_pivot_xf() rotate([0, 0, t]) children();   // bar frame: x along the bar, z the pivot axis
module pr_bar2d(c = 0) let(h = prop_bar/2, k = prop_bar/2 - prop_chamfer) offset(delta = c)
  polygon([[h, -k], [h, k], [k, h], [-k, h], [-h, k], [-h, -k], [-k, -h], [k, -h]]);
module pr_barx(x0, len, c = 0) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(len) pr_bar2d(c);
// the bar in its own frame; it prints lying on its -z face
module pr_rod_local() difference() {
  union() {
    // tongue: 8 thick on the bed half, round end, out to 13 mm; a 45 degree ramp up to the full bar by 19
    translate([0, 0, pr_tz - pr_tng/2]) linear_extrude(pr_tng) hull() { circle(d = prop_bar, $fn = 40); translate([13, -prop_bar/2]) square([0.01, prop_bar]); }
    hull() { intersection() { pr_barx(13, 0.01); translate([12, -10, -prop_bar/2]) cube([2, 20, pr_tng]); } pr_barx(19, 0.01); }
    intersection() { pr_barx(13, pr_xn - 13); translate([13, -10, -prop_bar/2]) cube([pr_L, 20, pr_tng]); }
    pr_barx(19, pr_xn - 19);
    // neck: the top half, bridging a notch in the bed face; head: the full section, a 5 mm tab standing on the bed
    intersection() { pr_barx(pr_xn - 0.01, pr_neck[1] + 0.02); translate([pr_xn - 1, -10, 0]) cube([pr_neck[1] + 2, 20, pr_neck[0]]); }
    pr_barx(pr_L - pr_head, pr_head);
    pr_wedge(0);
  }
  cylinder(d = 4.3, h = 40, center = true, $fn = 16);
}
// the head's slant: a wedge on its inner face, over the notch half (z < 0), longest next to the neck, grown by c
module pr_wedge(c) let(x0 = pr_L - pr_head, h = prop_bar/2) intersection() {
  pr_barx(x0 - h*tan(pr_slant) - 2*c - 1, h*tan(pr_slant) + 2*c + 1.01, c);
  rotate([90, 0, 0]) linear_extrude(prop_bar + 2 + 2*c, center = true) offset(delta = c) polygon([[x0 + 0.01, -h - 0.01], [x0 + 0.01, 0], [x0 - (h + 0.01)*tan(pr_slant), 0]]);
}
// the bar's end, neck and head (and the head's wedge), grown by c: the socket's cavity sweeps each one separately
// (one hull would fill the notch)
module pr_tip(c, k) {
  if (k == 0) pr_barx(pr_xn - 6, 6.1, c);
  if (k == 1) intersection() { pr_barx(pr_xn - 0.1, pr_neck[1] + 0.2, c); translate([pr_xn - 1, -10 - c, -c]) cube([pr_neck[1] + 2, 20 + 2*c, pr_neck[0] + 2*c]); }
  if (k == 2) pr_barx(pr_L - pr_head - c, pr_head + 2*c, c);
  if (k == 3) pr_wedge(c);
}
pr_sw = [for (t = [pr_th - 14 : 1 : pr_th]) t];

// socket, built with the lid at prop_angle (canonical)
module pr_socket_at() difference() {
  union() {
    hull() {
      for (t = [pr_th - 4, pr_th]) pr_rod_xf(t) translate([pr_xn, -prop_bar/2 - 4, -prop_bar/2 - 4]) cube([pr_neck[1] + pr_head + 4, prop_bar + 8, prop_bar + 8]);
      pr_lid(prop_angle) slope_frame(pr_e) translate([pr_uc - 22, pr_ys - 36, -0.01]) cube([44, 48, 0.01]);   // covers the body: nothing flares out over the bed
    }
    // backup screw ears either side of the slot, along the slope; their flat underside is the screw heads' seat
    pr_lid(prop_angle) slope_frame(pr_e) for (s = [-1, 1]) hull() {
      translate([pr_uc + s*31, pr_ear_v, -prop_ear_t]) cylinder(d = 15, h = prop_ear_t, $fn = 40);
      translate([pr_uc + s*16.5, pr_ear_v - 7.5, -prop_ear_t]) cube([0.01, 15, prop_ear_t]);
    }
  }
  for (i = [0 : len(pr_sw) - 2], k = [0 : 3]) hull() for (t = [pr_sw[i], pr_sw[i + 1]]) pr_rod_xf(t) pr_tip(pr_cl, k);
  pr_lid(prop_angle) slope_frame(pr_e) {
    translate([0, -400, 0]) cube([500, 800, 50]);   // not into the lid
    for (u = pr_ear_us) translate([u, pr_ear_v, -prop_ear_t - 1]) cylinder(d = 4.2, h = prop_ear_t + 2, $fn = 20);
  }
}
module pr_screws(extra = 0) slope_frame(pr_e) for (u = pr_ear_us) translate([u, pr_ear_v, -prop_ear_t]) {
  cylinder(d = pr_scr[0], h = pr_scr[1] + extra, $fn = 16);
  scale([1, 1, pr_scr[3]/(pr_scr[2]/2)]) intersection() { sphere(d = pr_scr[2], $fn = 24); translate([-10, -10, -20]) cube(20); }
}

// pivot bracket: two cheeks round the tongue, a foot on the wall nested under the corbel. It prints tilted so that
// every flat face is at least 46 degrees off straight down (pr_down), standing on a bevelled base.
pr_down = -([1, 0, 0] + pr_n)/norm([1, 0, 0] + pr_n);
function pr_corbel_k() = (hx - wt - 50) + roof_z(hx - wt - 50);   // the corbel's underside: |x| + z = this
module pr_bracket() difference() {
  intersection() {
    union() {
      for (s = [-1, 1]) pr_pivot_xf() translate([0, 0, pr_tz + (s > 0 ? pr_tng/2 + 0.3 : -pr_tng/2 - 0.3 - 5)]) linear_extrude(5)
        hull() { circle(r = 10, $fn = 32); translate([-14, -70]) square([24, 50]); }
      translate([-iw/2, pr_P[1] - 13, 100]) cube([7, 26, 70]);
    }
    translate([-iw/2, pr_P[1] - 13, 100]) cube([60, 26, 80]);
    translate([-iw/2, 0, pr_corbel_k() - iw/2 - 0.5]) rotate([0, -45, 0]) translate([-200, -300, -200]) cube([400, 600, 200]);   // 0.5 under the corbel
    // the print bed: a plane square to pr_down through the foot's inner bottom edge
    translate([-iw/2 + 7, pr_P[1], 100]) multmatrix(pr_bed_m()) translate([-100, -100, 0]) cube([200, 200, 200]);
  }
  pr_pivot_xf() cylinder(d = 4.3, h = 40, center = true, $fn = 16);
  pr_nut_trap();
  translate([-iw/2 - 10, pr_bolt[0], pr_bolt[1]]) rotate([0, 90, 0]) cylinder(d = 4.3, h = 40, $fn = 16);
}
// The pin goes in from the lower cheek (2026-12-12): past the upper cheek the bracket's own foot is only about 6.5 mm
// away, too close for a bolt head to start in or a spanner to turn a nut. So the M4 nyloc sits in a hex trap,
// `pr_trap` deep in the upper cheek's outer face, and only the head is turned. A vertex points up as printed, so the
// pocket's roof is self-supporting.
pr_trap = 3;
pr_trap_a = let(u = -pr_down) atan2(u*pr_e2, u*pr_e1);
module pr_nut_trap() pr_pivot_xf() translate([0, 0, pr_tz + pr_tng/2 + 0.3 + 5 - pr_trap]) rotate([0, 0, pr_trap_a])
  cylinder(d = 7.3/cos(30), h = pr_trap + 3, $fn = 6);
// rotation taking the print frame (z up) to the world: its z is -pr_down
function pr_bed_m() = let(z = -pr_down, x = cross([0, 1, 0], z)) [[x[0], 0, z[0], 0], [x[1], 1, z[1], 0], [x[2], 0, z[2], 0], [0, 0, 0, 1]];
function pr_bed_mi() = let(m = pr_bed_m()) [[m[0][0], m[1][0], m[2][0], 0], [m[0][1], m[1][1], m[2][1], 0], [m[0][2], m[1][2], m[2][2], 0], [0, 0, 0, 1]];

pr_mouth = 13.2;
// stow clip on the front window's retainer bolt; it prints standing on one end, the bar's axis vertical
module pr_clip() intersection() {
  difference() {
    union() {
      translate([-iw/2 + 3, pr_clip[0] - 8, pr_clip[1] - 8]) cube([4, 16, pr_P[2] - pr_clip[1] + 8]);
      pr_rod_xf(prop_stow) pr_barx(pr_cx - 9, 18, 3.5);
      hull() { translate([-iw/2 + 3, pr_clip[0] - 9, pr_P[2] - 12]) cube([4, 18, 10]);
               pr_rod_xf(prop_stow) translate([pr_cx - 9, -prop_bar/2 - 3.5, -5]) cube([18, 1, 10]); }
    }
    pr_rod_xf(prop_stow) pr_barx(pr_cx - 12, 24, 0.4);
    // snap mouth on the side the bar swings in from; its chamfers lead it in. It was 12 wide for the 14 mm bar (1 mm
    // per lip), too stiff to push in or pull out (2026-12-12): now `pr_mouth`, about 0.4 mm per lip
    pr_rod_xf(prop_stow) translate([pr_cx, prop_bar/2 + 0.2 + 3, 0]) cube([24, 6, pr_mouth], center = true);
    pr_rod_xf(prop_stow) hull() { translate([pr_cx, prop_bar/2 + 1.8, 0]) cube([24, 0.01, pr_mouth], center = true);
                                  translate([pr_cx, prop_bar/2 + 3.8, 0]) cube([24, 0.01, pr_mouth + 5], center = true); }
    translate([-iw/2 - 1, pr_clip[0], pr_clip[1]]) rotate([0, 90, 0]) cylinder(d = 3.4, h = 20, $fn = 12);
  }
  translate([-iw/2, pr_clip[0] - 7, 0]) cube([60, 14, 300]);   // square ends, 14 long
}

// world (lid at a; t: the bar's swing, default stowed, or propped when a is prop_angle)
function pr_t(a) = abs(a - prop_angle) < 0.5 ? pr_th : prop_stow;
module prop_rod_world(a = 0, t = undef) pr_xf() pr_rod_xf(t == undef ? pr_t(a) : t) pr_rod_local();
module prop_socket_world(a = 0) pr_xf() pr_lid(a - prop_angle) pr_socket_at();
module prop_screws_world(a = 0, extra = 0) pr_xf() pr_lid(a) pr_screws(extra);
module prop_bracket_world() pr_xf() pr_bracket();
module prop_clip_world() pr_xf() pr_clip();
module prop_hardware_world() pr_xf() {
  // the pivot pin: head (and a washer) on the lower cheek, the nyloc in the upper cheek's trap
  pr_pivot_xf() let(z0 = pr_tz - pr_tng/2 - 5.3 - 0.8) { translate([0, 0, z0]) cylinder(d = 4, h = 25, $fn = 16);
    translate([0, 0, z0 - 3]) cylinder(d = 7.5, h = 3, $fn = 20); translate([0, 0, z0]) cylinder(d = 9, h = 0.8, $fn = 20);
    translate([0, 0, pr_tz + pr_tng/2 + 5.3 - pr_trap]) rotate([0, 0, pr_trap_a]) cylinder(d = 7/cos(30), h = 4.8, $fn = 6); }
  translate([-hx - 3, pr_bolt[0], pr_bolt[1]]) rotate([0, 90, 0]) { cylinder(d = 7.5, h = 3, $fn = 20); cylinder(d = 4, h = 25, $fn = 16); }
}
module prop_world(a = 0) { pr_checks(); prop_rod_world(a); prop_socket_world(a); prop_bracket_world(); prop_clip_world(); }

// lying as printed (canonical, mirrored for a lid on the right)
module prop_print(p) mirror([lid_sx < 0 ? 0 : 1, 0, 0]) {
  pr_checks();
  if (p == "prop_rod") translate([prop_bar/2 + 1, prop_bar/2 + 1, prop_bar/2]) pr_rod_local();
  // the socket on its lid face, turned over (until 2026-12-12 this was a mirror, so the printed socket was the
  // mirror image: its slot opened towards the back gable, away from the side the rod swings in from)
  if (p == "prop_socket") translate([-pr_uc + 45, pr_ys + 30, 0]) rotate([180, 0, 0])
    rotate([0, pitch, 0]) translate([xe(pr_e), 0, -ze(pr_e)]) pr_lid(-prop_angle) pr_socket_at();
  if (p == "prop_bracket") translate([30, 20, 0]) multmatrix(pr_bed_mi()) translate(-[-iw/2 + 7, pr_P[1], 100]) pr_bracket();
  if (p == "prop_clip") translate([30, 20, 0]) rotate([-90, 0, 0]) translate([iw/2, -(pr_clip[0] - 7), -pr_clip[1]]) pr_clip();
}

// inner frame that clamps the window pane into its pocket (M3 bolts, nuts in pockets on the room side)
// The holes are 3 mm from the opening (they match the printed corners), so a nut pocket's corner broke through the
// frame's inner edge. Now a flat of each pocket faces the opening and the frame is 1.2 mm wider there.
module window_retainer() difference() {
  union() {
    difference() {
      translate([-win_w/2 - 10, -win_h/2 - 10, 0]) cube([win_w + 20, win_h + 20, 3]);
      translate([-win_w/2, -win_h/2, -1]) cube([win_w, win_h, 5]);
    }
    for (dx = [-1, 1], dz = [-1, 1]) translate([dx*(win_w/2 - 0.6), dz*(win_h/2 - 10), 1.5]) cube([1.21, 10, 3], center = true);
  }
  for (dx = [-1, 1], dz = [-1, 1]) translate([dx*(win_w/2 + 3), dz*(win_h/2 - 10), 0]) {
    translate([0, 0, -1]) cylinder(d = 3.4, h = 5, $fn = 12);
    translate([0, 0, 1]) rotate([0, 0, 30]) cylinder(r = 5.5/sqrt(3) + 0.2, h = 5, $fn = 6);
  }
}
// which corner modules get a glazed window, and where it sits along that wall (face frame)
function peek_on(sx, sy) = peek_window && win_on(sx < 0 ? 3 : 2) && (peek_all || (sx == lid_sx && sy < 0));
function peek_ac(sx, sy) = (sx < 0 ? -1 : 1) * (sy < 0 ? 1 : -1) * hy/2;
// panes and retainers in place (preview)
module peek_window_world() for (sx = [-1, 1], sy = [-1, 1]) if (peek_on(sx, sy)) face_xf(sx < 0 ? 3 : 2) let(ac = peek_ac(sx, sy)) {
  color("#BFE3F0", pane_alpha) translate([ac - win_w/2 - 3.5, -wt + 0.01, win_zc - win_h/2 - 3.5]) cube([win_w + 7, pane_t - 0.02, win_h + 7]);
  color(c_trim) translate([ac, -wt, win_zc]) rotate([90, 0, 0]) window_retainer();
}

// ---- escape hatch (world coordinates, back wall outer face at y = hy) ----
hx0 = hatch_x - hatch_w/2; hx1 = hatch_x + hatch_w/2; hz1 = hatch_z0 + hatch_h;
hf = [hx0 - 15, hx1 + 15];            // frame x range
hyf = hy + 5;                          // frame plate outer face
hyl = hyf + hatch_gasket;              // the hinge's reference: where the flap's inner face was until 2026-12-07
hyl_f = hyl + hatch_air;               // flap inner face when closed
hax = [hyl + 4 + 4, hz1 + 10];         // hinge axis [y, z]
hatch_bolts = [for (x = [hf[0] + 10, hf[1] - 10], z = [hatch_z0 + 5, hz1 - 15]) [x, z]];

module hatch_frame_world() difference() {
  union() {
    // plate round the opening
    translate([hf[0], hy, hatch_z0 - 12]) cube([hf[1] - hf[0], 5, hz1 + 21 - (hatch_z0 - 12)]);
    // side cheeks: the flap sits recessed between them, out of the wind and with no edge to grab
    for (x = [hf[0], hf[1] - 5]) translate([x, hyf - 0.01, hatch_z0 - 12]) cube([5, hax[0] + 5 - hyf, hz1 + 21 - (hatch_z0 - 12)]);
    // hinge lugs at the flap's top corners
    for (x = [hf[0] + 5, hf[1] - 13]) hull() {
      translate([x, hyf - 0.01, hax[1] - 6]) cube([8, 0.1, 18]);
      translate([x, hax[0], hax[1]]) rotate([0, 90, 0]) cylinder(r = 5, h = 8, $fn = 24);
      translate([x, hax[0] - 5, hz1 + 21 - 5]) cube([8, 10, 5]);
    }
    // rain hood, sloping outwards
    translate([hf[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(hf[1] - hf[0])
      polygon([[hyf - 0.01, hz1 + 16], [hyf - 0.01, hz1 + 21], [hyf + 38, hz1 + 15], [hyf + 38, hz1 + 12]]);
  }
  translate([hx0, hy - 1, hatch_z0]) cube([hatch_w, 10, hatch_h]);
  translate([hf[0] - 1, hax[0], hax[1]]) rotate([0, 90, 0]) cylinder(d = hinge_pin, h = hf[1] - hf[0] + 2, $fn = 16);
  for (b = hatch_bolts) translate([b[0], hy - 1, b[1]]) rotate([-90, 0, 0]) {
    cylinder(d = m4, h = 20, $fn = 16);
    translate([0, 0, 1 + 5 - 2.6]) cylinder(d1 = m4, d2 = 8.6, h = 2.61, $fn = 24);  // countersunk, flush
  }
  for (x = [hx0 + 2, hx1 - 2]) translate([x, hyf - hatch_magnet[1], hatch_z0 - 3]) rotate([-90, 0, 0]) cylinder(d = hatch_magnet[0], h = hatch_magnet[1] + 1, $fn = 24);
}

module hatch_flap_world() difference() {
  union() {
    translate([hf[0] + 6.5, hyl_f, hatch_z0 - 10]) cube([hf[1] - hf[0] - 13, 4, hatch_h + 20]);
    hull() {
      translate([hf[0] + 14, hax[0], hax[1]]) rotate([0, 90, 0]) cylinder(r = 4, h = hf[1] - hf[0] - 28, $fn = 24);
      translate([hf[0] + 14, hyl_f, hax[1] - 8]) cube([hf[1] - hf[0] - 28, 4, 1]);
    }
  }
  // clear the lugs at the top corners
  for (x = [hf[0] + 4, hf[1] - 14.5]) translate([x, hyl_f - 1, hax[1] - 7]) cube([10.5, 20, 20]);
  translate([hf[0] - 1, hax[0], hax[1]]) rotate([0, 90, 0]) cylinder(d = hinge_pin, h = hf[1] - hf[0] + 2, $fn = 16);
  for (x = [hx0 + 2, hx1 - 2]) translate([x, hyl_f - 1, hatch_z0 - 3]) rotate([-90, 0, 0]) cylinder(d = hatch_magnet[0], h = hatch_magnet[1] + 1, $fn = 24);
}

// preview: swing the flap open by a degrees (it only opens outwards)
module hatch_open(a) translate([0, hax[0], hax[1]]) rotate([a, 0, 0]) translate([0, -hax[0], -hax[1]]) children();

// latch parts lying as printed: the keeper on its wall side, the hook on its back; the mirrored ones go on the other gable
module latch_keeper_print(mirrored = false) translate([mirrored ? latch_x - latch_pivot_x + 21 : 0, 0, 0]) mirror([mirrored ? 1 : 0, 0, 0])
  translate([latch_x + 12, -(latch_pivot_z - 6), -hy - latch_web[0]]) rotate([-90, 0, 0]) latch_keeper_world(true);
module latch_hook_print(mirrored = false) translate([latch_r[1], 10.5, 0]) mirror([mirrored ? 1 : 0, 0, 0]) latch_hook_local();

module ridge_cap(sy, saddle = false) {
  front = sy < 0;
  v0 = saddle ? ysplit - 25 : (front ? yf : ysplit + gap);
  v1 = saddle ? ysplit + 25 : (front ? ysplit - gap : yb);
  t0 = saddle ? roof_t + ridge_t + 0.2 : roof_t + 0.2;
  difference() {
    union() {
      for (sx = [-1, 1]) let(e = eave_of(sx), hingeleg = hinge_on && sx == hinge_sx,
          u0 = hingeleg ? (saddle ? u_ax() + rib_u + 6 : u_ax()) : Lsh_e(e) + 4 + (saddle ? 6 : 0))
        intersection() {
          side_frame(sx) difference() {
            union() {
              translate([u0, v0, t0]) cube([Lu_e(e) + 40 - u0, v1 - v0, ridge_t]);
              // thickening over the weather-rib groove
              if (hingeleg && !saddle) translate([u_ax() + rib_u - 4.5, v0, t0 + ridge_t - 0.01]) cube([9, v1 - v0, 2]);
            }
            // groove that fits over the weather rib
            if (hingeleg && !saddle) translate([u_ax() + rib_u - 2.5, v0 - 1, t0 - 0.01]) cube([5, v1 - v0 + 2, 2.6]);
            // clear the fixed knuckles
            if (hingeleg && !saddle) for (sg = hinge_segs(v0, v1)) if (sg[2] == 0)
              translate([u0 - 1, sg[0] - hinge_gap, -1]) cube([hinge_r + 1.8 + (u_ax() - u0) + 1, sg[1] - sg[0] + 2*hinge_gap, 40]);
          }
          translate([sx < 0 ? -600 : 0, -600, -100]) cube([600, 1200, 900]);
        }
      if (hinge_on && !saddle) side_frame(hinge_sx) cap_knuckles(v0, v1);
    }
    for (sx = [-1, 1], v = (saddle ? [ysplit - 14, ysplit + 14] : ridge_hole_vs(front)))
      if (!(hinge_on && sx == hinge_sx)) let(e = eave_of(sx)) side_frame(sx) translate([u_ridge_e(e), v, -1]) cylinder(d = m4, h = 40, $fn = 16);
    if (hinge_on && !saddle) side_frame(hinge_sx) translate([u_ax(), 0, w_ax]) rotate([90, 0, 0]) cylinder(d = hinge_pin, h = 1200, center = true, $fn = 20);
  }
}

// ---- optional ridge beam (built for a fixed slope on the right, mirrored for the left) ----
// The beam is an upright web with a sloped flange on top, under the fixed panels 10 to 30 mm from their ridge edge.
// It can't be one piece: only the z = 245 seam bolts can carry it (at z = 280 the rafters' undersides leave no
// room for a nut on anything added to the flange), and a beam with drops to those bolts is 429 x 66, too big for
// the bed even on the diagonal. So the drops are two end plates, bolted to the beam where it carries no bending.
// All three print lying on the face nearest the seam: layers run along the span, the flange leans 30 degrees.
rb_x0 = gap + flange_t;                    // the seam flange's face
rb_x1 = rb_x0 + rb_end_t;
rb_bolt = [idp/2 - flange_d/2, 245];       // the seam bolt at each gable: [y, z]
// a second bolt through each end plate and the seam flanges (2026-12-07), so the plate can't pivot on the first one;
// At 255 there is 35 mm of straight room either side before the gable rafters (checked in the model; at 263 there
// was only 20-25, too little to get a bolt in), enough for an M4 x 20 with a plain nut (stack 15 + washer + nut).
rb_bolt2 = [idp/2 - flange_d/2, 255];
// bolts down through the fixed panels into tabs on the beam's top flange (2026-12-07): they clamp the two fixed
// panels to the beam on both sides of their mid-span joint. The flange itself is only 10-30 mm from the ridge,
// where a head on the roof would sit in the lid's ridge caps and knuckles (swept in the model: a head 16 mm across,
// 8 mm tall, hits from 90 degrees open at 50 mm from the centre line and is clear at every angle from 55 mm), so
// the flange grows a tab at each bolt reaching out to 62 mm. M4 x 25 down through a bonded EPDM sealing washer,
// the panel and the tab, washer and nyloc underneath. A rib under each tab stops 12 mm short of the bolt, leaving
// room for a nut socket. [distance from the house centre line, y]
rb_scr_x = 62;
rb_tab = [rb_scr_x - (rb_x1 + rb_t) + 10, 20, 6];   // reach from the web, width along the beam, thickness
rb_rib = [4, 22, 12];                      // under each tab: thickness, depth at the web, gap left round the bolt
rb_scr_ys = [ysplit - 110, ysplit - 25, ysplit + 25, ysplit + 110];
// The fixed slope sits on 10 x 3 mm EPDM foam tape along the gable tops, which its roofing screws squeeze to about
// 2 mm, so the real panel underside is about 2 mm (square to the roof) above the model's. The beam's flange follows
// the real panel (2026-12-07): without this the gap under the tabs was 2-3 mm and the screws got 1-2 threads in.
// The tips still keep clear of the rafters, which the foam doesn't move. Thicker foam leaves a gap of up to about
// 1.2 mm (3.3 mm of thread in the panel); squeezed thinner, the panel rests on the beam.
rb_foam = 2;
rb_lap = [[165, 279], [190, 279]];         // beam to end plate, M4: [y, z]
rb_raf = 0.8;                              // kept clear of the rafters' 45 degree undersides
function rb_raf_w(y) = -21 + (idp/2 + 1 - abs(y))*22/21 - rb_raf;   // that limit, below the roof plane (see rafters())
rb_yk = idp/2 + 1 - (21 + rb_raf + rb_foam - rb_clear)*21/22;        // where it reaches the roof panel
module rb_x_holes(pts) for (sy = [-1, 1], p = pts) translate([0, sy*p[0], p[1]]) rotate([0, 90, 0]) cylinder(d = m4, h = 100, center = true, $fn = 16);
module ridge_beam_local() let(Y = rb_len/2) difference() {
  intersection() {
    union() {
      translate([rb_x1, -Y, 200]) cube([rb_t, rb_len, 200]);
      intersection() {
        scale([-1, 1, 1]) slope_frame() translate([0, -Y, rb_foam - rb_clear - rb_fl[1]]) cube([400, rb_len, rb_fl[1]]);
        translate([rb_x1 + rb_t - 0.01, -Y, 200]) cube([rb_fl[0] + 0.01, rb_len, 200]);
      }
      intersection() {
        scale([-1, 1, 1]) slope_frame() translate([0, -Y, rb_foam - rb_clear - rb_tab[2]]) cube([400, rb_len, rb_tab[2]]);
        for (y = rb_scr_ys) translate([rb_x1 + rb_t - 0.01, y - rb_tab[1]/2, 200]) cube([rb_tab[0] + 0.01, rb_tab[1], 200]);
      }
      // ribs under the tabs, in the bolt's frame (+x towards the ridge), from the web out to rb_rib[2] short of the bolt
      intersection() {
        let(uw = (rb_scr_x - rb_x1 - rb_t)/cos(pitch) + 15, zb = rb_foam - rb_clear - rb_tab[2] + 0.01,
            m = rb_rib[1]/((rb_scr_x - rb_x1 - rb_t)/cos(pitch) - rb_rib[2]))
          for (y = rb_scr_ys) scale([-1, 1, 1]) screw_xf([-rb_scr_x, y]) rotate([90, 0, 0])
            linear_extrude(rb_rib[0], center = true) polygon([[rb_rib[2], zb], [uw, zb], [uw, zb - m*(uw - rb_rib[2])]]);
        translate([rb_x1 + 1, -Y, 0]) cube([400, rb_len, 400]);
      }
    }
    // under the roof panel, and under the rafters at the tips
    scale([-1, 1, 1]) slope_frame() rotate([90, 0, 90]) linear_extrude(400)
      polygon([[-Y, -300], [-Y, rb_raf_w(Y)], [-rb_yk, rb_foam - rb_clear], [rb_yk, rb_foam - rb_clear], [Y, rb_raf_w(Y)], [Y, -300]]);
    // fish-belly underside: deepest in the middle, where the bending is
    rotate([90, 0, 90]) linear_extrude(100)
      polygon([[-Y, apex - rb_depth[1]], [-110, apex - rb_depth[0]], [110, apex - rb_depth[0]], [Y, apex - rb_depth[1]], [Y, 400], [-Y, 400]]);
  }
  rb_x_holes(rb_lap);
  // holes in the tabs for the bolts through the roof, square to the roof: drill up through them and out through the panel
  for (y = rb_scr_ys) scale([-1, 1, 1]) screw_xf([-rb_scr_x, y]) translate([0, 0, -12]) cylinder(d = m4, h = 12 + rb_foam + 1, $fn = 16);
}
// end plate (the one at the back; the front one is the same part turned over). Its top corner at the gable is cut
// away round where the z = 280 seam bolt was (houses printed before 2026-12-06 still have that hole).
module ridge_beam_end_local() let(ye = idp/2 - 0.4) difference() {
  translate([rb_x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(rb_end_t)
    polygon([[ye, 237], [ye, 273], [ye - 11.1, 273], [ye - 11.1, 288], [152, 288], [152, 266], [203, 237]]);
  rb_x_holes(concat([rb_bolt, rb_bolt2], rb_lap));
}
module ridge_beam_spacer() for (i = [0:3]) translate([i*20, 0, 0]) difference() {
  cylinder(d = 16, h = rb_spacer, $fn = 48);
  translate([0, 0, -1]) cylinder(d = m4, h = rb_spacer + 2, $fn = 24);
}
module ridge_beam_world() scale([hinge_sx, 1, 1]) {
  ridge_beam_local();
  for (sy = [-1, 1]) scale([1, sy, 1]) ridge_beam_end_local();
}

// =====================================================================
//  Entrance
// =====================================================================
// local frame: wall-side face at z = 0, outward +z, y up
module door_surround(step = true) difference() {
  union() {
    cylinder(r = R_out, h = 5, $fn = 120);
    // rain hood: top half of a tube
    intersection() {
      difference() {
        cylinder(r = R_out, h = 5 + hood_depth, $fn = 120);
        translate([0, 0, -1]) cylinder(r = R_out - 8, h = hood_depth + 10, $fn = 120);
      }
      translate([-R_out - 1, 0, 0]) cube([2*R_out + 2, R_out + 1, hood_depth + 6]);
    }
    // keystone
    linear_extrude(7.5) polygon([[-8, door_r + 1], [8, door_r + 1], [12, R_out - 8], [-12, R_out - 8]]);
    // step / drip ledge, sloped 8 degrees outward and down (the landing ledge replaces it)
    if (step) multmatrix([[1, 0, 0, 0], [0, 1, -tan(8), 0], [0, 0, 1, 0], [0, 0, 0, 1]])
      translate([-55, -door_r - 6, 0]) cube([110, 6, sill_depth]);
  }
  translate([0, 0, -1]) cylinder(r = door_r, h = 100, $fn = 120);
  // voussoir grooves
  for (a = [7.5 : 15 : 360]) if (sin(a) > -0.55) rotate([0, 0, a]) translate([door_r + 3, -0.6, 4]) cube([R_out - 12 - door_r - 3, 1.2, 10]);
  for (a = door_ring_bolts()) rotate([0, 0, a]) translate([door_r + 14, 0, -1]) cylinder(d = m4, h = 20, $fn = 16);
}
// the surround's six bolts, by angle on the bolt circle, with or without the step. Its bottom pair is the tunnel's
// two lower holes (180 + tun_bolt_a, -tun_bolt_a), which every corner has had since 2026-12-05. Until 2026-12-11 the
// stepped surround's pair was at 240 and 300 degrees, right behind the step, where neither a bolt head nor a nut
// can sit; until 2026-12-12 the mounted one (no step) kept them, but there the one on the landing ledge's side is
// level with the ledge's plate (1.4 mm below its top), which stands 6 mm off the wall: no head fits on the flange.
// The wall's holes at 240 and 300 stay and are filled with silicone.
function door_ring_bolts() = [0, 60, 120, 180, 180 + tun_bolt_a, -tun_bolt_a];

module door_inner_ring() difference() {
  cylinder(r = door_r + 24, h = 4, $fn = 120);
  translate([0, 0, -1]) cylinder(r = door_r, h = 10, $fn = 120);
  for (a = [0 : 60 : 300]) rotate([0, 0, a]) translate([door_r + 14, 0, -1]) cylinder(d = m4, h = 10, $fn = 16);
  // the tunnel's four house bolts (the ring is their washer inside the house; the pattern is symmetric)
  for (b = tun_bolts) translate([b[0], b[1] - door_z, -1]) cylinder(d = m4, h = 10, $fn = 16);
}

// ---- cornered entrance tunnel (world frame for a mount on the right; mirrored for the left) ----
function tun_yb() = -hy - relief;                      // back face against the siding
function tun_yo() = tun_yb() - 2*tun_t - tun_wi;       // outer face of the front wall
module tun_plane() translate([0, tun_yb(), tun_z0]) rotate([tun_ay, 0, 0]) rotate([0, tun_ax, 0]) children();
tun_tabs = [for (lx = [tun_end + 12, tun_run - 14], ly = [-tun_t - 7, -(tun_wi + tun_t) + 7]) [lx, ly]];
tun_floor_z = door_sill;   // the floor's underside: sits on the landing when mounted

module tunnel_body_world() if (tun_ground) tunnel_landing_world(); else scale([entry_sx, 1, 1]) {
  yb = tun_yb(); yo = tun_yo(); L = tun_run - tun_end; zf = tun_floor_z;
  zg = zf;   // bottom of the walls: on the landing
  H = 200;
  difference() {
    union() {
      intersection() {
        union() {
          translate([tun_end, yo, zg]) cube([L, yb - yo, tun_floor_t]);              // floor
          translate([tun_end, yb - tun_t, zg]) cube([L, tun_t, H]);                   // back wall
          translate([tun_end, yo, zg]) cube([L, tun_t, H]);                           // front wall
          translate([tun_end, yo, zg]) cube([2*tun_t, yb - yo, H]);                   // closed end, thick enough for a door bolt
          // lintel over the mouth: stops near-horizontal rain skimming under the roof to the doorway
          // with 45 degree haunches at the walls; the 80 mm flat between them stands on a breakaway comb when printed
          translate([tun_run - 8, 0, 0]) rotate([90, 0, 90]) linear_extrude(8)
            polygon([[yo, tun_lintel_z - 35], [yo + tun_t, tun_lintel_z - 35], [yo + tun_t + 35, tun_lintel_z],
                     [yb - tun_t - 35, tun_lintel_z], [yb - tun_t, tun_lintel_z - 35], [yb, tun_lintel_z - 35], [yb, 400], [yo, 400]]);
          // round boss that fills the siding cut-out round the door and carries the bolts
          intersection() {
            translate([0, -hy - 0.01, door_z]) rotate([90, 0, 0]) cylinder(r1 = R_out, r2 = R_out - relief, h = relief + 0.01, $fn = 120);   // 45 degree rim: no ledge at its bottom
            translate([tun_end, -hy - 10, zf]) cube([L, 20, 300]);
          }
        }
        tun_plane() translate([-1000, -1000, -1000]) cube([2000, 2000, 1000]);        // walls stop at the roof plane
      }
      // screw tabs for the roof, with 45 degree gussets so the body prints without support
      for (t = tun_tabs) hull() {
        tun_plane() translate([t[0] - 7, t[1] < -tun_wi/2 ? t[1] - 10.5 : t[1] - 7, -6]) cube([14, t[1] < -tun_wi/2 ? 17.5 : 16, 6 - 0.01]);
        tun_plane() translate([t[0] - 7, t[1] < -tun_wi/2 ? t[1] - 11.5 : t[1] + 7, -26]) cube([14, t[1] < -tun_wi/2 ? 3.5 : 2, 1]);
      }
    }
    // the doorway, a teardrop with its point above the roof, like the on-legs box: open to the top, so the back wall
    // needs no bridge, and its 45 degree sides leave room for the two upper house bolts. (Until 2026-12-12 it was
    // open straight up, and the body used the door ring's holes at 0, 180, 240 and 300 degrees: only the 0 degree
    // one passed through the body; 240 and 300 were notches in its bottom edge and 180 fell outside its closed end.)
    intersection() {   // above the tunnel floor, so the cut never grazes the floor's underside
      translate([0, -hy + 1, door_z]) rotate([90, 0, 0]) linear_extrude(relief + tun_t + 2)
        hull() { circle(door_r, $fn = 120); translate([0, door_r*sqrt(2)]) square(0.01, center = true); }
      translate([-200, -hy - 50, zf + tun_floor_t]) cube([400, 100, 400]);
    }
    // the four house bolts, as on legs (tun_bolts); round holes, since the landing ledge sets the height
    for (b = tun_bolts) translate([b[0], -hy + 1, b[1]]) rotate([90, 0, 0]) cylinder(d = m4, h = relief + tun_t + 2, $fn = 16);
    // pilot holes for the roof screws
    for (t = tun_tabs) tun_plane() translate([t[0], t[1], -16]) cylinder(d = pilot, h = 17, $fn = 16);
    // floor drains past the doorway
    if (tun_windows) for (xc = [-30, 70]) tun_window_cut(xc, door_sill + tun_floor_t + 59);
    for (x = [door_r + 25 : 25 : tun_run - 15], y = [yo + 25 : 25 : yb - 20]) translate([x, y, zf - 1]) cylinder(d = drain_d, h = tun_floor_t + 2, $fn = 16);
  }
  if (tun_siding && tun_windows) for (xc = [-30, 70]) tun_window_trim(xc, door_sill + tun_floor_t + 59);
}

// roof, built flat in the roof plane's frame (x along the house, y out from the wall), shingles up
module tunnel_roof_local() {
  x0 = tun_end - 2; x1 = tun_run + 14; y0 = -(tun_wi + 2*tun_t) - 20; t = tun_roof_t;   // closed end: 2 mm, clear of the latch
  difference() {
    union() {
      translate([x0, y0, 0]) cube([x1 - x0, -y0 - 2, t]);   // 2 mm off the siding: the double slope leans the back edge in
      translate([x0, -6, 0]) cube([90 - x0, 4, t + 10]);    // flashing upstand against the wall (stops short of the roof latch)
      // fish-scale shingles: courses run across the roof and step down towards the mouth, the way it falls
      // (tun_ax = 9 degrees that way, only tun_ay = 3 outwards; before 2026-12-06 they stepped towards the outer edge)
      tun_roof_shingles(x1, y0, x1 - x0 - 2, t);
    }
    for (p = tun_tabs) translate([p[0], p[1], -1]) cylinder(d = screw_clear, h = 20, $fn = 16);
  }
}
// the shingles module works along u from an eave at u = 0; here the eave is the low end at x = xe, and u runs back
// up the roof towards -x
module tun_roof_shingles(xe, y0, Lsh, t) translate([0, 0, t - roof_t]) multmatrix([[-1, 0, 0, xe], [0, 1, 0, 0], [0, 0, 1, 0]])
  shingles(y0, -6, Lsh);
module tunnel_roof_world() scale([entry_sx, 1, 1]) tun_plane() tunnel_roof_local();

// siding on the outer face of the front wall above the walking surface: V-grooves every 25 mm, like the house
module tun_siding_cuts(x0, x1) let(yo = tun_yo())
  for (z = [door_sill + 20 : 25 : 260]) translate([x0, yo - 0.01, z]) rotate([0, 90, 0]) linear_extrude(x1 - x0)
    polygon([[-1, -0.1], [1, -0.1], [0, 1.1]]);
// raised trim round a window on the outer face, with a sloped sill
module tun_window_trim(xc, zc, w = 80, h = 80, c = 25) let(yo = tun_yo()) difference() {
  translate([0, yo + 0.01, 0]) rotate([90, 0, 0]) linear_extrude(3)
    offset(delta = 8) polygon([[xc - w/2, zc - h/2], [xc + w/2, zc - h/2], [xc + w/2, zc + h/2 - c], [xc + w/2 - c, zc + h/2],
                               [xc - w/2 + c, zc + h/2], [xc - w/2, zc + h/2 - c]]);
  // sloped top on the bottom bar, so rain runs off instead of sitting on a ledge
  translate([xc - w/2 - 10, 0, 0]) rotate([90, 0, 90]) linear_extrude(w + 20)
    polygon([[yo - 3.1, zc - h/2 + 0.1], [yo - 3.1, zc - h/2 - 3], [yo + 0.01, zc - h/2 + 0.1]]);
  translate([0, yo + 2, 0]) rotate([90, 0, 0]) linear_extrude(10)
    polygon([[xc - w/2, zc - h/2], [xc + w/2, zc - h/2], [xc + w/2, zc + h/2 - c], [xc + w/2 - c, zc + h/2],
             [xc - w/2 + c, zc + h/2], [xc - w/2, zc + h/2 - c]]);
  // 45 degree underside on the bottom bar, so it doesn't start as a 3 mm ledge
  let(zt = zc - h/2 - 8) translate([xc - w/2 - 10, 0, 0]) rotate([90, 0, 90]) linear_extrude(w + 20)
    polygon([[yo - 3.1, zt - 0.1], [yo - 3.1, zt + 3.1], [yo + 0.01, zt - 0.1]]);
}
// a window in the outer wall: opening with 45 degree top corners, and a pocket for the pane on the inside face
// (head: a 45 degree roof over the pocket, so its top edge is not a 2 mm ledge printed in mid-air)
module tun_window_cut(xc, zc, w = 80, h = 80, c = 25, head = false) let(yo = tun_yo()) {
  if (head) translate([xc - w/2 - 4.3, 0, 0]) rotate([90, 0, 90]) linear_extrude(w + 8.6)
    polygon([[yo + tun_t - 2.2, zc + h/2 + 4.29], [yo + tun_t + 1, zc + h/2 + 4.29], [yo + tun_t + 1, zc + h/2 + 4.3 + 3.2]]);
  translate([0, yo + tun_t + 1, 0]) rotate([90, 0, 0]) linear_extrude(tun_t + 2)
    polygon([[xc - w/2, zc - h/2], [xc + w/2, zc - h/2], [xc + w/2, zc + h/2 - c], [xc + w/2 - c, zc + h/2],
             [xc - w/2 + c, zc + h/2], [xc - w/2, zc + h/2 - c]]);
  translate([xc - w/2 - 4.3, yo + tun_t - 2.2, zc - h/2 - 4.3]) cube([w + 8.6, 3.2, h + 8.6]);
}
tun_ramp_drop = tun_roof_t + shingle_t + 1;   // the extension's roof starts this far below, so it tucks under the door section's roof
module tun_ramp_plane() translate([tun_run, tun_yb(), tun_z0 - tun_run*tan(tun_ax) - tun_ramp_drop]) rotate([tun_ay, 0, 0]) rotate([0, tun_ramp_ax, 0]) children();
tun_ramp_tabs = [for (lx = [22, (tun_ramp_end - tun_run)/cos(tun_ramp_ax) - 14], ly = [-tun_t - 7, -(tun_wi + tun_t) + 7]) [lx, ly]];

// ---- on legs: the landing box, its vaulted base and the ramp (in the tunnel's own frame, mouth towards +x) ----
// Redesigned 2026-12-05 (see TUNNEL.md). The first landing, a deck on four posts printed in one piece, failed: its
// beams' undersides printed in mid-air and the nozzle knocked over the modelled support tree. Now nothing prints
// over air:
//  - the landing is a box with a flat underside (tunnel_body): it prints floor down, like the mounted tunnel;
//  - under it stands the base (tunnel_base): four pillars carrying two pointed vaults that cross, so arches spring
//    from each pillar and meet in the middle. It prints upside down, so the vaults face up;
//  - the ramp (tunnel_ramp) is a flat slab between its two walls, and prints lying on that slab.
// The box is bolted to the house through four new holes on the door's bolt circle (tun_bolts).
function tun_zg() = zb - leg_h;                                                           // the ground
function tun_land_top(x) = door_sill + tun_floor_t - (x - tun_end)*tan(tun_land_tilt);    // the landing's walking surface
function tun_box_z0() = tun_land_top(tun_step_x) - tun_floor_t;                           // the box's flat underside: the base's top
function tun_ramp_top(x) = tun_land_top(tun_step_x) - tun_ramp_lip - (x - tun_step_x)*tan(tun_ramp_a);
function tun_ramp_under(x) = tun_ramp_top(x) - tun_floor_t/cos(tun_ramp_a);
function tun_walk_z(x) = x <= tun_step_x ? tun_land_top(max(x, tun_end)) : max(tun_zg(), tun_ramp_top(x));
tun_land_windows = [-42, 35];
tun_ramp_windows = [[135, 80], [222, 55]];
// the four bolts to the house, on the door's bolt circle at tun_bolt_a above and below the horizontal: [x, z]
tun_bolts = [for (a = [tun_bolt_a, 180 - tun_bolt_a, 180 + tun_bolt_a, -tun_bolt_a]) [(door_r + 14)*cos(a), door_z + (door_r + 14)*sin(a)]];
// screws down through the box's floor into the base's pillar heads: [x, y from the tunnel's centre line]
tun_box_screws = [for (x = [tun_end + 18, tun_step_x - 26], dy = [-1, 1]) [x, dy*(tun_wi/2 - 11)]];
// tongues on the box that slide inside the ramp's walls: [on the back wall?, bottom, top, [bolt heights]]
// (the back one starts above the lower house bolt, the front one above the ramp's first window pane)
tun_tongue_l = 12;
tun_tongues = [[true, 85, 156, [100, 145]], [false, 124, 172, [142, 162]]];

// a roof screw tab, in a roof plane's frame: a pad under the roof on a gusset that runs down into the wall
// (the gusset's foot lies inside the wall or beyond it, and tun_tabs_clip trims it, so no ledge is left under it)
module tun_tab(t, drop = 26) let(front = t[1] < -tun_wi/2) hull() {
  translate([t[0] - 7, front ? t[1] - 10.5 : t[1] - 7, -6]) cube([14, front ? 17.5 : 16, 6 - 0.01]);
  translate([t[0] - 7, front ? t[1] - 15.5 : t[1] + 10, -drop - 6]) cube([14, 3, 0.01]);
}
module tun_tabs_clip() intersection() {
  union() children();
  translate([-1000, tun_yo() + 0.01, -1000]) cube([2000, tun_yb() - tun_yo() - 0.02, 2000]);
}
// a tongue: a plate against the inside of a box wall, running tun_tongue_l past the joint, where its underside is
// 45 degrees; a 45 degree gusset carries the part on the wall
module tun_tongue(g) let(back = g[0], z0 = g[1], z1 = g[2], yo = tun_yo(), yb = tun_yb(), x1 = tun_step_x, L = tun_tongue_l,
                         ya = back ? yb - 2*tun_t - 0.3 : yo + tun_t + 0.3) {
  translate([0, ya + tun_t, 0]) rotate([90, 0, 0]) linear_extrude(tun_t)
    polygon([[x1 - 15, z0], [x1, z0], [x1 + L, z0 + L], [x1 + L, z1], [x1 - 15, z1]]);
  translate([x1 - 15, back ? yb - tun_t - 0.31 : yo + tun_t - 0.01, z0]) cube([15, 0.32, z1 - z0]);
  let(yw = back ? yb - tun_t + 0.01 : yo + tun_t - 0.01, d = back ? -4.32 : 4.32)
    translate([x1 - 15, 0, 0]) rotate([90, 0, 90]) linear_extrude(15) polygon([[yw, z0], [yw + d, z0], [yw, z0 - abs(d)]]);
}

// the landing box. Its floor is flat underneath and falls tun_land_tilt on top, towards the ramp. The doorway in its
// back wall is a teardrop with its point above the roof, so it is open at the top and the wall beside it rises at
// 45 degrees and carries the two upper house bolts.
module tunnel_landing_local() {
  yb = tun_yb(); yo = tun_yo(); yc = (yo + yb)/2; x0 = tun_end; x1 = tun_step_x; L = x1 - x0; z0 = tun_box_z0();
  difference() {
    union() {
      intersection() {
        union() {
          translate([0, yb, 0]) rotate([90, 0, 0]) linear_extrude(yb - yo)
            polygon([[x0, tun_land_top(x0)], [x1, tun_land_top(x1)], [x1, z0], [x0, z0]]);
          translate([x0, yb - tun_t, z0]) cube([L, tun_t, 300]);                      // back wall
          translate([x0, yo, z0]) cube([L, tun_t, 300]);                              // front wall
          translate([x0, yo, z0]) cube([2*tun_t, yb - yo, 300]);                      // closed end
          // round boss that fills the siding's cut-out round the door (45 degree rim, standing on the bed)
          intersection() {
            translate([0, -hy - 0.01, door_z]) rotate([90, 0, 0]) cylinder(r1 = R_out, r2 = R_out - relief, h = relief + 0.01, $fn = 120);
            translate([x0, -hy - 10, z0]) cube([L, 20, 400]);
          }
        }
        tun_plane() translate([-1000, -1000, -1000]) cube([2000, 2000, 1000]);
      }
      tun_tabs_clip() for (t = tun_tabs) if (t[0] < 0) tun_plane() tun_tab(t);
      for (g = tun_tongues) tun_tongue(g);
    }
    // the doorway, above the floor
    intersection() {
      translate([0, -hy + 1, door_z]) rotate([90, 0, 0]) linear_extrude(relief + tun_t + 2)
        hull() { circle(door_r, $fn = 120); translate([0, door_r*sqrt(2)]) square(0.01, center = true); }
      translate([-200, -hy - 50, door_sill + tun_floor_t]) cube([400, 100, 400]);
    }
    // the house bolts: upright slots, so the tunnel can settle on its own feet without hanging on them
    for (b = tun_bolts) hull() for (dz = [-tun_bolt_slot, tun_bolt_slot])
      translate([b[0], -hy + 1, b[1] + dz]) rotate([90, 0, 0]) cylinder(d = m4, h = relief + tun_t + 2, $fn = 16);
    for (t = tun_tabs) if (t[0] < 0) tun_plane() translate([t[0], t[1], -16]) cylinder(d = pilot, h = 17, $fn = 16);
    // bolt holes through the tongues
    for (g = tun_tongues, z = g[3]) translate([x1 + tun_tongue_l/2, g[0] ? yb - 2*tun_t - 1.3 : yo + tun_t - 0.7, z])
      rotate([-90, 0, 0]) cylinder(d = m4, h = tun_t + 2, $fn = 16);
    // countersunk screws into the base
    for (s = tun_box_screws) translate([s[0], yc + s[1], 0]) {
      translate([0, 0, z0 - 1]) cylinder(d = screw_clear, h = 30, $fn = 16);
      translate([0, 0, tun_land_top(s[0]) - 2.8]) cylinder(d1 = screw_clear, d2 = 9.4, h = 2.3, $fn = 24);
      translate([0, 0, tun_land_top(s[0]) - 0.51]) cylinder(d = 9.4, h = 5, $fn = 24);
    }
    if (tun_windows) for (xc = tun_land_windows) tun_window_cut(xc, door_sill + tun_floor_t + 59, 70, head = true);
    if (tun_siding) intersection() {
      tun_siding_cuts(x0, x1);
      translate([x0 - 1, yo - 1, door_sill + tun_floor_t]) cube([L + 2, 3, 400]);
    }
  }
  if (tun_siding && tun_windows) for (xc = tun_land_windows) tun_window_trim(xc, door_sill + tun_floor_t + 59, 70);
}
module tunnel_landing_world() scale([entry_sx, 1, 1]) tunnel_landing_local();

// the base: a block under the box, hollowed by two pointed vaults that cross (one along the tunnel, one across it),
// like the crossing of a cathedral: four pillars, an open gothic arch on every side, and the groins springing from
// each pillar to meet in the middle. Each arch is two circular arcs that leave the pillars upright and meet in a
// point tun_base_crown under the top; the narrower vault is the more pointed, so both reach the same crown.
// The upper part of an arc is flatter than 45 degrees, so the base prints upside down, its flat top on the bed:
// every vault surface then faces up, and the feet's flares are the only overhangs (45 degrees).
// It is set in tun_base_inset from the box's faces, so water drips clear of the joint.
// half a pointed arch, as points from the springing at [c - h, zs] up to the point at [c, zs + R] (s = -1: the other half)
function tun_arc(c, h, zs, R, s = 1, n = 24) = let(r = (h*h + R*R)/(2*h), A = asin(R/r))
  [for (k = [0 : n]) let(t = A*k/n) [c - s*(h - r + r*cos(t)), zs + r*sin(t)]];
function tun_arch2d(c, h, zs, R, z0) = concat([[c - h, z0]], tun_arc(c, h, zs, R),
  [for (k = [1 : 24]) tun_arc(c, h, zs, R, -1)[24 - k]], [[c + h, z0]]);
module tunnel_base_local() let(i = tun_base_inset, yo = tun_yo() + i, yb = tun_yb() - i, yc = (tun_yo() + tun_yb())/2,
    x0 = tun_end + i, x1 = tun_step_x - i, xc = (x0 + x1)/2, a = (x1 - x0)/2, b = (yb - yo)/2,
    zg = tun_zg(), zt = tun_box_z0(), zc = zt - tun_base_crown, P = tun_base_post, F = tun_base_foot,
    zs = zg + tun_base_spring, R = zc - zs)
  difference() {
    union() {
      difference() {
        translate([x0, yo, zg]) cube([x1 - x0, yb - yo, zt - zg]);
        translate([0, yb + 50, 0]) rotate([90, 0, 0]) linear_extrude(yb - yo + 100) polygon(tun_arch2d(xc, a - P[0], zs, R, zg - 1));
        translate([x0 - 50, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0 + 100) polygon(tun_arch2d(yc, b - P[1], zs, R, zg - 1));
      }
      // feet: 45 degree flares, for sand
      for (sx = [-1, 1], sy = [-1, 1]) let(px = xc + sx*(a - P[0]/2), py = yc + sy*(b - P[1]/2)) hull() {
        translate([px - P[0]/2, py - P[1]/2, zg + tun_base_foot_h]) cube([P[0], P[1], 0.01]);
        translate([px - F/2, py - F/2, zg]) cube([F, F, 2]);
      }
    }
    for (s = tun_box_screws) translate([s[0], yc + s[1], zt - 26]) cylinder(d = pilot, h = 27, $fn = 16);
  }
module tunnel_base_world() scale([entry_sx, 1, 1]) tunnel_base_local();

// the ramp: a slab tun_floor_t thick from the landing down to the ground, between two walls that carry both roofs.
// It prints lying on the slab, turned tun_ramp_a about y (tunnel_ramp_print), which keeps the walls upright.
// u runs down the ramp and w is square to it
module tun_ramp_xf() translate([tun_step_x, 0, tun_ramp_top(tun_step_x)]) rotate([0, tun_ramp_a, 0]) children();
module tunnel_ramp_local() {
  yb = tun_yb(); yo = tun_yo(); zg = tun_zg(); x0 = tun_step_x; x1 = tun_ramp_end; Lr = (x1 - x0)/cos(tun_ramp_a) + 20;
  difference() {
    union() {
      intersection() {
        union() {
          tun_ramp_xf() translate([-20, yo, -tun_floor_t]) cube([Lr + 20, yb - yo, tun_floor_t]);
          // grip ridges across the ramp every 25 mm, in 26 mm lengths with 8 mm gaps so water runs down between them
          tun_ramp_xf() for (u = [20 : 25 : Lr - 40], y = [yo + tun_t + 4 : 34 : yb - tun_t - 26]) translate([u, y, -0.01]) cube([3, 26, 2]);
          // walls, from the slab's underside up
          intersection() {
            union() {
              translate([x0, yb - tun_t, zg]) cube([x1 - x0, tun_t, 400]);
              translate([x0, yo, zg]) cube([x1 - x0, tun_t, 400]);
            }
            tun_ramp_xf() translate([-200, -1000, -tun_floor_t]) cube([Lr + 400, 2000, 600]);
          }
        }
        translate([x0 + tun_fit, -1000, zg]) cube([x1 - x0 - tun_fit, 2000, 1000]);   // (a little clear of the box)
        // up to the door section's roof before tun_run, its own lower roof after
        union() {
          intersection() { translate([x0 - 30, -1000, -1000]) cube([tun_run - x0 + 30, 2000, 2000]); tun_plane() translate([-1000, -1000, -1000]) cube([2000, 2000, 1000]); }
          intersection() { translate([tun_run, -1000, -1000]) cube([1000, 2000, 2000]); tun_ramp_plane() translate([-1000, -1000, -1000]) cube([2000, 2000, 1000]); }
        }
      }
      // tabs for the door section's roof (over the top of the ramp) and for its own roof; their gussets are deeper
      // than the box's, to stay printable with the ramp lying on its slab
      tun_tabs_clip() {
        for (t = tun_tabs) if (t[0] > 0) tun_plane() tun_tab(t, 28);
        for (t = tun_ramp_tabs) tun_ramp_plane() tun_tab(t, 28);
      }
    }
    // bolt holes for the box's tongues
    for (g = tun_tongues, z = g[3]) translate([x0 + tun_tongue_l/2, g[0] ? yb - tun_t - 1 : yo - 1, z])
      rotate([-90, 0, 0]) cylinder(d = m4, h = tun_t + 2, $fn = 16);
    for (t = tun_tabs) if (t[0] > 0) tun_plane() translate([t[0], t[1], -16]) cylinder(d = pilot, h = 17, $fn = 16);
    for (t = tun_ramp_tabs) tun_ramp_plane() translate([t[0], t[1], -16]) cylinder(d = pilot, h = 17, $fn = 16);
    if (tun_siding) intersection() {
      tun_siding_cuts(x0, x1);
      translate([0, yb, 0]) rotate([90, 0, 0]) linear_extrude(yb - yo + 1)
        polygon([[x1, 400], [x0, 400], [x0, tun_ramp_top(x0) + 2], [x1, tun_ramp_top(x1) + 2]]);
    }
    if (tun_windows) for (w = tun_ramp_windows) tun_window_cut(w[0], w[1], 70, head = true);
  }
  if (tun_siding && tun_windows) intersection() {   // (the first window's sill would dip under the slab at the joint)
    union() for (w = tun_ramp_windows) tun_window_trim(w[0], w[1], 70);
    tun_ramp_xf() translate([-200, -1000, -tun_floor_t]) cube([Lr + 400, 2000, 600]);
  }
}
module tunnel_ramp_world() scale([entry_sx, 1, 1]) tunnel_ramp_local();
// lying on its slab
module tun_ramp_print_xf() translate([0, 0, tun_floor_t]) rotate([0, -tun_ramp_a, 0]) translate([-tun_step_x, 0, -tun_ramp_top(tun_step_x)]) children();

// With the ramp lying on its slab, each ramp window's head and the corner beside it (towards the mouth) end up as
// shallow ceilings, 18 to 27 degrees off the bed. A breakaway comb holds them: upright ribs every bk_pitch and a spine,
// under a solid top bk_ramp_top thick that follows the ceiling bk_gap below it, on snip-off tabs on the sill. The top
// matters: at 18-27 degrees each layer of the ceiling sticks out 0.6-0.9 mm past the one below, so it can't bridge
// from rib to rib (the first ramp, 2026-12-07, came out stringy between them). The comb spans the ceiling's full
// depth, the 3 mm trim and the wall up to the pane pocket (the first one covered only the 4 mm wall, so the trim's
// part of each head had nothing under it).
// 2D, in the wall's own x-z: the opening, less the gap under its ceilings (and less the tabs' height above the sill)
module tun_ramp_comb2d(xc, zc, w, h, c, tabs) let(a = tun_ramp_a, n = [sin(a), cos(a)], d = [cos(a), -sin(a)],
    W = [[xc - w/2, zc - h/2], [xc + w/2, zc - h/2], [xc + w/2, zc + h/2 - c], [xc + w/2 - c, zc + h/2], [xc - w/2 + c, zc + h/2], [xc - w/2, zc + h/2 - c]],
    ua = [xc - w/2 + c, zc + h/2]*d + 1, ub = [xc + w/2, zc + h/2 - c]*d - 1.5)
  intersection() {
    polygon(W);
    translate(-(bk_gap + 0.05)*n) polygon(W);
    translate((tabs ? 0 : bk_tab_h)*n) polygon(W);
    polygon([ua*d - 500*n, ub*d - 500*n, ub*d + 500*n, ua*d + 500*n]);
  }
module tun_ramp_comb_ribs2d(xc, zc, w, h, c) let(a = tun_ramp_a, n = [sin(a), cos(a)], d = [cos(a), -sin(a)],
    ua = [xc - w/2 + c, zc + h/2]*d + 1, ub = [xc + w/2, zc + h/2 - c]*d - 1.5, k = max(1, round((ub - ua - bk_t)/bk_pitch)))
  for (j = [0 : k]) let(u = ua + (ub - ua - bk_t)*j/k) polygon([u*d - 500*n, (u + bk_t)*d - 500*n, (u + bk_t)*d + 500*n, u*d + 500*n]);
module tun_ramp_comb(xc, zc, w = 70, h = 80, c = 25) let(yo = tun_yo(), a = tun_ramp_a, n = [sin(a), cos(a)],
    y0 = yo - 2.8, y1 = yo + tun_t - 2.4) {   // trim's outer face to the pane pocket, 0.2 mm in from each
  translate([0, (y0 + y1 + bk_t)/2, 0]) rotate([90, 0, 0]) linear_extrude(bk_t) tun_ramp_comb2d(xc, zc, w, h, c, false);
  translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) {
    intersection() { tun_ramp_comb2d(xc, zc, w, h, c, false); tun_ramp_comb_ribs2d(xc, zc, w, h, c); }
    difference() { tun_ramp_comb2d(xc, zc, w, h, c, false); translate(-bk_ramp_top*n) tun_ramp_comb2d(xc, zc, w, h, c, false); }
  }
  // tabs on the wall's own sill (the trim's sill slopes away outside it, the pocket's sits lower inside)
  if (bk_tabs) translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - yo)
    intersection() { tun_ramp_comb2d(xc, zc, w, h, c, true); tun_ramp_comb_ribs2d(xc, zc, w, h, c); }
}
module tunnel_ramp_print() scale([entry_sx, 1, 1]) tun_ramp_print_xf() {
  tunnel_ramp_local();
  if (print_supports && tun_windows) for (w = tun_ramp_windows) tun_ramp_comb(w[0], w[1]);
}

// Drill guide for the tunnel's four house bolts, for corners printed without them (and for the door ring's own six).
// It plugs into the door opening from outside, the teardrop's point up, flat on the cleared siding. The tunnel's
// four holes have a ring engraved round them; the other six are the door surround's.
module door_drill_jig(t = 6) difference() {
  union() {
    difference() { cylinder(r = door_r + 22, h = t, $fn = 120); translate([0, 0, -1]) cylinder(r = door_r - 4, h = t + 2, $fn = 120); }
    linear_extrude(t + 4) difference() { offset(delta = -0.25) teardrop2d(door_r + 4); teardrop2d(door_r - 1); }
  }
  for (b = tun_bolts) translate([b[0], b[1] - door_z, 0]) {
    translate([0, 0, -1]) cylinder(d = 4.2, h = t + 2, $fn = 16);
    translate([0, 0, -0.01]) difference() { cylinder(d = 13, h = 0.6, $fn = 32); cylinder(d = 10.6, h = 0.6, $fn = 32); }
  }
  for (a = [0 : 60 : 300]) rotate([0, 0, a]) translate([door_r + 14, 0, -1]) cylinder(d = 4.2, h = t + 2, $fn = 16);
}
// Drill guide for the third gable screw on a fixed roof panel printed before 2026-12-07 (2026-12-07). It sits on
// the panel along the gable screw line, its underside cast from the panel's shingles, with two pegs in the holes of
// the two gable screws already there (take those screws out first). The guide hole, square to the roof, is where the
// new screw goes, 70 mm from the centre line. jsy: -1 for the front panel, 1 for the back. Built in the left slope's
// frame, like the panels.
rj_t = 10;                                  // thickness over the shingles
rj_peg = 4.3;                               // pegs into the 4.8 mm screw holes
rj_ss = [195, 140, 70];                     // the two old gable screws, then the new one
function rj_top() = roof_t + shingle_t + 0.6 + rj_t;   // the flat top, over the screw pads
module roof_jig_local(jsy) let(ly = jsy*(idp/2 + 1.5), pts = [for (s = rj_ss) [-s, ly]]) {
  difference() {
    hull() for (p = pts) screw_xf(p) translate([0, 0, roof_t]) cylinder(d = 26, h = rj_top() - roof_t, $fn = 48);
    // the panel, with play: 0.3 mm off its surface and 0.8 mm either way along the slope (the pegs locate it)
    for (du = [-0.8, 0, 0.8]) translate(du*[cos(pitch), 0, sin(pitch)] + 0.3*[-sin(pitch), 0, cos(pitch)])
      intersection() {
        scale([-hinge_sx, 1, 1]) roof_panel(hinge_sx, jsy);
        hull() for (p = pts) screw_xf(p) translate([0, 0, -2]) cylinder(d = 32, h = rj_top() + 4, $fn = 24);
      }
    // room round the pegs, and a recess where a newer panel has a pad (old ones have none)
    for (p = [pts[0], pts[1]]) screw_xf(p) translate([0, 0, roof_t - 1]) cylinder(d = 6, h = shingle_t + 0.6 + 1.3, $fn = 24);
    screw_xf(pts[2]) translate([0, 0, roof_t - 1]) cylinder(d = 17, h = shingle_t + 0.6 + 1.3, $fn = 48);
    // the drill guide, for the 3.4 mm pilot
    screw_xf(pts[2]) translate([0, 0, -1]) cylinder(d = 3.6, h = rj_top() + 2, $fn = 24);
  }
  // pegs, 6 mm into the old screws' holes, pointed so they find them
  for (p = [pts[0], pts[1]]) screw_xf(p) translate([0, 0, roof_t + shingle_t + 0.9]) mirror([0, 0, 1]) {
    cylinder(d = rj_peg, h = 5, $fn = 24);
    translate([0, 0, 5 - 0.01]) cylinder(d1 = rj_peg, d2 = 2.5, h = 1, $fn = 24);
  }
}
// both, flat top on the bed, pegs up
module roof_drill_jig() for (jsy = [-1, 1]) let(ly = jsy*(idp/2 + 1.5), x2 = -rj_ss[2])
  translate([0, jsy*20, rj_top()]) rotate([180, 0, 0]) rotate([0, pitch, 0]) translate(-[x2, ly, roof_z(x2)]) roof_jig_local(jsy);

// its roof, flat in its own plane, tucked 14 mm under the door section's roof
module tunnel_ramp_roof_local() {
  x1 = (tun_ramp_end - tun_run)/cos(tun_ramp_ax) + 14; y0 = -(tun_wi + 2*tun_t) - 20; t = tun_roof_t;
  difference() {
    union() {
      translate([0.5, y0, 0]) cube([x1 - 0.5, -y0 - 2, t]);
      tun_roof_shingles(x1, y0, x1 - 16, t);   // the first 14 mm tuck under the door section's roof
    }
    for (p = tun_ramp_tabs) translate([p[0], p[1], -1]) cylinder(d = screw_clear, h = 20, $fn = 16);
  }
}
module tunnel_ramp_roof_world() scale([entry_sx, 1, 1]) tun_ramp_plane() tunnel_ramp_roof_local();

// =====================================================================
//  Legs and floor keys
// =====================================================================
leg_nut_h = 10;
module leg() difference() {
  union() {
    cylinder(d1 = 28, d2 = 40, h = leg_h);
    if (leg_foot_d > 0) {   // wide foot, coned up into the leg (prints foot down, no overhang)
      cylinder(d = leg_foot_d, h = 4);
      translate([0, 0, 4]) cylinder(d1 = leg_foot_d, d2 = 30, h = (leg_foot_d - 30)/2);
    }
  }
  translate([0, 0, -1]) cylinder(d = m6, h = leg_h + 2);
  // M6 nut. 10 deep (was 6: an M6 x 70 reached only 3 to 4 mm into the nut), so a nyloc is fully on the thread
  // and stays 4 mm above the ground. The foot round it is solid and 72 mm across at the pocket's roof.
  translate([0, 0, -0.01]) cylinder(r = 10/sqrt(3) + 0.25, h = leg_nut_h, $fn = 6);
  if (leg_foot_d == 0) translate([0, 0, 10]) rotate_extrude() translate([14 + 10*6/leg_h, 0]) circle(r = 1.4, $fn = 4);
}

// printed upside down: the plate's top face goes on the bed
module center_leg() difference() {
  union() {
    cylinder(d = 100, h = 8);
    cylinder(d1 = 44, d2 = 32, h = leg_h);
    // wide foot (this leg prints upside down, so the foot widens upward at 45 degrees)
    if (leg_foot_d > 0) {
      translate([0, 0, leg_h - 4 - (leg_foot_d - 33)/2]) cylinder(d1 = 33, d2 = leg_foot_d, h = (leg_foot_d - 33)/2);
      translate([0, 0, leg_h - 4]) cylinder(d = leg_foot_d, h = 4);
    }
  }
  for (sx = [-1, 1], sy = [-1, 1]) translate([sx*30, sy*30, 0]) {
    translate([0, 0, -1]) cylinder(d = m6, h = 20);
    translate([0, 0, 3]) cylinder(r = 10/sqrt(3) + 0.25, h = 10, $fn = 6);
  }
}

// The key drops into its pocket from above. Only the slab part (bottom slab_t) is the dovetail: drawn size, since
// -0.15 slid with 0.8 mm play and +0.2 held the halves 1 mm apart (2026-11-25). Above the slab it widens by key_stop
// all round, so it rests on the slab's top and can't fall through the pocket, which goes right through the floor
// (2026-11-29). The wide part is notched where ribs run on beyond the pocket: the seam ribs along the seam, and
// on the side seams the floor rib that crosses the key near its middle (notched both sides, as the keys are shared).
key_stop = 2;
key_ribs = [for (x = rib_xs) if (abs(x - key_xk) < 30) x - key_xk];   // floor ribs across the side-seam keys
module bowtie_key() {
  linear_extrude(slab_t) bowtie2d();
  translate([0, 0, slab_t]) linear_extrude(rib_h - 0.2) difference() {
    offset(delta = key_stop) bowtie2d();
    difference() {
      union() {
        square([2*(gap + rib_w + 0.5), 100], center = true);
        for (d = key_ribs, sd = [-1, 1]) translate([0, sd*d]) square([100, rib_w + 1], center = true);
      }
      bowtie2d();   // the drawn outline, 0.15 inside the pocket's, so the notches clear the rib ends too
    }
  }
}
// printed upside down: the wide part on the bed, so nothing overhangs
module bowtie_key_print() translate([0, 0, slab_t + rib_h - 0.2]) rotate([180, 0, 0]) bowtie_key();

// =====================================================================
//  Mount rails (mount frame: wall face at y = 0, outward +y; placed with mount_xf)
// =====================================================================
module rail_section(pts) translate([-rail_len/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(rail_len) polygon(pts);
module y_hole(x, z, d, y0 = -1, h = 120) translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(d = d, h = h, $fn = 16);
module y_hex(x, z, y0, h, af) translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(r = af/sqrt(3) + 0.3, h = h, $fn = 6);
// countersunk wood-screw hole along +y, head on the side facing the house
module screw_hole_y(x, z, y0) {
  y_hole(x, z, 5, y0 - 1);
  translate([x, y0 - 6, z]) rotate([-90, 0, 0]) cylinder(d1 = 16, d2 = 5, h = 5.5 + 6, $fn = 24);
}
// bevel line shared by both cleats: z = cleat_zh - y (lower at the mounting-surface side)
module fence_house_cleat() difference() {
  rail_section([[0, cleat_top], [cleat_t - 0.3, cleat_top], [cleat_t - 0.3, cleat_zh - cleat_t + 0.3], [0, cleat_zh]]);
  for (x = rail_xs, z = cleat_bolt_z) { y_hole(x, z, m5); y_hex(x, z, 10, 40, 8); }
  for (x = lock_xs) y_hole(x, lock_z[0], 5.2);
}

// mount cleat profile: below the bevel, bevel high at the house side so the house cleat is pulled in
function mount_cleat_pts(y_back) = [[4, cleat_zh - 4 - 0.4], [cleat_t, cleat_zh - cleat_t - 0.4], [y_back, cleat_zh - cleat_t - 0.4],
                                    [y_back, 48], [4, 48]];

module fence_post_cleat() difference() {
  rail_section(mount_cleat_pts(cleat_t));
  for (x = [-110, -40, 40, 110]) screw_hole_y(x, 64, 4);
}

module fence_standoff() difference() {
  rail_section([[0, standoff_z[0]], [cleat_t, standoff_z[0]], [cleat_t, standoff_z[1]], [0, standoff_z[1]]]);
  for (x = rail_xs, z = standoff_bolt_z) { y_hole(x, z, m5); y_hole(x, z, 12, 10); }
  for (x = lock_xs) y_hole(x, lock_z[1], 5.2);
}

// Tree plate: the mount cleat on a backing board that straps to the trunk. The standoff and the house
// cleat bear on its front face, and the support brackets bolt to its lower part.
module tree_plate() {
  yb = cleat_t + tree_back_t;
  difference() {
    union() {
      rail_section(mount_cleat_pts(cleat_t + 1));
      translate([-rail_len/2, cleat_t, tree_plate_bottom]) cube([rail_len, tree_back_t, cleat_top - tree_plate_bottom]);
    }
    // strap channels along the plate
    for (z = [cleat_top - 22, 24, tree_plate_bottom + 40]) translate([-rail_len/2 - 1, cleat_t + 6, z - strap_w/2]) cube([rail_len + 2, strap_t, strap_w]);
    // V-groove that centres it on the trunk
    translate([0, 0, tree_plate_bottom - 1]) linear_extrude(cleat_top - tree_plate_bottom + 2)
      polygon([[-14, yb + 0.01], [14, yb + 0.01], [0, yb - 10]]);
    // pilot holes for the lock screws
    for (x = lock_xs, z = lock_z) y_hole(x, z, 3.5, cleat_t - 1, tree_back_t - 4);
    // bracket bolts: M5 with the nut in a pocket on the trunk side (fit them before strapping)
    for (x = [-30, 30], z = [-40, -95, -145]) { y_hole(x, z, m5, cleat_t - 1, 40); y_hex(x, z, yb - 5, 6, 8); }
  }
}

// Steel shelf brackets (bought), shown for reference: two under the floor centre, bolted through the
// centre-leg holes. Mount frame: arm runs from the mounting surface back under the house.
module steel_brackets() color("#8A8F94") for (x = [-30, 30]) translate([x - 15, 0, 0]) {
  translate([0, cleat_t - 4, zb - bracket_leg]) cube([30, 4, bracket_leg]);
  translate([0, cleat_t - bracket_arm, zb - 4]) cube([30, bracket_arm, 4]);
  hull() {
    translate([13, cleat_t - 4.5, zb - bracket_leg + 20]) cube([4, 0.5, 0.5]);
    translate([13, cleat_t - bracket_arm + 40, zb - 4.5]) cube([4, 0.5, 0.5]);
  }
}

module support_brackets() {
  if (brackets == "printed") color(c_trim) for (s = [-1, 1]) translate([s*30, 0, 0]) scale([s, 1, 1]) printed_bracket();
  else steel_brackets();
}

// Printable support bracket (mount frame, centred on its floor bolts at x = 0). An L-section: flanges
// pb_w wide and a web on the -x side, so the screws through the upright sit on the open side and a
// driver reaches them straight past the diagonal. Printed lying on the web, so every member is loaded
// along its layers.
module printed_bracket() {
  y0 = cleat_t;
  x0 = -21; x1 = x0 + pb_w;
  xd = x0 + 13;  // the diagonal flange stops short of the screw line
  module prof(a, b) translate([a, 0, 0]) rotate([90, 0, 90]) linear_extrude(b - a) children();
  d_lo = [y0 - pb_flange, zb - pb_leg + 11];   // diagonal: upright foot to the arm, between the floor bolts
  d_hi = [y0 - 250, zb - pb_flange];
  difference() {
    union() {
      prof(x0, x1) {
        translate([y0 - pb_flange, zb - pb_leg]) square([pb_flange, pb_leg]);
        translate([y0 - pb_arm, zb - pb_flange]) square([pb_arm - pb_flange + 0.01, pb_flange]);
      }
      prof(x0, xd) {
        hull() { translate(d_lo) circle(r = 7, $fn = 24); translate(d_hi) circle(r = 7, $fn = 24); }
        // fillet in the top corner, web side only
        polygon([[y0 - pb_flange, zb - pb_flange], [y0 - pb_flange, zb - 45], [y0 - 45, zb - pb_flange]]);
      }
      prof(x0, x0 + pb_web) polygon([[y0 - pb_flange, d_lo[1]], [y0 - pb_flange, zb - pb_flange], [d_hi[0], zb - pb_flange]]);
    }
    // keep the arm's top flat and the upright's back flat
    translate([x0 - 1, y0 - pb_arm - 1, zb]) cube([pb_w + 2, pb_arm + 2, 10]);
    translate([x0 - 1, y0, zb - pb_leg - 1]) cube([pb_w + 2, 10, pb_leg + 2]);
    for (d = bracket_bolt_d) translate([0, y0 - d, zb - pb_flange - 1]) cylinder(d = 6.5, h = pb_flange + 2, $fn = 20);
    for (z = bracket_screw_z) translate([0, y0 + 1, z]) rotate([90, 0, 0]) cylinder(d = 5.5, h = pb_flange + 2, $fn = 20);
  }
}

// =====================================================================
//  Landing ledge (world coordinates, built for the right side and mirrored for the left)
// =====================================================================
porch_d = landing_x_end - hx > 40 ? 50 : 30;   // depth of the web and gussets past the corner
module landing_world() scale([entry_sx, 1, 1]) {
  zt = door_sill; zp = zt - landing_t; zf = zb + 2;
  yi = -hy - 6;
  difference() {
    union() {
      // walking plate, outer corners rounded
      translate([0, 0, zp]) linear_extrude(landing_t) offset(r = 10) offset(delta = -10)
        polygon([[landing_x0, yi], [landing_x_end, yi], [landing_x_end, yi - landing_w], [landing_x0, yi - landing_w]]);
      // bolting flange against the front wall
      translate([76, yi, zf]) cube([hx - 76, 6, zt - zf]);
      // web under the stretch in front of the door, kept 6 mm off the wall so it clears the door surround
      translate([landing_x0 + 4, yi - 6, zf]) cube([76 + 1 - landing_x0 - 4, 6, zt - zf]);
      // gussets
      for (x = [landing_x0 + 4, 48, 92, 140, 188, hx - 6]) translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(6)
        polygon([[yi + 0.01, zf], [yi + 0.01, zp + 0.01], [yi - landing_w + 8, zp + 0.01]]);
      // end gusset past the corner, under the part that reaches out to the mounting surface
      // (deeper, and doubled, when it runs past the corner as a porch)
      for (x = landing_x_end - hx > 40 ? [hx + 36, landing_x_end - 8] : [landing_x_end - 8])
        translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(6)
          polygon([[yi - 0.01, zp - porch_d], [yi - 0.01, zp + 0.01], [yi - landing_w + 8, zp + 0.01]]);
      translate([hx, yi - 0.01, zp - porch_d]) cube([landing_x_end - hx - 2, 6, porch_d + 0.02]);
    }
    // drain and grip slots, square to the wall
    for (x = [landing_x0 + 14 : 16 : landing_x_end - 12]) translate([x - 2.5, yi - landing_w + 12, zp - 1]) cube([5, landing_w - 24, landing_t + 2]);
    // bolts to the house
    for (x = landing_bolt_xs) translate([x, yi - 20, landing_bolt_z]) rotate([-90, 0, 0]) cylinder(d = m5, h = 40, $fn = 16);
  }
}

// print upside down: the walking surface goes on the bed
module landing_print() translate([entry_sx > 0 ? -landing_x0 : landing_x_end, -hy, door_sill])
  rotate([180, 0, 0]) landing_world();

// =====================================================================
//  Printable parts (print orientation)
// =====================================================================
module corner_print(sx, sy) translate([0, 0, -zb]) {
  corner(sx, sy);
  if (print_supports) breakaway(sx, sy);
}

// ---------------------------------------------------------------------
//  Breakaway supports, printed with the corner modules and snapped off afterwards.
//  ASA bridges about 40 mm cleanly; the window heads (70 mm), the hatch top (98 mm) and the half door top
//  (35 mm, free at the seam) need holding up. Each support is a comb: thin ribs across the wall every
//  bk_pitch, tied by a spine along the span. It stops bk_gap short of the surface it holds (one 0.30 mm
//  layer, so it doesn't fuse), keeps bk_side away from the sides, and stands on small tabs (bk_tab_h tall)
//  that a flush cutter snips.
// ---------------------------------------------------------------------
// ribs at x0..x1 (every bk_pitch), each the (y, z) polygon prof; spine at y = ys from zs[0] to zs[1]
module bk_comb(x0, x1, prof, ys, zs) {
  n = max(1, round((x1 - x0)/bk_pitch));
  xs = [for (i = [0:n]) x0 + (x1 - x0 - bk_t)*i/n];
  for (x = xs) translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(bk_t) polygon(prof);
  translate([x0, ys - bk_t/2, zs[0]]) cube([x1 - x0, bk_t, zs[1] - zs[0]]);
  if (bk_tabs) for (x = xs) translate([x, ys - 1, zs[0] - bk_tab_h - 0.2]) cube([bk_t, 2, bk_tab_h + 0.21]);
}

// under the lintel's flat (80 mm between its 45 degree haunches), standing on the walking surface walk(x)
module tun_lintel_comb(walk) scale([entry_sx, 1, 1]) let(yo = tun_yo(), yb = tun_yb(), xa = tun_run - 8 + 0.3, xb = tun_run - 0.3,
    xm = (xa + xb)/2, ya = yo + tun_t + 35 + bk_side, yc = yb - tun_t - 35 - bk_side, top = tun_lintel_z - bk_gap,
    n = max(1, round((yc - ya)/bk_pitch))) {
  for (i = [0:n]) let(y = ya + (yc - ya - bk_t)*i/n) {
    translate([0, y + bk_t, 0]) rotate([90, 0, 0]) linear_extrude(bk_t)
      polygon([[xa, walk(xa) + bk_tab_h], [xb, walk(xb) + bk_tab_h], [xb, top], [xa, top]]);
    if (bk_tabs) translate([xm - 1, y, min(walk(xm - 1), walk(xm + 1)) - 0.2]) cube([2, bk_t, bk_tab_h + 0.2 + abs(walk(xm - 1) - walk(xm + 1))]);
  }
  translate([xm - bk_t/2, ya, max(walk(xm - bk_t/2), walk(xm + bk_t/2)) + bk_tab_h]) cube([bk_t, yc - ya, top - max(walk(xm - bk_t/2), walk(xm + bk_t/2)) - bk_tab_h]);
}

module breakaway(sx, sy) {
  zb0 = bk_tab_h;   // combs start this far above the surface they stand on
  // window heads: through the wall core (head at the top of the opening) and the pane pocket (4 mm higher)
  if (peek_on(sx, sy)) face_xf(sx < 0 ? 3 : 2) let(ac = peek_ac(sx, sy), z0 = win_zc - win_h/2, z1 = win_zc + win_h/2)
    bk_comb(ac - win_w/2 + bk_side, ac + win_w/2 - bk_side,
            [[-wt + 0.3, z0 + zb0], [-0.5, z0 + zb0], [-0.5, z1 - bk_gap], [-wt + pane_t - bk_side, z1 - bk_gap],
             [-wt + pane_t - bk_side, z1 + 4 - bk_gap], [-wt + 0.3, z1 + 4 - bk_gap]],
            -wt + pane_t + (wt - pane_t)/2, [z0 + zb0, z1 - bk_gap]);
  // escape hatch: under the flat top between the 45 degree corners, through the core and the frame pad
  if (hatch && sy > 0 && sx * hatch_x > 0)
    bk_comb(hx0 + 21 + bk_side, hx1 - 21 - bk_side,
            [[hy - wt + 0.3, hatch_z0 + zb0], [hy, hatch_z0 + zb0], [hy + relief - 0.5, hatch_z0 + zb0 + 3],
             [hy + relief - 0.5, hz1 - bk_gap], [hy - wt + 0.3, hz1 - bk_gap]],
            hy - wt/2, [hatch_z0 + zb0, hz1 - bk_gap]);
  // door: the flat top of the clipped teardrop, door_r + 4 above its centre, half of it in each front corner
  if (sy < 0) let(r = door_r + 4, xe = r*(sqrt(2) - 1), zt = door_z + r - bk_gap,
                  zbot = function(x) door_z - sqrt(r*r - x*x) + zb0)
    scale([sx, 1, 1]) {
      n = max(1, round((xe - 1 - gap - 0.3)/bk_pitch));
      xs = [for (i = [0:n]) gap + 0.3 + (xe - 1 - gap - 0.3 - bk_t)*i/n];
      for (x = xs) let(z0 = zbot(x + bk_t)) {
        translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(bk_t)
          polygon([[-hy - relief + 0.5, z0 + 3], [-hy, z0], [-idp/2 - 0.3, z0], [-idp/2 - 0.3, zt], [-hy - relief + 0.5, zt]]);
        if (bk_tabs) translate([x, -hy + wt/2 - 1, zbot(x) - zb0 - 0.2]) cube([bk_t, 2, z0 - zbot(x) + zb0 + 0.21]);
      }
      // spine along the core's mid-plane, its foot following the round bottom of the door
      translate([0, -hy + wt/2 + bk_t/2, 0]) rotate([90, 0, 0]) linear_extrude(bk_t)
        polygon(concat([[gap + 0.3, zt], [xe - 1, zt]],
                       [for (i = [0:12]) let(x = xe - 1 - (xe - 1 - gap - 0.3)*i/12) [x, zbot(x)]]));
    }
}

module roof_print(sx, sy) {
  v0 = sy < 0 ? yf : ysplit + gap;
  e = eave_of(sx);
  if (sx < 0) translate([0, -v0, 0]) unslope_left(e) roof_panel(sx, sy);
  else translate([roof_len_e(e) + 1, -v0, 0]) unslope_right(e) roof_panel(sx, sy);
}

module ridge_print(sy, saddle = false) {
  v0 = saddle ? ysplit - 25 : (sy < 0 ? yf : ysplit + gap);
  t0 = saddle ? roof_t + ridge_t + 0.2 : roof_t + 0.2;
  e = eave_of(-1);
  u0 = Lsh_e(e) + 4 + (saddle ? 6 : 0);
  // outer face of one leg on the bed, the other leg rises at 2 x pitch
  v1 = saddle ? ysplit + 25 : (sy < 0 ? ysplit - gap : yb);
  eh = eave_of(hinge_sx);
  if (hinge_on && !saddle) {
    // stood on its end: the profile extrudes straight up; the knuckles and stop ears get breakaway lattices
    ridge_standing(sy);
    if (print_supports) knuckle_combs(sy, v0, v1);
  } else
    translate([0, v1 - v0, ridge_t]) rotate([180, 0, 0]) translate([-u0, -v0, -t0]) unslope_left(e) ridge_cap(sy, saddle);
}

module ridge_standing(sy) let(v0 = sy < 0 ? yf : ysplit + gap, eh = eave_of(hinge_sx))
  translate([hinge_sx > 0 ? 345 : 0, 30, -v0]) rotate([90, 0, 0])
    if (hinge_sx > 0) unslope_right(eh) ridge_cap(sy); else unslope_left(eh) ridge_cap(sy);

// Breakaway supports under the cap's knuckles (stood on end, each knuckle and its stop ear overhang the cap's
// profile). In each gap below a knuckle: a lattice the knuckle's shape, kept bk_side clear of the cap's profile
// (where the fixed knuckles' notch is and where it isn't), bk_gap below the knuckle and above the one under it.
module bk_lattice2d() for (i = [-60 : 3.5 : 60]) {
  translate([i, -1000]) square([bk_t, 2000]);
  translate([-1000, i]) square([2000, bk_t]);
}
module knuckle_combs(sy, v0, v1) let(segs = hinge_segs(v0, v1), caps = [for (sg = segs) if (sg[2] == 1) sg], zend = (segs[0][0] - v0)/2)
  for (k = [0 : len(caps) - 1]) let(sg = caps[k], zl = k == 0 ? 0 : caps[k - 1][1] - v0 + bk_gap, zh = sg[0] - v0 - bk_gap,
                                     zk = (sg[0] + sg[1])/2 - v0, zp = sg[0] - v0 - hinge_gap - hinge_seg/2)
    translate([0, 0, zl]) linear_extrude(zh - zl) {
      intersection() { knuckle_area(sy, zk, zp, zend); bk_lattice2d(); }
      // a ring round the outline ties the lattice into one piece
      difference() { knuckle_area(sy, zk, zp, zend); offset(delta = -bk_t) knuckle_area(sy, zk, zp, zend); }
    }
module knuckle_area(sy, zk, zp, zend) difference() {
  projection(cut = true) translate([0, 0, -zk]) ridge_standing(sy);
  offset(r = bk_side) union() {
    projection(cut = true) translate([0, 0, -zp]) ridge_standing(sy);
    projection(cut = true) translate([0, 0, -zend]) ridge_standing(sy);
  }
}

module rail_print(which) {
  // house-side face down for the parts bolted to the house, mounting-surface face down for the others
  if (which == "fence_house_cleat") rotate([90, 0, 0]) translate([0, 0, -cleat_top]) fence_house_cleat();
  if (which == "fence_post_cleat") rotate([-90, 0, 0]) translate([0, -cleat_t, -48]) fence_post_cleat();
  if (which == "fence_standoff") rotate([90, 0, 0]) translate([0, 0, -standoff_z[1]]) fence_standoff();
  if (which == "tree_plate") rotate([-90, 0, 0]) translate([0, -(cleat_t + tree_back_t), -tree_plate_bottom]) tree_plate();
}

module print_part(p) {
  if (p == "corner_fl") corner_print(-1, -1);
  if (p == "corner_fr") corner_print(1, -1);
  if (p == "corner_bl") corner_print(-1, 1);
  if (p == "corner_br") corner_print(1, 1);
  if (p == "roof_fl") roof_print(-1, -1);
  if (p == "roof_fr") roof_print(1, -1);
  if (p == "roof_bl") roof_print(-1, 1);
  if (p == "roof_br") roof_print(1, 1);
  if (p == "ridge_front") ridge_print(-1);
  if (p == "ridge_back") ridge_print(1);
  if (p == "ridge_saddle") ridge_print(-1, true);
  // both ridge caps as one object with a fixed gap, so their supports and brims can't collide on the plate
  if (p == "ridge_pair") { ridge_print(-1); translate([0, 100, 0]) ridge_print(1); }
  // lying on the face nearest the seam; the beam goes on the bed's diagonal
  if (p == "ridge_beam") translate([276, -7, -rb_x1]) rotate([0, 0, 45]) translate([apex, rb_len/2, 0]) rotate([0, -90, 0]) ridge_beam_local();
  if (p == "ridge_beam_end") translate([288, -152, -rb_x0]) rotate([0, -90, 0]) ridge_beam_end_local();
  if (p == "seam_cap") seam_cap_print(eave_of(mount_sx));
  if (p == "door_surround") door_surround(step = !landing_on);
  // on legs: the landing box, floor down; mounted: the whole body, floor down
  if (p == "tunnel_body") translate([entry_sx > 0 ? -tun_end : tun_run, -tun_yo(), -(tun_ground ? tun_box_z0() : tun_floor_z)]) {
    tunnel_body_world();
    if (print_supports && !tun_ground) tun_lintel_comb(function(x) tun_floor_z + tun_floor_t);
  }
  // upside down, its flat top on the bed
  if (p == "tunnel_base") translate([entry_sx > 0 ? -tun_end : tun_step_x, tun_yb(), tun_box_z0()]) rotate([180, 0, 0]) tunnel_base_world();
  if (p == "door_drill_jig") door_drill_jig();
  if (p == "roof_drill_jig") roof_drill_jig();
  if (p == "ridge_beam_spacer") ridge_beam_spacer();
  if (p == "tunnel_roof") translate([entry_sx > 0 ? -(tun_end - 2) : tun_run + 14, tun_wi + 2*tun_t + 20, 0]) scale([entry_sx, 1, 1]) tunnel_roof_local();
  if (p == "tunnel_ramp") translate([entry_sx*80, -tun_yo(), 0]) tunnel_ramp_print();
  if (p == "tunnel_ramp_roof") translate([0, tun_wi + 2*tun_t + 20, 0]) tunnel_ramp_roof_local();
  if (p == "door_inner_ring") door_inner_ring();
  if (p == "leg") leg();
  if (p == "center_leg") center_leg();
  if (p == "support_bracket") translate([zb, -(cleat_t - pb_arm), 0]) rotate([0, -90, 0]) translate([21, 0, 0]) printed_bracket();
  if (p == "bowtie_key") bowtie_key_print();
  if (p == "landing") landing_print();
  if (p == "latch_keeper") latch_keeper_print();
  if (p == "latch_keeper_mirrored") latch_keeper_print(true);
  if (p == "latch_hook") latch_hook_print();
  if (p == "latch_hook_mirrored") latch_hook_print(true);
  if (p == "prop_rod" || p == "prop_socket" || p == "prop_bracket" || p == "prop_clip") prop_print(p);
  if (p == "window_retainer") window_retainer();
  if (p == "hatch_frame") translate([-hf[0], 0, 0]) rotate([90, 0, 0]) translate([0, -hy, -(hatch_z0 - 12)]) hatch_frame_world();
  if (p == "hatch_flap") translate([-hf[0], 0, 0]) rotate([90, 0, 0]) translate([0, -hyl_f, -(hatch_z0 - 10)]) hatch_flap_world();
  if (p == "fence_house_cleat" || p == "fence_post_cleat" || p == "fence_standoff" || p == "tree_plate") rail_print(p);
}

// =====================================================================
//  Assembly, exploded view and plate layout
// =====================================================================
c_wall = "#A7ABAD";   // grey walls
c_roof = "#F4F4F1";   // white roof: reflects the sun
c_trim = "#00A6A0";   // green trim: the owner's green ASA
c_leg = "#00A6A0";

module assembly(e = 0) {
  for (sx = [-1, 1], sy = [-1, 1]) color(c_wall) translate([sx*e*70, sy*e*70, 0]) corner(sx, sy);
  for (sx = [-1, 1], sy = [-1, 1]) color(c_roof) translate([sx*e*90, sy*e*40, e*170])
    if (hinge_on && sx == lid_sx) lid_open() roof_panel(sx, sy, holes = open_angle == 0); else roof_panel(sx, sy);
  color(c_trim) translate([0, 0, e*260]) lid_open(hinge_on ? open_angle : 0) { ridge_cap(-1); ridge_cap(1); }
  if (seam_cap) color(c_trim) for (sx = [-1, 1]) translate([sx*e*90, 0, e*220])
    lid_open(hinge_on && sx == lid_sx ? open_angle : 0) side_frame(sx) seam_cap_local(eave_of(sx));
  color(c_trim) translate([0, 0, e*300]) lid_open(hinge_on ? open_angle : 0) ridge_cap(-1, true);
  if (ridge_beam) color(c_trim) ridge_beam_world();
  if (e == 0) peek_window_world();
  if (hatch) color(c_trim) translate([0, e*100, 0]) { hatch_frame_world(); hatch_open(hatch_open_angle) hatch_flap_world(); }
  if (hinge_on) color(c_trim) for (f = [true, false]) {
    translate([0, 0, e*200]) lid_open() latch_keeper_world(f);
    translate([0, (f ? -1 : 1)*e*60, 0]) latch_hook_world(f, open_angle > 0 ? latch_open : 0);
  }
  if (hinge_on && prop) {
    pr_checks();
    color(c_trim) translate([lid_sx*e*90, e*40, e*170]) prop_socket_world(open_angle);   // with the lid's back panel
    color(c_trim) translate([lid_sx*e*60, 0, 0]) { prop_rod_world(open_angle); prop_bracket_world(); prop_clip_world(); }
  }
  if (door_tunnel) {
    color(c_trim) translate([0, -e*150, 0]) tunnel_body_world();   // green: the grey goes to the corners
    color(c_roof) translate([0, -e*150, e*120]) tunnel_roof_world();
    if (tun_windows && e == 0) color("#BFE3F0", pane_alpha) scale([entry_sx, 1, 1])
      for (w = tun_ground ? concat([for (x = tun_land_windows) [x, door_sill + tun_floor_t + 59]], tun_ramp_windows)
                          : [[-30, door_sill + tun_floor_t + 59], [70, door_sill + tun_floor_t + 59]])
        translate([w[0] - 39, tun_yo() + tun_t - 2.1, w[1] - 44]) cube([78, 2, 88]);
    if (tun_ground) {
      color(c_trim) translate([0, -e*150, -e*90]) tunnel_base_world();
      color(c_trim) translate([e*120, -e*150, 0]) tunnel_ramp_world();
      color(c_roof) translate([e*120, -e*150, e*120]) tunnel_ramp_roof_world();
    }
  } else color(c_trim) translate([0, -hy - e*150, door_z]) rotate([90, 0, 0]) door_surround(step = !landing_on);
  color(c_trim) translate([0, -idp/2 + e*80, door_z]) rotate([-90, 0, 0]) door_inner_ring();
  if (show_legs) color(c_leg) translate([0, 0, -e*80]) {
    for (sx = [-1, 1], sy = [-1, 1]) translate([sx*leg_xy[0], sy*leg_xy[1], zb - leg_h]) leg();
    translate([0, 0, zb]) rotate([180, 0, 0]) center_leg();
  }
  color(c_trim) for (s = [-1, 1]) {
    translate([0, s*key_yk, zb + e*150]) bowtie_key();
    translate([s*key_xk, 0, zb + e*150]) rotate([0, 0, 90]) bowtie_key();
  }
  if (show_cushion && e == 0) color("#B5524A") translate([0, 0, 0])
    hull() for (sx = [-1, 1], sy = [-1, 1]) translate([sx*(cushion_w/2 - 40), sy*(cushion_d/2 - 40), 0])
      scale([1, 1, cushion_h/80]) translate([0, 0, 40]) sphere(r = 40, $fn = 24);
  mount_xf() translate([0, e*120, 0]) mount_parts_local();
  if (landing_on) color(c_trim) translate([e*120, -e*120, 0]) landing_world();
}

module mount_parts_local() {
  if (mount != "none") color(c_trim) { fence_house_cleat(); fence_standoff(); }
  if (mount != "none" && show_brackets) support_brackets();
  if (mount == "fence") {
    color("#C9B79C") fence_post_cleat();
    color("#7A5C3E") translate([-45, cleat_t, -900]) cube([90, 90, 1400]);  // a fence post, for scale
  }
  if (mount == "tree") {
    color("#C9B79C") tree_plate();
    color("#6B4F35") translate([0, cleat_t + tree_back_t + 130 - 10, -900]) cylinder(r = 130, h = 1500, $fn = 64);
  }
}

module plate(i, j, label) {
  translate([i*360, -j*355, 0]) {
    color("#D9D9D9") translate([0, 0, -1.2]) cube([bed[0], bed[1], 1]);
    children();
  }
}

module layout() {
  ox = [hx + relief + 10, 10];
  plate(0, 0) color(c_wall) translate([hx + 12, hy + 12, 0]) corner_print(-1, -1);
  plate(1, 0) color(c_wall) translate([12, hy + 12, 0]) corner_print(1, -1);
  plate(2, 0) color(c_wall) translate([hx + 12, 12, 0]) corner_print(-1, 1);
  plate(3, 0) color(c_wall) translate([12, 12, 0]) corner_print(1, 1);
  plate(0, 1) color(c_roof) translate([4, 20, 0]) roof_print(-1, -1);
  plate(1, 1) color(c_roof) translate([4, 20, 0]) roof_print(1, -1);
  plate(2, 1) color(c_roof) translate([4, 20, 0]) roof_print(-1, 1);
  plate(3, 1) color(c_roof) translate([4, 20, 0]) roof_print(1, 1);
  plate(4, 0) color(c_trim) {
    translate([20, 15, 0]) ridge_print(-1);
    translate([110, 15, 0]) ridge_print(1);
    translate([210, 120, 0]) ridge_print(-1, true);
  }
  plate(4, 1) color(c_trim) {
    translate([115, 115, 0]) door_surround();
    for (i = [0:3]) translate([250 + (i % 2)*45, 245 + floor(i/2)*45, 0]) leg();
    for (i = [0:3]) translate([40 + i*58, 275, 0]) rotate([0, 0, 90]) bowtie_key();
  }
  plate(0, 2) color(c_trim) {
    translate([110, 110, 0]) door_inner_ring();
    translate([260, 70, 0]) center_leg();
    for (i = [0, 1]) translate([228 + i*36, 135 + i*55, 0]) latch_keeper_print(i == 1);
    for (i = [0, 1]) translate([228 + i*45, 270, 0]) latch_hook_print(i == 1);
  }
  plate(1, 2) color(c_trim) {
    translate([162, 50, 0]) rail_print("fence_house_cleat");
    translate([162, 150, 0]) rail_print("fence_post_cleat");
    translate([162, 220, 0]) rail_print("fence_standoff");
  }
  plate(3, 2) color(c_trim) translate([10, 10, 0]) landing_print();
  plate(2, 2) color(c_trim) translate([162, 6, 0]) rail_print("tree_plate");
}

// preview only: the front half of the house on legs with the entrance tunnel (the whole assembly with the tunnel
// is past what OpenSCAD 2021's preview can draw)
module tunnel_view() {
  for (sx = [-1, 1]) {
    color(c_wall) corner(sx, -1);
    color(c_roof) roof_panel(sx, -1);
    color(c_leg) translate([sx*leg_xy[0], -leg_xy[1], zb - leg_h]) leg();
  }
  color(c_trim) { tunnel_body_world(); if (tun_ground) { tunnel_ramp_world(); tunnel_base_world(); } }
  color(c_roof) { tunnel_roof_world(); if (tun_ground) tunnel_ramp_roof_world(); }
  if (tun_windows) color("#BFE3F0", pane_alpha) scale([entry_sx, 1, 1])
    for (w = tun_ground ? concat([for (x = tun_land_windows) [x, door_sill + tun_floor_t + 59]], tun_ramp_windows)
                        : [[-30, door_sill + tun_floor_t + 59], [70, door_sill + tun_floor_t + 59]])
      translate([w[0] - 39, tun_yo() + tun_t - 2.1, w[1] - 44]) cube([78, 2, 88]);
}

// preview only: the on-legs tunnel's parts pulled apart
module tunnel_exploded() {
  color(c_trim) { translate([0, 0, 40]) tunnel_landing_world(); translate([0, 0, -30]) tunnel_base_world(); translate([90, 0, 0]) tunnel_ramp_world(); }
  color(c_roof) { translate([0, 0, 110]) tunnel_roof_world(); translate([90, 0, 70]) tunnel_ramp_roof_world(); }
}
// preview only: its three printed parts as they lie on their plates
module tunnel_plates() {
  plate(0, 0) color(c_trim) translate([60, 70, 0]) print_part("tunnel_body");
  plate(1, 0) color(c_trim) translate([5, 80, 0]) print_part("tunnel_ramp");
  plate(2, 0) color(c_trim) { translate([60, 70, 0]) print_part("tunnel_base"); }
}
// preview only: the prop rod. Closed: the lid-side half of the house, seen from inside; open: a slice at the back
// gable, seen from the front (propped when open_angle is prop_angle, otherwise stowed)
module prop_view() intersection() { assembly(); if (open_angle > 0) translate([-600, pr_P[1] - 30, -200]) cube([1200, 600, 1200]);
                                               else pr_xf() translate([-600, -600, -200]) cube([560, 1200, 1200]); }
// preview only: where the prop rod's bracket and clip go on the lid-side wall, seen from inside the house (no lid,
// no cushion); the bracket, the clip and their bolts in orange, the rod stowed in green
module prop_fit_view() pr_xf() {
  color(c_wall) render() intersection() {
    translate([-iw/2 - 30, -idp/2 - 30, 60]) cube([120, idp + 60, 300]);
    pr_xf() union() { shell(); rafters(); wall_plates(); for (sx = [-1, 1], sy = [-1, 1]) seam_parts(sx, sy); }
  }
  pr_xf() color("#5B6F78") render() peek_window_world();
  pr_xf() color("#E0A030") { render() prop_bracket_world(); render() prop_clip_world(); render() prop_hardware_world(); }
  pr_xf() color(c_trim) render() prop_rod_world(0);
  // label points (canonical frame: lid on the left)
  gv_anchor("bracket", [pr_xf_x(-iw/2 + 10), pr_P[1], prop_pz - 25]);
  gv_anchor("clip", [pr_xf_x(-iw/2 + 8), pr_clip[0], pr_clip[1] - 4]);
  gv_anchor("front", [pr_xf_x(-iw/2), -idp/2 + 20, 250]);
  gv_anchor("back", [pr_xf_x(-iw/2), idp/2 - 20, 250]);
}
function pr_xf_x(x) = lid_sx < 0 ? x : -x;

// preview only: the propped lid with the rod's head in its socket (roof panels in white, socket and screws in orange,
// rod in green), cropped round the socket
module prop_socket_view() {
  intersection() {
    pr_xf() translate(pr_S) cube([260, 260, 260], center = true);
    union() {
      color(c_roof) render() lid_open(prop_angle) for (sy = [-1, 1]) roof_panel(lid_sx, sy, holes = true);
      color("#E0A030") { render() prop_socket_world(prop_angle); render() prop_screws_world(prop_angle); }
      color(c_trim) render() prop_rod_world(prop_angle);
    }
  }
}

// preview only: the drill guide in the door of the two front corners, seen from outside
module drill_view() {
  for (sx = [-1, 1]) color(c_wall) corner(sx, -1);
  color("#E0A030") translate([0, -hy - 6, door_z]) rotate([-90, 0, 0]) rotate([0, 0, 180]) scale([-1, 1, 1]) door_drill_jig();
}

// ---- assembly-guide pictures (preview only; tools/label_renders.py adds the labels, build.sh renders them) ----
// Every part is wrapped in render(), so OpenSCAD's preview draws it whole; the parts each picture is about are in
// c_hi, hardware the model does not otherwise draw is in c_steel.
c_hi = "#E0A030";
c_steel = "#6E767C";
// a plain bolt along +z from its head's underside at the origin: head (button, hex, countersunk or none), shank
module gv_bolt(len, d = 4, head = "hex") {
  if (head == "hex") translate([0, 0, -0.7*d]) cylinder(r = 0.9*d, h = 0.7*d, $fn = 6);
  if (head == "button") translate([0, 0, -0.55*d]) scale([1, 1, 0.55*d/(0.95*d)]) sphere(r = 0.95*d, $fn = 24);
  if (head == "csk") cylinder(d1 = 2*d, d2 = d, h = d/2, $fn = 24);
  cylinder(d = d, h = len, $fn = 16);
}
module gv_nut(d = 4, h = 3.2) cylinder(r = 0.9*d, h = h, $fn = 6);
module gv_washer(d = 4, t = 0.8) difference() { cylinder(d = 2.2*d, h = t, $fn = 24); translate([0, 0, -1]) cylinder(d = d + 0.4, h = t + 2, $fn = 16); }
module gv_acorn(d = 4) { gv_nut(d, 0.8*d); translate([0, 0, 0.8*d]) scale([1, 1, 0.8]) sphere(r = 0.8*d, $fn = 24); }

// a point the label script points a leader line at (world mm); slope_w: a point in a slope's frame (u up the
// slope from the eave, v along the ridge, w out of the roof) in world coordinates
module gv_anchor(name, p) echo(str("ANCHOR ", name, " ", p[0], " ", p[1], " ", p[2]));
function slope_w(sx, u, v, w) = let(e = eave_of(sx)) [(sx < 0 ? 1 : -1)*(-xe(e) + u*cos(pitch) - w*sin(pitch)), v, ze(e) + u*sin(pitch) + w*cos(pitch)];

// 1. the closed house on legs, for the glossary of part names
module glossary_view() {
  let(L = Lsh_e(eave_of(lid_sx)), Lf = Lsh_e(eave_of(hinge_sx))) {
    gv_anchor("lid", slope_w(lid_sx, 0.3*L, (yf + ysplit)/2 - 30, roof_t + shingle_t));
    gv_anchor("fixed", slope_w(hinge_sx, 0.5*Lf, (yf + ysplit)/2 + 20, roof_t + shingle_t));
    gv_anchor("seam_cap", slope_w(lid_sx, 0.3*L, ysplit, roof_t + seam_h + 2));
    gv_anchor("seam_end", slope_w(hinge_sx, -1, ysplit, roof_t + seam_h/2));
    gv_anchor("ridge_front", slope_w(lid_sx, L + 30, (yf + ysplit)/2, roof_t + ridge_t));
    gv_anchor("ridge_back", slope_w(lid_sx, L + 30, (ysplit + yb)/2, roof_t + ridge_t));
    gv_anchor("saddle", slope_w(lid_sx, L + 30, ysplit, roof_t + 2*ridge_t + 0.4));
    gv_anchor("knuckles", slope_w(hinge_sx, u_ax(), yf + 75, w_ax + hinge_r));
    gv_anchor("gable", [-50, -hy - relief, wall_h + 50]);
    gv_anchor("hood", [R_out*cos(140), -hy - 5 - hood_depth/2, door_z + R_out*sin(140)]);
    gv_anchor("step", [-35, -hy - sill_depth + 4, door_z - door_r - 4]);
    gv_anchor("latch", [lid_sx*latch_pivot_x, -hy - latch_plate[1], latch_pivot_z]);
  }
  for (sx = [-1, 1], sy = [-1, 1]) { color(c_wall) render() corner(sx, sy); color(c_roof) render() roof_panel(sx, sy); }
  color(c_trim) { render() ridge_cap(-1); render() ridge_cap(1); render() ridge_cap(-1, true); }
  color(c_trim) for (sx = [-1, 1]) render() side_frame(sx) seam_cap_local(eave_of(sx));
  color(c_trim) render() translate([0, -hy, door_z]) rotate([90, 0, 0]) door_surround();
  if (hinge_on) color(c_trim) for (f = [true, false]) { render() latch_keeper_world(f); render() latch_hook_world(f); }
  color(c_leg) for (sx = [-1, 1], sy = [-1, 1]) translate([sx*leg_xy[0], sy*leg_xy[1], zb - leg_h]) render() leg();
  color(c_trim) for (s = [-1, 1]) { translate([0, s*key_yk, zb]) render() bowtie_key(); translate([s*key_xk, 0, zb]) rotate([0, 0, 90]) render() bowtie_key(); }
}

// 1b. inside the house under the fixed slope's eave: the corbels its eave screws go into
module glossary_corbel() {
  xc = hx - wt - 50;
  module crop() intersection() { scale([hinge_sx, 1, 1]) translate([hx - 110, -hy - 10, 110]) cube([190, hy - 40, apex]); children(); }
  module corbels() scale([hinge_sx, 1, 1]) for (y = corbel_ys) translate([xc - 1, y - 12, wall_h - 70]) cube([hx - wt - xc + 1, 24, 200]);
  color(c_wall) render() crop() difference() { corner(hinge_sx, -1); corbels(); }
  color(c_hi) render() crop() intersection() { corner(hinge_sx, -1); corbels(); }
  color(c_roof) render() crop() roof_panel(hinge_sx, -1);
  gv_anchor("corbel", [hinge_sx*(xc + 25), corbel_ys[0], wall_h - 10]);
}

// 2. the front wall round the door, from outside: which of its holes on the door's bolt circle each entrance uses.
// gv_door_step = true: on legs (the surround with its step); false: mounted (the surround without the step, and the
// outline of the landing ledge's plate, which stands 6 mm off the wall in front of the hole 60 degrees down on its
// side). Both use the same six holes since 2026-12-12, and both tunnels the four at +/-40 degrees.
gv_door_step = true;
module door_bolts_view() {
  rb = door_r + 14;
  surround = door_ring_bolts();
  tunnel = [for (b = tun_bolts) atan2(b[1] - door_z, b[0])];
  function on(a, list) = len([for (b = list) if (abs(((a - b) % 360 + 540) % 360 - 180) < 0.5) 1]) > 0;
  module at(a) translate([rb*cos(a), -hy - relief, door_z + rb*sin(a)]) rotate([90, 0, 0]) children();
  color(c_wall) render() intersection() {
    union() for (sx = [-1, 1]) corner(sx, -1);
    translate([-R_out - 60, -hy - 20, door_z - R_out - 45]) cube([2*R_out + 120, 30, 2*R_out + 75]);
  }
  // the surround's outline
  color(c_trim) translate([0, -hy - relief - 0.5, door_z]) rotate([90, 0, 0]) difference() {
    cylinder(r = R_out, h = 1, $fn = 120); translate([0, 0, -1]) cylinder(r = R_out - 2.5, h = 3, $fn = 120); }
  for (a = concat([for (a = [0 : 60 : 300]) a], tunnel)) at(a) difference() {
    union() {
      if (on(a, surround)) color(c_hi) cylinder(d = 13, h = 1.5, $fn = 32);
      else if (sin(a) < 0) color("#C8402F") cylinder(d = 13, h = 1.5, $fn = 32);   // below the sealed top half: fill
      if (on(a, tunnel)) color("#2F6FC8") difference() { cylinder(d = 21, h = 1.2, $fn = 40); translate([0, 0, -1]) cylinder(d = 15, h = 4, $fn = 40); }
    }
    translate([0, 0, -1]) cylinder(d = m4, h = 5, $fn = 16);
  }
  // the landing ledge's walking plate, as an outline (it stands 6 mm off the wall, so the holes show through)
  if (!gv_door_step) let(x0 = landing_x0, x1 = R_out + 60, z0 = door_sill - landing_t, z1 = door_sill, w = 2)
    color("#7A3FA0") translate([0, -hy - relief - 2, 0]) rotate([90, 0, 0]) linear_extrude(1) difference() {
      translate([x0, z0]) square([x1 - x0, z1 - z0]);
      translate([x0 + w, z0 + w]) square([x1 - x0, z1 - z0 - 2*w]);
    }
  if (!gv_door_step) gv_anchor("ledge", [R_out + 30, -hy - relief, door_sill]);
  gv_anchor("centre", [0, -hy - relief, door_z]);
  for (a = concat([for (a = [0 : 60 : 300]) a], tunnel)) gv_anchor(str("h", round((a + 360) % 360)), [rb*cos(a), -hy - relief, door_z + rb*sin(a)]);
  gv_anchor("outline", [R_out*cos(110), -hy - relief, door_z + R_out*sin(110)]);
  if (hinge_on) gv_anchor("latch_hole", [lid_sx*latch_pivot_x, -hy - relief, latch_pivot_z]);
}

// 3. a section across a standing seam at its middle bolt, in the roof's own frame (x up the slope, y along the
// ridge, z out of the roof): the two panels' upstands, the silicone bead, the seam cap and its bolt. gv_explode = 1
// pulls them apart, 0 shows them assembled.
gv_explode = 1;
module seam_section_view() {
  e = eave_of(hinge_sx); Lsh = Lsh_e(e); u = Lsh/2; k = gv_explode;
  module cut() intersection() { translate([u - 45, ysplit - 42, -5]) cube([45, 84, 60]); children(); }
  color(c_roof) {
    translate([0, -8*k, 0]) render() cut() panel_local(yf, ysplit - gap, true, e);
    translate([0, 8*k, 0]) render() cut() panel_local(ysplit + gap, yb, false, e);
  }
  color(c_trim) translate([0, 0, 22*k]) render() cut() seam_cap_local(e);
  // the bead down one face of the upstand (squeezed to a film once the panels are pushed together)
  if (k > 0) color(c_hi) translate([u - 45, ysplit + gap + 8*k - 1.4, roof_t + seam_h/2]) rotate([0, 90, 0]) cylinder(d = 3, h = 45, $fn = 24);
  else color(c_hi) translate([u - 45, ysplit - gap, roof_t + 2]) cube([45, 2*gap, seam_h - 2]);
  hw = seam_t + gap + seam_cap_cl + seam_cap_wall;   // the cap's outer half-width
  color(c_steel) translate([u, ysplit, roof_t + 10 + 22*k]) {
    translate([0, -hw - 0.8 - 30*k, 0]) rotate([-90, 0, 0]) gv_bolt(20, 4, "button");
    translate([0, -hw - 0.8 - 16*k, 0]) rotate([-90, 0, 0]) gv_washer(4);
    translate([0, hw + 16*k, 0]) rotate([-90, 0, 0]) gv_washer(4);
    translate([0, hw + 0.8 + 26*k, 0]) rotate([-90, 0, 0]) gv_nut(4);
  }
  gv_anchor("front_up", [u - 20, ysplit - gap - seam_t/2 - 8*k, roof_t + seam_h - 4]);
  gv_anchor("back_up", [u - 20, ysplit + gap + seam_t/2 + 8*k, roof_t + seam_h - 4]);
  gv_anchor("bead", [u - 15, ysplit + gap + 8*k - 1.4, roof_t + seam_h/2]);
  gv_anchor("cap", [u - 10, ysplit, roof_t + seam_h + seam_cap_cl + seam_cap_wall + 22*k]);
  gv_anchor("bolt", [u, ysplit - hw - 30*k + 6, roof_t + 10 + 22*k]);
  gv_anchor("nut", [u, ysplit + hw + 28*k, roof_t + 10 + 22*k]);
  gv_anchor("washer_head", [u, ysplit - hw - 0.4 - 16*k, roof_t + 10 + 22*k + 3]);
  gv_anchor("front_panel", [u - 10, ysplit - 32 - 8*k, roof_t + shingle_t]);
  gv_anchor("back_panel", [u - 10, ysplit + 32 + 8*k, roof_t + shingle_t]);
}

// 4. the house seen square to the fixed slope, with its ten roofing screws: three into each gable top, two into the
// eave corbels under each panel (the hinge-side screw nearest the ridge is left out: it would sit under the knuckles)
module fixed_slope_view() {
  glossary_view();
  scr = [for (p = roof_screws_left) if (!(hinge_on && abs(p[0]) < 50)) p];
  for (i = [0 : len(scr) - 1]) let(p = scr[i]) scale([-hinge_sx, 1, 1]) screw_xf(p) translate([0, 0, roof_t + shingle_t + 0.6]) {
    color(c_hi) cylinder(d = 14, h = 2.5, $fn = 32);
    color(c_steel) translate([0, 0, 2.5]) cylinder(d = 9, h = 3, $fn = 6);
  }
  // anchors: g<front|back><n> along the gable tops (n from the eave), e<front|back><n> into the corbels
  for (i = [0 : len(scr) - 1]) let(p = scr[i], g = abs(abs(p[1]) - (idp/2 + 1.5)) < 0.1,
      n = g ? len([for (q = scr) if (q[1] == p[1] && abs(q[0]) > abs(p[0])) 1]) : len([for (q = scr) if (abs(abs(q[1]) - (idp/2 + 1.5)) > 0.1 && q[1] < p[1]) 1]))
    gv_anchor(str(g ? "g" : "e", p[1] < 0 ? "front" : "back", g ? n : (p[1] < 0 ? n : n - 2)),
              [-hinge_sx*(p[0] - (roof_t + shingle_t + 6)*sin(pitch)), p[1], roof_z(p[0]) + (roof_t + shingle_t + 6)*cos(pitch)]);
  // the foam tape's line along each gable top, under the slope
  for (sy = [-1, 1]) for (t = [0, 1, 2]) let(x = [hx - 5, 22, (hx + 17)/2][t])
    gv_anchor(str("tape", sy < 0 ? "front" : "back", t), [hinge_sx*x, sy*(idp/2 + 1.5), roof_z(x) + roof_t + shingle_t + 0.5]);
}

// 5. the ridge, pulled apart along the hinge line: the rod out of the knuckles, a washer and an acorn nut at each end,
// the saddle lifted, the caps' and saddle's bolts above their holes (roof panels cut back to the ridge)
module hinge_view() {
  e = eave_of(lid_sx); ue = u_ridge_e(e); k = gv_explode;
  rod = [yf - 7.5, yb + 7.5]; dr = -110*k;   // the rod's ends as fitted, and how far it is drawn out to the front
  color(c_roof) for (sx = [-1, 1], sy = [-1, 1]) render() intersection() {
    roof_panel(sx, sy); translate([-110, -400, 0]) cube([220, 800, 500]); }
  color(c_trim) { render() ridge_cap(-1); render() ridge_cap(1); }
  color(c_trim) for (sx = [-1, 1]) render() intersection() {
    side_frame(sx) seam_cap_local(eave_of(sx)); translate([-110, -400, 0]) cube([220, 800, 500]); }
  color(c_hi) translate([0, 0, 70*k]) render() ridge_cap(-1, true);
  color(c_hi) translate([ax_x(), 0, ax_z()]) rotate([-90, 0, 0]) {
    translate([0, 0, rod[0] + dr]) cylinder(d = 4, h = rod[1] - rod[0], $fn = 16);
    translate([0, 0, yf - 0.8 + dr - 30*k]) { gv_washer(4); translate([0, 0, -30*k]) rotate([180, 0, 0]) gv_acorn(4); }
    translate([0, 0, yb + 30*k]) { gv_washer(4); translate([0, 0, 0.8 + 30*k]) gv_acorn(4); }
  }
  // bolts: 4 x M4 x 16 through the caps into the lid, 2 x M4 x 20 through the saddle
  for (v = concat(ridge_hole_vs(true), ridge_hole_vs(false))) let(sad = abs(v - ysplit) < 20)
    color(sad ? c_hi : c_steel) side_frame(lid_sx) translate([ue, v, roof_t + 0.2 + ridge_t + (sad ? ridge_t + 0.2 : 0) + (sad ? 130 : 45)*k])
      rotate([180, 0, 0]) gv_bolt(sad ? 20 : 16, 4, "button");
  gv_anchor("rod", [ax_x(), rod[0] + dr + 60, ax_z()]);
  gv_anchor("rod_in", [ax_x(), yb - 40, ax_z()]);
  gv_anchor("nut_front", [ax_x(), yf - 0.8 + dr - 60*k - 4, ax_z()]);
  gv_anchor("washer_front", [ax_x(), yf - 0.4 + dr - 30*k, ax_z() + 6]);
  gv_anchor("nut_back", [ax_x(), yb + 0.8 + 60*k + 4, ax_z()]);
  gv_anchor("washer_back", [ax_x(), yb + 0.4 + 30*k, ax_z() + 6]);
  gv_anchor("saddle", slope_w(lid_sx, ue + 15, ysplit + 10, roof_t + 2*ridge_t) + [0, 0, 70*k]);
  let(segs = hinge_segs(yf, ysplit - gap), n = floor(len(segs)/2), a = segs[n][2] == 0 ? segs[n] : segs[n + 1], b = segs[n][2] == 1 ? segs[n] : segs[n + 1]) {
    gv_anchor("knuckle_fixed", slope_w(hinge_sx, u_ax(), (a[0] + a[1])/2, w_ax + hinge_r));
    gv_anchor("knuckle_cap", slope_w(hinge_sx, u_ax(), (b[0] + b[1])/2, w_ax + hinge_r));
  }
  gv_anchor("cap_front", slope_w(lid_sx, ue - 10, (yf + ysplit)/2 - 40, roof_t + ridge_t + 0.2));
  gv_anchor("cap_back", slope_w(lid_sx, ue - 10, (ysplit + yb)/2 + 40, roof_t + ridge_t + 0.2));
  for (i = [0 : 2]) gv_anchor(str("bolt_front", i), slope_w(lid_sx, ue, ridge_hole_vs(true)[i], roof_t + 0.2 + ridge_t + (i == 2 ? 130 + 2*ridge_t : 45)*k + 4));
  for (i = [0 : 2]) gv_anchor(str("bolt_back", i), slope_w(lid_sx, ue, ridge_hole_vs(false)[i], roof_t + 0.2 + ridge_t + (i == 0 ? 130 + 2*ridge_t : 45)*k + 4));
  gv_anchor("lid", slope_w(lid_sx, Lsh_e(e) - 60, (yf + ysplit)/2, roof_t + shingle_t));
  gv_anchor("fixed", slope_w(hinge_sx, Lsh_e(eave_of(hinge_sx)) - 60, (ysplit + yb)/2, roof_t + shingle_t));
}

// 6. a roof latch on the front gable, from outside: the keeper under the lid's overhang, the hook on its bolt.
// gv_latch_open turns the hook open (up towards the ridge) as it is to lift the lid
gv_latch_open = false;
module latch_view() {
  rot = gv_latch_open ? latch_open : 0; c = latch_chan;
  module crop(y0 = -hy - 90) intersection() { latch_frame(true) translate([-215, y0, 140]) cube([170, 160, 170]); children(); }
  color(c_wall) render() crop() corner(lid_sx, -1);
  color(c_roof) render() crop() roof_panel(lid_sx, -1);
  color(c_trim) render() crop() ridge_cap(-1);
  color(c_hi) render() latch_keeper_world(true);
  color("#3C8DC8") render() latch_hook_world(true, rot);
  // the bolt: head and washer in the hook's cup; behind the hook a washer, a nyloc and the EPDM sealing washer
  latch_frame(true) translate([lp[0], -hy - latch_plate[0], lp[1]]) rotate([90, 0, 0]) {
    color(c_steel) { translate([0, 0, c + 0.8]) rotate([180, 0, 0]) gv_bolt(25, 4, "button"); translate([0, 0, c]) gv_washer(4);
                     translate([0, 0, -0.8]) gv_washer(4); translate([0, 0, -0.8 - 4]) gv_nut(4, 4); }
    color("#2A2A2A") translate([0, 0, -latch_plate[0]]) cylinder(d = 9, h = latch_plate[0] - 4.8, $fn = 24);
  }
  latch_frame(true) {
    gv_anchor("hook", [lp[0] + lpol(19, 12 - rot)[0], -hy - latch_plate[1], lp[1] + lpol(19, 12 - rot)[1]]);
    gv_anchor("bolt", [lp[0], -hy - latch_plate[0] - c - 3, lp[1]]);
    gv_anchor("pin", [lp[0] + lpol(latch_pin[0], latch_pin[1])[0], -hy - latch_pin_top, lp[1] + lpol(latch_pin[0], latch_pin[1])[1]]);
    gv_anchor("keeper", [-latch_x + 22, -hy - latch_web[1], 222]);
    gv_anchor("lid", [-70, yf, roof_z(70) + roof_t/2 + 4]);
    gv_anchor("wall", [-80, -hy - relief, 170]);
  }
}

// 7. a corner leg cut through its bolt: the M6 x 70 countersunk down through the floor, its nyloc in the foot's hex
// pocket (front left leg, cut square to the front wall and seen from the front)
module leg_section_view() {
  p = [-leg_xy[0], -leg_xy[1]];
  module cut() intersection() { translate([p[0] - 70, p[1], zb - leg_h - 5]) cube([150, 120, leg_h - zb + 25]); children(); }
  color(c_wall) render() cut() corner(-1, -1);
  color(c_leg) render() cut() translate([p[0], p[1], zb - leg_h]) leg();
  color(c_hi) render() cut() translate([p[0], p[1], 0]) {
    rotate([180, 0, 0]) gv_bolt(70, 6, "csk");
    translate([0, 0, zb - leg_h + leg_nut_h - 8]) difference() { cylinder(r = 10/sqrt(3), h = 8, $fn = 6); translate([0, 0, -1]) cylinder(d = 6, h = 10, $fn = 16); }
  }
  gv_anchor("head", [p[0] + 4, p[1], -1.5]);
  gv_anchor("shank", [p[0], p[1], zb - 25]);
  gv_anchor("nut", [p[0] + 4, p[1], zb - leg_h + leg_nut_h - 4]);
  gv_anchor("floor", [p[0] + 50, p[1], zb + slab_t/2]);
  gv_anchor("leg", [p[0] - 15, p[1], zb - 22]);
  gv_anchor("foot", [p[0] + 30, p[1], zb - leg_h + 6]);
  gv_anchor("ground", [p[0] + 45, p[1], zb - leg_h]);
}

// 8. a glazed window from inside, pulled apart along its four M3 bolts: the pane (with its four notches) into the
// pocket, the retainer over it, a nut in each of the retainer's pockets (front window on the left wall)
module window_view() {
  ac = peek_ac(-1, -1); k = gv_explode;
  bolts = [for (dx = [-1, 1], dz = [-1, 1]) [ac + dx*(win_w/2 + 3), win_zc + dz*(win_h/2 - 10)]];
  face_xf(3) {
    color(c_wall) render() intersection() { translate([ac - 95, -wt - 2, win_zc - 82]) cube([190, wt + relief + 6, 164]);
                                             rotate([0, 0, -90]) translate([hx, 0, 0]) corner(-1, -1); }
    color("#9CCDE3", 0.75) translate([0, -40*k, 0]) render() difference() {
      translate([ac - win_w/2 - 3.5, -wt + 0.01, win_zc - win_h/2 - 3.5]) cube([win_w + 7, pane_t - 0.02, win_h + 7]);
      for (b = bolts) translate([b[0], -wt - 1, b[1]]) rotate([-90, 0, 0]) cylinder(d = 4, h = pane_t + 2, $fn = 16);
    }
    color(c_hi) translate([0, -80*k, 0]) render() translate([ac, -wt, win_zc]) rotate([90, 0, 0]) window_retainer();
    color(c_steel) for (b = bolts) translate([b[0], 0, b[1]]) {
      translate([0, relief, 0]) rotate([90, 0, 0]) gv_bolt(12, 3, "button");
      translate([0, -wt - 3 - 110*k, 0]) rotate([90, 0, 0]) rotate([0, 0, 30]) gv_nut(3, 2.4);
      if (k > 0) translate([0, -wt - 3, 0]) rotate([90, 0, 0]) cylinder(d = 0.7, h = 110*k, $fn = 8);   // where it goes
    }
  }
  function w(p) = [-hx - p[1], p[0], p[2]];   // face 3's frame to world
  gv_anchor("pane", w([ac + 31, -wt - 40*k + 1, win_zc]));
  gv_anchor("notch", w([bolts[3][0] - 1, -wt - 40*k + 1, bolts[3][1] + 2]));
  gv_anchor("retainer", w([ac, -wt - 3 - 80*k, win_zc + win_h/2 + 5]));
  gv_anchor("nut", w([bolts[1][0], -wt - 5.4 - 110*k, bolts[1][1]]));
  for (i = [2, 3]) gv_anchor(str("bolt", i), w([bolts[i][0], -wt - 3, bolts[i][1]]));
  gv_anchor("pocket", w([ac - win_w/2 - 2, -wt, win_zc]));
  gv_anchor("wall", w([ac + 70, -wt, win_zc - 60]));
}

// 9. the optional ridge beam at the back gable, seen from the front, cut across the ridge in two steps: near the
// ridge through the beam's lap bolt (seam flanges, end plate, beam, and the plate's bolts behind), further out
// through a tab bolt (the bolt down through the fixed slope). The fixed slope is drawn on its foam (rb_foam above
// the model's seat), as the beam is.
module ridge_beam_view() {
  yc = rb_scr_ys[3]; ys = rb_lap[0][0]; xs = 25;
  nrm = [hinge_sx*sin(pitch), 0, cos(pitch)];
  module crop() intersection() {
    scale([hinge_sx, 1, 1]) union() { translate([-70, ys, 215]) cube([70 + xs, idp/2 - ys, apex]);
                                       translate([xs, yc, 215]) cube([110, idp/2 - yc, apex]); }
    children(); }
  color(c_wall) for (sx = [-1, 1]) render() crop() corner(sx, 1);
  color(c_roof) render() crop() roof_panel(lid_sx, 1);
  color(c_roof) translate(rb_foam*nrm) render() crop() roof_panel(hinge_sx, 1);
  color(c_trim) render() crop() ridge_cap(1);
  color(c_hi) render() crop() scale([hinge_sx, 1, 1]) ridge_beam_local();
  color("#3C8DC8") render() crop() scale([hinge_sx, 1, 1]) for (sy = [-1, 1]) scale([1, sy, 1]) ridge_beam_end_local();
  color(c_steel) render() crop() {
    // plate to seam flanges (heads on the far flange's face), beam to plate, tab bolts down through the roof
    for (b = [[rb_bolt, 25], [rb_bolt2, 20]]) translate([-hinge_sx*(gap + flange_t + 0.8), b[0][0], b[0][1]]) rotate([0, hinge_sx*90, 0]) { gv_bolt(b[1], 4); translate([0, 0, -0.8]) gv_washer(4); translate([0, 0, 2*(gap + flange_t) + rb_end_t + 0.8]) gv_nut(4); }
    for (p = rb_lap) translate([hinge_sx*(rb_x0 - 0.8), p[0], p[1]]) rotate([0, hinge_sx*90, 0]) { gv_bolt(20, 4); translate([0, 0, rb_end_t + rb_t + 0.8]) gv_nut(4); }
    for (y = rb_scr_ys) if (y > yc - 15) translate(rb_foam*nrm) scale([-hinge_sx, 1, 1]) screw_xf([-rb_scr_x, y]) translate([0, 0, roof_t + shingle_t + 0.6 + 1.5]) rotate([180, 0, 0]) {
      gv_bolt(25, 4, "button"); translate([0, 0, -1.5]) cylinder(d = 12, h = 1.5, $fn = 24);
      let(t = roof_t + shingle_t + 0.6 + 1.5 - (rb_foam - rb_clear - rb_tab[2])) translate([0, 0, t]) { gv_washer(4); translate([0, 0, 0.8]) gv_nut(4); } }
  }
  gv_anchor("flange", [-hinge_sx*(gap + flange_t/2), idp/2 - 2, 228]);
  gv_anchor("plate", [hinge_sx*(rb_x0 + rb_end_t/2), ys, 250]);
  gv_anchor("beam", [hinge_sx*(rb_x1 + rb_t/2), ys, 270]);
  gv_anchor("bolt245", [-hinge_sx*(gap + flange_t + 4), rb_bolt[0], rb_bolt[1]]);
  gv_anchor("bolt255", [-hinge_sx*(gap + flange_t + 4), rb_bolt2[0], rb_bolt2[1]]);
  gv_anchor("lap", [hinge_sx*(rb_x1 + rb_t + 2), ys, rb_lap[0][1]]);
  gv_anchor("step", [hinge_sx*xs, ys, 225]);
  gv_anchor("step_top", [hinge_sx*xs, ys, roof_z(xs) + roof_t + shingle_t + 12]);
  gv_anchor("tabbolt", [hinge_sx*rb_scr_x, yc, roof_z(rb_scr_x) - 14]);
  gv_anchor("tab", [hinge_sx*(rb_scr_x - 22), yc, roof_z(rb_scr_x - 22) - 1]);
  gv_anchor("washer", [hinge_sx*(rb_scr_x - 6), yc, roof_z(rb_scr_x - 6) + roof_t + shingle_t + 4]);
  gv_anchor("fixed", [hinge_sx*100, yc + 20, roof_z(100) + roof_t + shingle_t + rb_foam]);
  gv_anchor("lid", [-hinge_sx*45, yc + 20, roof_z(45) + roof_t + shingle_t]);
}

if (part == "assembly") assembly();
else if (part == "ridge_beam_view") ridge_beam_view();
else if (part == "window_view") window_view();
else if (part == "leg_section_view") leg_section_view();
else if (part == "latch_view") latch_view();
else if (part == "hinge_view") hinge_view();
else if (part == "fixed_slope_view") fixed_slope_view();
else if (part == "seam_section_view") seam_section_view();
else if (part == "door_bolts_view") door_bolts_view();
else if (part == "glossary_view") glossary_view();
else if (part == "glossary_corbel") glossary_corbel();
else if (part == "tunnel_view") tunnel_view();
else if (part == "tunnel_exploded") tunnel_exploded();
else if (part == "tunnel_plates") tunnel_plates();
else if (part == "drill_view") drill_view();
else if (part == "prop_view") prop_view();
else if (part == "prop_fit_view") prop_fit_view();
else if (part == "prop_socket_view") prop_socket_view();
else if (part == "exploded") assembly(1);
else if (part == "layout") layout();
else if (part == "none") { }   // for files that include this one and draw something of their own
else print_part(part);
