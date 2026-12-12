# Cat Cottage: a 3D-printable outdoor cat house

A parametric outdoor cat house in plain OpenSCAD, sized for a cat of about 5 kg. It looks like a small
cottage, with lap siding, board-and-batten gables, shuttered windows, a fish-scale shingle roof, and a
round entrance with a hood and step. It is built for Florida weather: UV, heat, humidity and
hurricane-season rain. Every part fits a **Bambu Lab H2D** on a single nozzle (325 × 320 × 325 mm). Most
supports are built into the parts as breakaway combs. Bambu's tree supports, already set in the project files,
are used on only two house parts, the ridge caps and the on-legs tunnel's landing box, and on the old hinge test
coupon.

![Front](renders/assembly_front.png)

| Gable end | Exploded |
|---|---|
| ![Gable](renders/assembly_front_gable.png) | ![Exploded](renders/exploded.png) |

| Fence mount | Tree mount |
|---|---|
| ![Fence](renders/assembly_fence_mount.png) | ![Tree](renders/assembly_tree_mount.png) |

![Landing ledge](renders/landing.png)

## The cushion it is sized for

The defaults assume a **40 × 40 cm (16 in) square cushion or a 40 cm round pet bed**, up to about 10 cm
thick. The interior is 43 × 43 cm at the floor. That leaves 41 cm between the seam flanges, so a 40 cm bed
drops in with a little room. Inside height is 18 cm at the side walls and 30 cm under the ridge.

The cushion cannot pass through the 16 cm door. Instead, the left roof slope opens like a lid (see
[Opening the roof](#opening-the-roof)).

For a different cushion, change `cushion_w`, `cushion_d` and `wall_h` in the **Cushion and interior**
group. The file stops with an error if a part would no longer fit the bed. Up to about 41 cm still fits;
for a 45 cm bed, set `pitch = 25` and `eave_ov = 35` so the corner modules and roof panels still fit.

## How it is built

- **Four corner modules.** Each prints upright and carries a quarter of the floor, half a front or back
  wall with half its gable, and half a side wall. They are up to 239 × 236 × 320 mm. At each seam, inner flanges
  bolt together. A printed batten covers the outside joint so rain can't run into it, and two bowtie
  (dovetail) keys lock the floor across each seam.
- **Four roof panels.** Each prints flat, with the shingles on top. The front and back panels on each
  slope bolt together along a standing seam, under a printed seam cap. The fixed slope screws down into the
  gable walls and into corbels under the eaves. The other slope is a hinged lid held shut by two
  hook latches.
- **Ridge cap (two pieces) and a saddle** over the joint between them.
- **Door surround** (hood, step and keystone) and an **inner ring**, which clamp the wall between them.
- **Four legs and a centre leg**, with wide 84 mm feet for sand or soil. They hold the floor 60 mm off the
  ground.
- **Optional entrance tunnel** with a corner, which keeps wind-driven rain off the cushion (see
  [Entrance tunnel](#entrance-tunnel-optional)).
- **Optional mount**, chosen with `mount = "none" | "tree" | "fence"`. It goes on a long (eave) wall,
  the right one by default (`mount_side = "right" | "left"`). That leaves the door in the front gable, on
  the side next to the post or trunk, so a cat coming along the fence or down the tree can reach it.
  - The house carries a **house cleat** (top) and a **standoff** (bottom). It hangs on a 45° French cleat,
    then 4 lock screws, driven from inside, fix it to the mounting surface.
  - *fence*: the **mount cleat** screws to a fence post, rail or wall.
  - *tree*: the **tree plate** (the mount cleat on a tall backing board) straps to the trunk with 3 ratchet
    straps or hose clamps. A V-groove on its back centres it on the trunk.
  - **Two shelf brackets under the floor are required when mounted.** Without them the floor centre
    is overstressed (see [STRUCTURAL.md](STRUCTURAL.md)). The brackets bolt through the centre-leg holes.
    Use bought steel brackets, or print the optional `support_bracket` (2 needed; see
    [Printed support brackets](#printed-support-brackets-optional)).
  - A mounted house uses the `_mount` versions of the two right-hand corner modules and the two right-hand
    roof panels. Those corners have flat pads and bolt holes for the cleat and standoff, and no windows.
    Those roof panels have a 15 mm eave instead of 50 mm, so the roof clears the post or trunk.
  - **Landing ledge** (`landing = true`, on by default with a mount): a 95 mm wide shelf along the front
    wall at door-sill height. It runs from the mounting surface to the middle of the doorway, so the cat
    walks straight in. It never sticks out past the mounting surface, so the house still sits flat against
    a wall or fence board. Slots drain it and give paws some grip, and gussets underneath carry a landing
    cat. It bolts through the front wall with 3 × M5. With the ledge fitted, print `door_surround_mount`,
    which has no separate step.
  - **Mount on the left wall** (`mount_side = "left"`): the lid is then the right slope, and everything is
    mirrored. Export the house parts with `-D 'mount="fence"' -D 'mount_side="left"'` (either mount type
    gives the same house parts), including the roof panels, ridge caps and latch parts.

### Weather details

- **Rain.** The roof overhangs 70 mm at the front, 35 mm at the back and 50 mm at the sides. Shingles
  shed water downslope. Each standing seam is sealed with silicone between its two upstands and covered by a
  printed seam cap, so rain can't reach the joint from above. The ridge cap covers the ridge, and battens cover the wall
  seams. The entrance is shielded by the roof overhang, a 45 mm hood and a 40 mm sill, and its step slopes
  outward.
- **No water traps.** Every horizontal ledge (trim, window sills, drip caps, belt course) has a sloped top.
  The floor ribs keep the cushion off the floor, and 124 drain holes empty the channels between them.
  The floor sits 60 mm off the ground.
- **Heat.** Air comes in through the door and the floor holes and leaves high up: slanted louvres in the
  back gable, plus louvres under the side eaves where the overhang keeps rain out. Print the roof in a
  light colour.

## Files

| Path | What it is |
|---|---|
| `cat_house.scad` | The model. Its parameters are grouped and show in OpenSCAD's Customizer. |
| `build.sh` | Exports the parts of `cat_house.scad` to `stl/` and renders the previews in `renders/`. Run `./build.sh` (about 2 minutes). It doesn't build `stl/test/`, `stl/jig/` the cushion mat tiles (`stl/cushion_mat_tile.stl` and `stl/cushion_mat_tile_mirrored.stl`) or the screw caps (`stl/screw_cap_*.stl`): those come from `tools/test_coupons.scad`, `tools/breakaway_test.scad`, `tools/pane_jig.scad`, `tools/cushion_mat.scad` and `tools/screw_caps.scad`. |
| `stl/` | One STL per part with the default settings, already in print orientation. |
| `renders/` | The preview images, including `plate_layout.png`, which shows how the parts fit on the build plates. |
| `release/` | Ready-made Bambu Studio project files: per colour for the on-legs build with the tunnel, generic ones per build, and the test prints. All are set up for the 0.6 mm nozzle. |
| `STRUCTURAL.md`, `RAIN.md` | Strength checks for a 20 kg load and for wind, and the driven-rain check. |
| `tools/` | The rain test, the test-print coupons, the pane-cutting guides (`pane_jig.scad`, STLs in `stl/jig/`), the cushion mat (`cushion_mat.scad`), the TPU screw caps (`screw_caps.scad`), the plate names for the project files (`name_plates.py`), and the scripts that build the slicer profiles and fix the project files. |

To export one part from the command line:

```bash
openscad -o stl/corner_fl.stl -D 'part="corner_fl"' cat_house.scad
```

If `openscad` isn't on your PATH, use its full path instead (on macOS,
`/Applications/OpenSCAD-2021.01.app/Contents/MacOS/OpenSCAD`; with the Linux flatpak,
`flatpak run org.openscad.OpenSCAD`). `build.sh` finds it by itself (`tools/find_tools.py`): `$OPENSCAD` if it
is set, otherwise the macOS app, `openscad` on the PATH or the Linux flatpak.

## Parts list

Sizes are as printed (mm), from the exported STLs. Print each part as exported unless the table says
otherwise. The `stl/` folder holds every variant; pick the tables that match your build.

### Every build

| STL | Qty | Size | Orientation and notes |
|---|---|---|---|
| `corner_fl` | 1 | 239 × 236 × 320 | floor down (with the tunnel on a wall: `corner_fl_away`, see below) |
| `corner_bl` | 1 | 239 × 225 × 320 | floor down; carries the escape-hatch opening |
| `roof_fl`, `roof_bl` | 1 each | 311 × 272 × 26 | shingles up; the lid slope (no screw pads) |
| `ridge_front`, `ridge_back` | 1 each | 72 × 57 × 272 | **standing on end**, built-in lattices under the knuckles, painted tree supports, 30 mm brim; or both as one object, `ridge_pair` (72 × 157 × 272) |
| `ridge_saddle` | 1 | 55 × 50 × 25 | as exported |
| `door_inner_ring` | 1 | Ø208 × 4 | flat |
| `bowtie_key` | 4 | 54 × 35 × 13 | flat, upside down (the wide stopper on the bed) |
| `latch_keeper`, `latch_keeper_mirrored` | 1 each | 55 × 45 × 14 | wall side down, pin up. The plain one goes on the gable where the lid is on your left as you face it from outside (the front, unless the lid is on the right); the mirrored one on the other gable |
| `latch_hook`, `latch_hook_mirrored` | 1 each | 32 × 31 × 10.5 | back down (the track in its back is bridged, 12 mm at most); with the keeper of the same name |
| `prop_rod` | 1 | 338 × 14 × 14 | the lid's prop rod (see [Opening the roof](#opening-the-roof)): lying flat on the bed's diagonal, the notch near its head facing down (the neck bridges it, about 6 mm); solid (100 % infill) in the release file, or at least 4 walls. Print it first (see [Prop rod on a built house](#prop-rod-on-a-built-house)) |
| `prop_socket` | (1) | 77 × 48 × 30 | optional: without it the rod's head simply rests against the lid's underside, which holds well enough in use (2026-12-12); the socket also stops the head sliding off. Lid face down, with its two screw ears on the bed; no supports: the lip that catches the rod's head grows up out of the socket's wall at 47° (sliced in Bambu Studio with supports on: none generated). Until 2026-12-11 the lip hung down from its root, its lowest edge in mid-air, and needed support; the rod's neck moved to its other face to fix it, so print a new rod with a new socket. **Sockets exported before 2026-12-12 are the mirror image** of the right one (their slot opens towards the back gable, away from where the rod swings in): print a new one |
| `prop_bracket` | 1 | 35 × 26 × 71 | as exported: it stands tilted about 19° on a bevelled foot, so nothing overhangs; no supports |
| `prop_clip` | 1 | 32 × 62 × 14 | standing on one end, as exported. Its snap mouth is 13.2 mm for the 14 mm rod since 2026-12-12 (it was 12, too stiff to push in and pull out): an older clip can be eased by filing each lip down about 0.5 mm |
| `hatch_frame` | 1 | 170 × 174 × 43 | wall side down, hood and cheeks up |
| `hatch_flap` | 1 | 157 × 164 × 11.5 | inside face down |
| `ridge_beam` | (1) | 304 × 304 × 62 | optional ridge beam under the fixed slope (see [Strength](#strength)): flat, on the bed's diagonal, no supports |
| `ridge_beam_end` | (2) | 51 × 63 × 5 | with `ridge_beam`: flat; front and back are the same part turned over |
| `ridge_beam_spacer` | (1) | 76 × 16 × 7.8 | only if the fixed slope sits above the beam's tabs: four spacers, flat, set `rb_spacer` to the gap you measure less 0.2 mm |
| `roof_drill_jig` | (1) | 170 × 66 × 16 | flat top down, pegs up; two jigs, one per fixed panel. Only to drill the third gable screw in on-legs fixed panels printed before 2026-12-07 (for a mounted build, export it with `mount="fence"`) |
| `screw_cap_roofing_base`, `_cap` | (10 each) | base 15.9 × 3.6, cap 18.3 × 7.7 | optional, TPU: a cap over each roofing screw on the fixed slope (and the 4 keeper and 8 tunnel-roof screws if you like). The base, stiff TPU (64D–68D), goes under the screw head on top of the bonded washer; the cap, 95A, snaps onto it, top down; its short skirt shades the washer and stops 1 mm above the seat so water drains out. From `tools/screw_caps.scad`: measure your screws first (see the file) |
| `screw_cap_m4_base`, `_cap` | (4 each) | base 15.5 × 3.6, cap 17.9 × 6.4 | the same, for the ridge beam's 4 bolts |

### On legs

| STL | Qty | Size | Orientation and notes |
|---|---|---|---|
| `corner_fr`, `corner_br` | 1 each | 227 × 236 × 320, 227 × 225 × 320 | floor down; windows on both sides |
| `roof_fr`, `roof_br` | 1 each | 315 × 272 × 26 | shingles up; the fixed slope, with the hinge knuckles |
| `seam_cap` | 2 | 260 × 13 × 19 | top down, open side up |
| `leg` | 4 | Ø84 × 60 | wide foot down (`leg_foot_d = 0` for the original narrow foot), 6 mm brim |
| `center_leg` | 1 | Ø100 × 60 | plate down; its 84 mm foot widens at 45° |
| `window_retainer` | 4 | 90 × 110 × 3 | flat, one per window |
| `door_surround` | 1 | Ø216 × 50 | flange down, hood up; not with the tunnel |

### Mounted (post, tree or wall)

| STL | Qty | Size | Orientation and notes |
|---|---|---|---|
| `corner_fr_mount`, `corner_br_mount` | 1 each | 224 × 236 × 320, 224 × 225 × 320 | floor down; pads and bolt holes for the cleat, no windows |
| `roof_fr_mount`, `roof_br_mount` | 1 each | 275 × 272 × 26 | shingles up; 15 mm eave so the roof clears the post |
| `seam_cap`, `seam_cap_mount` | 1 each | 260 × 13 × 19, 219 × 13 × 19 | top down, open side up |
| `window_retainer` | 2 | 90 × 110 × 3 | flat, one per window |
| `fence_house_cleat`, `fence_standoff` | 1 each | 300 × 68 × 30, 300 × 44 × 30 | as exported |
| `fence_post_cleat` | 1 | 300 × 58 × 26 | post, fence or wall |
| `tree_plate` | 1 | 300 × 308 × 51 | trunk side down; instead of `fence_post_cleat` for a tree |
| `landing` | 1 | 241 × 101 × 51 | walking surface down |
| `door_surround_mount` | 1 | Ø216 × 50 | flange down; no step, the landing replaces it; not with the tunnel |
| `support_bracket` | 2 | 200 × 300 × 36 | optional, instead of steel shelf brackets: web down, 6 walls, 40 % infill |

### Entrance tunnel (optional, replaces the door surround)

| Build | STL | Qty | Size | Orientation and notes |
|---|---|---|---|---|
| On legs | `tunnel_body` | 1 | 192 × 164 × 183 | the landing box; floor down |
| | `tunnel_base` | 1 | 198 × 180 × 108 | four pillars and two vaults under the landing; **upside down**, flat top on the bed, 5 % infill |
| | `tunnel_ramp` | 1 | 306 × 161 × 169 | the ramp; lying on its slab, as exported |
| | `door_drill_jig` | (1) | Ø204 × 10 | flat; only to drill the tunnel's four bolt holes in corners that are already printed |
| | `tunnel_roof` | 1 | 256 × 176 × 16 | shingles up |
| | `tunnel_ramp_roof` | 1 | 173 × 176 × 9 | shingles up |
| Mounted on a post or tree | `tunnel_body_mount` | 1 | 240 × 161 × 178 | floor down |
| | `tunnel_roof` | 1 | 256 × 176 × 16 | shingles up |
| Mounted on a wall | `tunnel_body_away`, `tunnel_roof_away` | 1 each | 240 × 161 × 178, 256 × 176 × 16 | the tunnel on the free side of the door |
| | `landing_away` | 1 | 292 × 101 × 58 | instead of `landing`: runs past the corner as a porch |
| | `corner_fl_away` | 1 | 239 × 236 × 320 | instead of `corner_fl`: has the landing's bolt holes |

See `renders/plate_layout.png` for how the parts fit on the plates.

### How much ASA to buy

These weights and times are Bambu Studio slices of the project files in `release/`, which all use the 0.6 mm
nozzle: "0.30mm Standard @BBL H2D 0.6 nozzle", 4 walls (3 for the corner modules), 5 top and 5 bottom layers,
15 % gyroid infill, a 5 mm brim (wider where the brim rule below says so), Bambu ASA on the textured PEI plate.
A 0.4 mm nozzle uses less filament but takes half as long again: the on-legs house with its tunnel sliced at
about 5.7 kg and 180 h with the 0.4 mm nozzle (2026-11-26, 4 walls everywhere), against 6.7 kg and 120 h here.

| Build | Filament | Print time | Buy (1 kg spools, one colour) |
|---|---|---|---|
| On its legs (no mount), `on_legs.3mf` | 5.7 kg | ≈ 100 h | **6 spools** (7 to be safe) |
| On its legs with the entrance tunnel, the per-colour files (see [Print order](#print-order-on-legs-three-colours-with-the-entrance-tunnel)) | 6.7 kg | ≈ 120 h | **8 spools** in one colour; 9 split into three colours (below) |
| Fence mount + landing ledge, `mounted.3mf` without the tree plate | 6.0 kg | ≈ 103 h | **7 spools** |
| Tree mount + landing ledge, `mounted.3mf` without the fence post cleat | ≈ 6.7 kg | ≈ 115 h | **7 spools** (8 to be safe) |
| Printed support brackets (optional, 2; 6 walls, 40 % infill) | +0.60 kg | +≈ 10.7 h | add 1 spool |
| Entrance tunnel, mounted (body 527 g and roof 219 g, less the 145 g door surround) | +0.60 kg | +≈ 10 h | add 1 spool |
| Ridge beam (optional, beam and 2 end plates) | +0.13 kg | +≈ 2.2 h | from the trim's leftover |

The fence and tree builds share one project file. The tree plate is a plate of its own, so the fence build is
the slice less that plate. The fence post cleat shares a plate with a corner, so the tree build is estimated:
the whole file (6.8 kg, 117.5 h) less the cleat, about 0.15 kg and 2.5 h going by its volume against the tree
plate's.

Splitting the colours the way the renders show takes more spools, because each colour has its own leftover.
The walls are given with 3 walls on the corners, as in the per-colour walls file (2.62 kg sliced; the mount
corners have almost the same volume); the generic files use 4 and take about 0.3 kg more. The roof figures are
sliced plates. The trim is the rest of each generic file, after taking off its corners (about 2.94 kg with
4 walls, estimated from the one corner that has a plate to itself) and its roof panels, so it is approximate.

| Colour | Parts | On legs | On legs, with the tunnel | Fence + ledge | Tree + ledge |
|---|---|---|---|---|---|
| Walls (grey) | 4 corner modules (with the tunnel, also the breakaway test) | 2.62 kg → 3 spools | 2.64 kg → 3 spools | ≈ 2.62 kg → 3 spools | ≈ 2.62 kg → 3 spools |
| Roof (white) | 4 roof panels; with the tunnel also both tunnel roofs and the test coupons | 1.65 kg → 2 spools | 2.13 kg → 3 spools | 1.55 kg → 2 spools | 1.55 kg → 2 spools |
| Trim (green) | ridge, seam caps, keys, latches, window retainers, hatch, legs, door; the tunnel; mounted the ledge and mount | ≈ 1.14 kg → 2 spools | 2.10 kg → 3 spools | ≈ 1.50 kg → 2 spools | ≈ 2.2 kg → 3 spools |

Three grey spools hold the four corners only with the AMS switching to the next spool part-way through a corner,
and only at 3 walls.

The heaviest single prints are the tree plate (835 g, about 15 h) and the corner modules, 640–680 g each with
3 walls (up to about 790 g with 4). Start each of them on a full spool, or keep a second spool of the same ASA loaded: with the AMS's auto-refill it takes over if
the first runs out. The margins above cover a failed print or two and the purge lines. They don't cover a full
reprint of a corner module.

![Plates](renders/plate_layout.png)

## Material and print settings

**Use ASA.** It holds up to Florida sun and heat: it keeps its colour and strength under UV, and it softens
only near 95–100 °C. PLA softens at about 55 °C, a temperature a dark part reaches in summer sun. PETG is
UV-tolerant but creeps under constant load and turns chalky, so treat it as a short-term stand-in only.
Pick light colours, because a white or pale roof runs much cooler than a dark one. The renders and project
files use a white roof, grey walls and green trim; the walls take more sun than the trim, so they get the
lighter of the two.

Starting settings for Bambu Studio (generic ASA profile on the H2D):

- Nozzle 0.4 mm at 0.20 mm layers, or **0.6 mm at 0.30 mm** (about a third less time, more filament; every
  project file in `release/` uses 0.6)
- 4 walls, 5 top and 5 bottom layers, 15–20 % gyroid infill
- Nozzle 260 °C, bed 100 °C, door closed, chamber heating on. Keep the cooling fan low (10–30 %) except on
  bridges.
- **Let every part cool down in the closed printer.** When a plate finishes, keep the door shut and leave the
  part on the plate until the bed reads below about 40 °C (half an hour to an hour for the big parts). Only then
  open the door and flex the plate. ASA shrinks as it cools: opened hot, the outside cools faster than the
  inside, and a long part warps or splits along a layer line. The first on-legs tunnel ramp (306 mm long) came
  off with a 60 mm layer split at one end (2026-12-07). It glued back with acetone and ASA slurry, but it is
  far easier not to get one. The longer and thinner the part, the more this matters: corners, roof panels, ridge
  caps and the tunnel parts.
- 5 mm outer brim on every part, because ASA warps. **Brim rule:** a part taller than 100 mm whose first
  layer covers less than 40 % of its footprint gets 8 mm, and less than 15 % gets 10 mm. The ridge caps
  (272 mm on 8 %) get 30 mm: 10 mm wasn't enough when trim1 was printed (2026-12-05). The on-legs tunnel's three
  parts all lie on 75 % or more of their footprint, so they keep 5 mm. The legs keep 6 mm. The project files set these on the
  parts themselves (`BRIM` in `tools/fix_3mf.py`).
- **Cooling filter on** (printer settings). ASA gives off styrene, so keep the door closed and let the
  printer filter the air. On the H2D this printer setting is the one that counts; the filament's "air
  filtration" option (on in Bambu ASA's profile, exhaust fan 70 %) applies to printers that support it.
  The project files have both switched on.
- **Supports.** Most supports are built into the parts as breakaway combs and print with them:
  - thin combs under the corner modules' window heads (70 mm), the escape-hatch top (98 mm) and the half
    door top on each front corner (35 mm, free at the seam);
  - a comb under the entrance tunnel's lintel (80 mm) on the mounted tunnel bodies, and under the two window
    heads of the on-legs tunnel's ramp. Those heads print as sloped ceilings, so their combs have a solid top
    across the head's full depth, trim included (since 2026-12-07; the first ramp's combs had only ribs, and
    covered the wall but not the trim, so its heads came out stringy);
  - small lattices under the ridge caps' hinge knuckles and stop ears.

  Each stops one 0.30 mm layer short of the surface it holds and 1 mm from the sides, so it doesn't fuse, and
  stands on small tabs. After printing, snip the tabs with flush cutters and lift or twist the comb out. Bambu
  Studio still shades those surfaces red in its overhang preview; that's expected.

  Slicer supports (Bambu's tree supports) are used on exactly three parts, and are already set on those parts
  in the project files, so keep the files' support settings as they are:
  - the ridge caps: painted organic trees in critical regions only, on top of the built-in lattices, with the
    30 mm brim;
  - the on-legs tunnel's landing box (`tunnel_body`): tree (auto), under its window heads;
  - the old hinge test coupon (`hinge_cap`): tree (auto).

  The latch keepers and the hatch flap need none.
- **Design rule for every part:** a flat underside may bridge at most 40 mm, which is Bambu's figure for ASA
  (community tests see sag start at about 40 mm), and any flat with a free end longer than about 3 mm needs
  holding up. Where a surface can be reshaped to 45° without hurting the design it is; otherwise it gets a
  breakaway comb. `print_supports = false` in `cat_house.scad` leaves the combs out, for another slicer's own
  supports.
- Dry the filament first (4 h at 65 °C) if the spool has been open in Florida humidity.

## Test print first

Before the big parts, print `release/cat_cottage_H2D_test_coupons.3mf` with the nozzle you'll use for the
house. It's one plate: about 120 g and 2.7 h with a 0.6 mm nozzle. It holds small pieces cut from the real parts, in their real print
orientation, so they show whether the joints fit on your printer and filament:

| Pieces | Check | If it's off, change in `cat_house.scad` |
|---|---|---|
| `seam_front`, `seam_back`, `seam_cap_slice` | Push the two upstands together and slide the cap over them. Bolt through all three with an M4 × 20. The upstands should meet flat, and the cap should slide on firmly without rocking. | `gap` (seam clearance, 0.15 per side), `seam_cap_cl` (now 0.15) |
| `hinge_panel`, `hinge_cap` | Mesh the knuckles and push an M4 rod or a long M4 bolt through. It should swing freely, and the stop ears should land at about 118°. | `hinge_gap` (0.6), `hinge_pin` (4.5 hole), `hinge_stop` (134) |
| `key_left`, `key_right`, `bowtie_key` | Press the key into both pockets: the two halves should close with no gap and no play. | the pockets' 0.15 offset and the key's size (`bowtie_key`, now drawn size) |
| `latch_hook`, `latch_keeper` | Put an M4 × 25 through a washer, the hook (head in its cup), a second washer and a nyloc. Set the keeper's pin in the hook's pocket: turning the hook down should take it over the pin and hold it, and turning it back up firmly should free it. | `latch_track_r`, `latch_nut_t` |

If something is too tight or too loose, measure the gap with a feeler gauge or calipers, change the value,
and rebuild the parts that use it with `./build.sh stl`.

The prop rod has its own test: print the rod (and the optional socket) before the rest of
`cat_cottage_H2D_prop_rod.3mf`, and check that the rod is straight (and that its head slides into the socket
and is caught; see [Prop rod on a built house](#prop-rod-on-a-built-house)).

### New roof latches on a built house

Until 2026-12-09 the lid was held by turn buttons. Lifting the lid turned them open. The hook latches replace
them on the same pivot hole and keeper screw holes. Print one `latch_hook` and one `latch_keeper` first and fit
them on the front gable (step 10 of the assembly), before printing the mirrored pair for the back:

- Fit it as in step 10: the bolt goes in from outside, its head and a washer in the hook's cup, then a washer
  and a nyloc between the hook and the wall. The washer behind the hook matters: without it the hook clamps on
  the pin and can't be opened. It should not rub the keeper's web behind it.
- Close the lid and turn the hook down. It should ride up over the pin, draw the lid down and snap in with
  the pin about 4.5 mm deep in its pocket. The foam under the lid's gable should be squeezed to about half.
- Lift the lid hard at the front eave. The hook must not turn, and the lid should not lift more than about
  1 mm at the latch.
- Turn the hook firmly 75° up towards the ridge. It should come off the pin, and the lid should then lift
  freely.
- If the hook won't close, or the lid still rattles when latched, change `latch_track_r` (now 17.25): 0.5 mm
  less draws the lid down about 0.5 mm more. Reprint the hook only.
- Check the pin on the keeper for cracks at its base after a few openings.

### Lid stop on a built house

Seam caps printed before 2026-12-10 run right to the top end of the seam's upstands. On the fixed slope the
cap's top end stands 28 mm above the panel, and the lid's ridge caps hit it as they come over, at about 109.5°.
That is just short of the balance point (about 111°), so the lid won't stay open on its own. On a level held on
the open lid it reads about 80° from horizontal (-10 on an iPhone's level). New caps end 20 mm past their top
bolt, and the upstands have a 3 mm chamfer at the top of their ridge end. A built house needs no reprint:

- **Cut the fixed slope's seam cap.** Take out its three bolts and slide it off (cut any silicone that holds
  it). Mark it square across 20 mm up-slope of the centre of its top bolt hole, the one nearest the ridge, and
  saw it off there with a fine-tooth saw. That takes about 10 mm off; the cap then ends 8 mm short of the
  upstands' end. The lid's seam cap moves with the ridge caps and doesn't need cutting.
- **Chamfer the upstands.** File the top corner of the two upstands' ridge end off at 45°, 3 mm each way.
  The square corner just touches the ridge caps at about 117°.
- **Seal.** Bolt the cap back on. Run a silicone fillet along the joint between the upstands over the bare
  stretch, from the cap's cut end to 4 mm short of the upstands' end: about 5 mm wide and no more than 1 mm
  proud, or the ridge caps will drag on it. Seal the cap's cut end, and smear a thin film over the chamfer.
  With the lid closed, the ridge caps start 8 mm past the upstands' end and 16 mm above them, so this stretch
  was never under the caps: the silicone is what keeps it dry.
- **Check.** Let the silicone cure, then open the lid onto its stop ears. The level should read about 87°
  from horizontal (117° open; -3 on an iPhone's level), and the lid should stay open on its own.

The sweep that would have caught it is now `tools/lid_sweep.sh`: it swings the lid from 0 to 135° and reports
where its ridge caps, saddle, panels and seam cap touch the fixed slope's seam cap and upstands (`seam`), and
where the stop ears land (`ears`). `tools/lid_sweep.sh -D seam_cap_end=31 -D seam_chamfer=0` runs it on the
caps and upstands as first built, which touch from 109.5°.

### Prop rod on a built house

The prop rod (2026-12-11) holds the lid at 100°, below where it stops on a house built before 2026-12-10
(about 109.5°), so it works before and after the lid-stop fix. It replaces the stay and rack of 2026-12-09.
It needs one new hole, through the lid-side wall, and none through the roof.

![Where the bracket and the clip go: the lid-side wall from inside, the rod stowed](renders/prop_fit_wall.png)

- **Test print first.** Print the rod, and the socket if you want it (`cat_cottage_H2D_prop_rod.3mf`, or just
  those parts). Lay the rod on a flat table: it should lie flat along its length, with no gap over about 1 mm. Hold
  the socket and slide the rod's head into its slot from the open side: it should go in to the end without
  forcing, and when you pull the rod along its length the head should catch on the lip, with less than 1 mm of
  play. Then print the bracket and the clip.
- **Drill.** The bracket's foot goes on the inside of the lid-side wall at the back corner, nested under the
  back eave corbel (the deep rib under the wall plate), its 45° top against the corbel's underside. Hold it
  there; it is its own drill guide: drill 4.3 mm through the wall through its lower hole, square to the wall.
  Take it down.
  ![The bracket under the back eave corbel, with the rod's tongue between its cheeks](renders/prop_fit_bracket.png)
- **Rod on the bracket, on the bench.** The pin goes in from the lower cheek only: past the upper cheek the
  bracket's own foot (and, on the wall, the corbel) leaves about 6.5 mm, too little for a bolt head to start
  in or a spanner to turn a nut. Press the M4 nyloc into the hex trap in the upper cheek's outer face. Put the
  rod's tongue between the cheeks, the notch at its head facing down, away from the corbel. Push the M4 × 25
  in from the lower cheek with a washer under its head and turn it into the trapped nut: snug, but free to
  swing. **Brackets printed before 2026-12-12** have no trap: put the bolt in from the lower cheek the same
  way, and hold the nyloc (no washer under it) on the upper cheek with a 7 mm spanner or thin pliers while you
  turn the head.
- **Bracket.** Hold the bracket and rod back in place and bolt the bracket to the wall with the other M4 × 25,
  head outside on the EPDM sealing washer and a washer, and inside a washer and the nyloc (swing the rod out of
  the way). Tighten until the sealing washer just squashes.
- **Clip.** It goes on the front window's top retainer bolt, the one nearer the middle of the wall. Take that
  bolt out (the other three keep the pane clamped), set the clip's plate against the retainer, and put the
  M3 × 16 back in from outside, with the nut on the clip. Swing the rod down and press it into the clip: it
  snaps in.
  ![The clip on the front window's top retainer bolt, the rod snapped in](renders/prop_fit_clip.png)
- **Socket (optional).** Without it, the rod's head just rests against the lid's underside, and the lid's
  weight holds it there; that is stable enough in use (2026-12-12). The socket also stops the head sliding off
  if the lid is pushed. To fit it: prop the lid open at about 100° (a helper or a stick), swing the rod up and fit the socket on its
  head (the slot's open end faces the front gable: the head goes in towards the back gable), then press the
  socket against the lid's underside and mark round it. Take it
  off and solvent-weld it on: sand both faces with 120 grit and wipe them with acetone; make a slurry of ASA
  scraps dissolved in acetone, as thick as cream; brush a thin coat on both faces, wait a minute, a second thin
  coat, then press the socket in place within its marks and hold it still for 2–5 minutes. Leave it 24 h before
  loading it. Then the backup screws: drill a 2.8 mm pilot through each ear's hole into the lid, **4.5 mm deep
  with a drill stop** (the lid is 6 mm thick: any deeper and the drill comes through the roof), and drive the
  two #8 × 11 mm dome-head screws until the heads seat, not harder.
- **Check.** Close the lid with the rod in its clip: nothing should touch. Open it, prop it and push the lid
  gently towards closed and then open: it should stay on the rod (and the head in the socket, if fitted).

**First test print (2026-11-25, 0.6 mm nozzle):** print quality was good, and three things changed:

| Check | Result | Change |
|---|---|---|
| Seam cap | 0.8 mm of side-to-side play: too loose | `seam_cap_cl` 0.4 → 0.15 mm per side |
| Hinge | Wouldn't mesh: the fixed slope's gable screw nearest the ridge put its pad under the ridge cap's knuckles. The full roof had the same clash. | That screw is gone (the fixed slope keeps 8). Also, the stop ears were landing at about 109°, before the lid's 111° balance point, so `hinge_stop` 126 → 134: the lid now rests open at about 118°. |
| Floor key | Flush, but sliding with 0.8 mm of play. Made 0.35 mm wider per side, it then held the halves 1 mm apart: the dovetail's 16° sides turn each 0.1 mm of width into about 0.5 mm along the seam. | The key is now at its drawn size, halfway between the two (the pockets are unchanged). `release/cat_cottage_H2D_test_key.3mf` prints one key in about 15 minutes to check. Since 2026-11-29 the key also has a stopper above the slab, so it cannot fall through the pocket. |

Second test print: the seam cap and hinge passed. Third: the key at its drawn size fits flush, with the halves
closed and no play. **All joints pass.** `release/cat_cottage_H2D_test_coupons_retest.3mf` reprints just the changed pieces: seam-cap slice, hinge
panel, hinge cap and key. That's about 80 g and 2 h, using the first print's seam edges and floor
pockets.

**Breakaway supports (2026-11-26):** before the first corner, print `release/cat_cottage_H2D_test_breakaway.3mf`
(16 g, about 35 minutes, grey, supports off). It's a 70 mm opening whose head stands on the same comb as the
window heads. Snip the tabs, then twist the comb out.

| Check | If it's off, change in `cat_house.scad` |
|---|---|
| The comb comes away by hand, without tearing the head | fused: `bk_gap` 0.3 → 0.4 (and check the slicer's layer height is 0.30) |
| The head's underside is flat between the comb's lines, sagging no more than about 0.5 mm | sagging: `bk_pitch` 7 → 5 |
| The comb's ends didn't stick to the sides of the opening | stuck: `bk_side` 1 → 1.5 |
| The comb stood up straight to the top | wobbled: tell me, the spine can be doubled |

First print (2026-11-26, 0.6 mm nozzle): the comb came off clean. No change needed.

The coupons' STLs are in `stl/test/`, and `tools/test_coupons.scad` makes them. The slicer profiles behind
the project files come from `tools/flatten_profiles.py`. After exporting project files from the command
line, run `python3 -I tools/fix_3mf.py release/*.3mf`. It records which settings differ from Bambu's
built-in profile, which Bambu Studio needs in order to keep them, and keeps slicer supports off (only the
hinge coupon, the ridge caps and the on-legs landing box get them). After changing a part, `./build.sh stl` and
then `python3 -I tools/swap_meshes.py release/<file>.3mf` put the new mesh into a project file without moving
anything on its plates; run `fix_3mf.py` on it afterwards. When the parts on the plates change (a new part, another size), `python3 -I tools/set_objects.py release/<file>.3mf "Plate name=part.stl" ...` rebuilds the plates from `stl/` and keeps the settings. `set_objects.py` also takes `part.stl@X:Y` to place a part's centre at X, Y on its plate. `python3 -I tools/check_3mf.py` checks every object in every release project file against its STL in `stl/` (size, triangle count, volume) and fails on a mismatch. `tools/overhang_check.py` lists a part's unsupported overhangs, and `tools/tunnel_clash.scad` checks the on-legs tunnel's parts for clashes, `tools/lid_sweep.sh` the lid's swing against the fixed slope's seam, and `tools/prop_check.sh` the prop rod stowed, propped and swinging, with its positive controls. `tools/breakaway_test.scad` makes the breakaway
test piece.

## Print order: on legs, three colours, with the entrance tunnel

These files are set up for a **0.6 mm nozzle**: "0.30mm Standard @BBL H2D 0.6 nozzle", 4 walls (3 for the corners), 15 %
gyroid, 5 top and bottom layers, Bambu ASA, textured PEI plate. There is one project file per colour, so a
plate never changes filament part-way through. Most supports are built
into the parts (see Material and print settings); the few slicer supports needed are already set on their parts,
so keep the files' support settings as they are. The generic files (`on_legs`, `mounted`, `entrance_tunnel`, `printed_brackets`) use the same 0.6 mm profile
(the brackets with 6 walls and 40 % infill).

| Order | File | Colour | Plates | ASA | Time |
|---|---|---|---|---|---|
| 1 | `cat_cottage_H2D_test_coupons.3mf` | white | 1 | 0.12 kg | ≈ 2.7 h |
| 1b | `cat_cottage_H2D_test_breakaway.3mf`: a 70 mm head on a built-in comb, to check the supports snap off cleanly | grey | 1 | 16 g | ≈ 35 min |
| 2 | `cat_cottage_H2D_on_legs_walls.3mf`: 4 corner modules, **3 walls**, with built-in combs under the window heads, the hatch top and the door top | grey | 4 | 2.62 kg | ≈ 46 h |
| 3 | `cat_cottage_H2D_on_legs_tunnel_roof.3mf`: 4 roof panels, then both tunnel roofs | white | 6 | 2.01 kg | ≈ 36 h |
| 4 | `cat_cottage_H2D_tunnel_body.3mf`: the on-legs tunnel's landing box, its ramp (lying on its slab) and its vaulted base (upside down, 5 % infill); plate 4 is the door drill guide, only needed for corners printed before 2026-12-05. Tree (auto) supports on the landing box only | green | 4 | 1.13 kg | ≈ 19.6 h |
| 5 | `cat_cottage_H2D_trim1_ridge_caps.3mf`: both ridge caps standing on end, with built-in lattices under the knuckles, Bambu's painted tree supports and a 30 mm brim | green | 1 | 0.29 kg | ≈ 6.2 h |
| 6 | `cat_cottage_H2D_trim2_supported.3mf`: latch keepers (one plain, one mirrored), hatch frame, hatch flap (they no longer need supports; the name stays) | green | 2 | 0.19 kg | ≈ 3 h |
| 7 | `cat_cottage_H2D_trim3_small.3mf`: ridge saddle, seam caps, wide-foot legs, keys (with stoppers, on plate 2 with the inner door ring), latch hooks (one plain, one mirrored), window retainers, inner door ring | green | 2 | 0.49 kg | ≈ 8.9 h |
| 7b | `cat_cottage_H2D_ridge_beam.3mf` (optional): the ridge beam and its 2 end plates, flat, no supports (see [Strength](#strength)) | green | 1 | 0.13 kg | ≈ 2.2 h |
| 7c | `cat_cottage_H2D_prop_rod.3mf`: the lid's prop rod (on the bed's diagonal), its optional socket, bracket and clip, all solid. On a built house print it as a test first (see [Prop rod on a built house](#prop-rod-on-a-built-house)) | green | 1 | ≈ 0.13 kg (estimated, not sliced) | — |
| 8 | `cat_cottage_H2D_pane_jig.3mf`: guides for cutting the polycarbonate panes (see Cutting the window panes), in **ASA-CF**: needs a hardened nozzle | black ASA-CF | 1 | 0.11 kg | ≈ 2.4 h |
| 9 | `cat_cottage_H2D_cushion_mat.3mf`: the mesh mat under the cushion, in **TPU 95A HF** on the **0.6 mm nozzle**, from the external spool; plate 1 is the tile, plate 2 its mirror image: **print each plate twice** (see below) | TPU | 2 (each × 2) | 85 g each, 0.34 kg in all | ≈ 1.8 h each, 7.2 h in all |

| Colour | Needed | Spools on hand | Spare |
|---|---|---|---|
| White: roof, tunnel roofs, test pieces | 2.1 kg | 4 | ≈ 1.9 kg |
| Grey: 4 corner modules, breakaway test | 2.64 kg | 3 | ≈ 0.35 kg |
| Green: trim and tunnel | 2.10 kg | 3 | ≈ 0.9 kg |

In all: about 6.9 kg of ASA, 0.1 kg of ASA-CF and 0.34 kg of TPU, and about 135 h. The corner modules print with 3 walls instead of 4. With 0.62 mm
lines that's a 1.9 mm shell each side, slightly more than the 4 × 0.42 mm the strength checks assumed, and
it keeps the grey within 3 spools. The other parts keep 4 walls.

- Print the front-left corner first, and check it for warping and for the fit of its seam flanges before
  printing the other three.
- After each corner, snip the combs' tabs with flush cutters and twist the combs out (window, hatch, door).
- The tunnel's base prints upside down and its ramp lying on its slab (see the tunnel); snip the ramp's two
  window combs out afterwards.
- Each corner takes 640–680 g. Three spools hold four corners only with the AMS switching to the next grey
  spool part-way through, so keep two grey spools loaded with auto-refill on.

## Hardware (all stainless steel, A2/304 or better A4/316)

Stainless only: zinc-plated steel rusts and stains within a season near the coast. "Roofing screws" are
#8 × 1" (4.2 × 25 mm) pan-head self-tapping screws with bonded EPDM washers.

### Every build

| Qty | Part | Where |
|---|---|---|
| 9 | M4 × 20 button head + 2 washers + nyloc nut | Corner-module seams (2 per side seam, 2 front, 3 back) |
| 6 | M4 × 20 button head + washers + nyloc nut | Standing seams and their caps (3 per slope) |
| 4 | M4 × 16 button head + washers + nyloc nut | Ridge caps to the lid slope |
| 2 | M4 × 20 button head + washers + nyloc nut | Saddle, ridge caps and lid at the centre joint |
| 1 | M4 stainless threaded rod, cut to 558–560 mm, + 2 washers (9 mm OD) + 2 acorn nuts | Hinge pin: one rod through both ridge caps and the fixed slope's knuckles |
| 2 | M4 × 25 button head (A2-70) + 3 washers + 1 bonded EPDM sealing washer + 2 nyloc nuts | Latch-hook pivots (head outside, in the hook's cup; the outer nyloc holds the hook, the inner one clamps the bolt to the wall) |
| 1 | M4 × 25 button head + 2 washers + 1 bonded EPDM sealing washer + nyloc nut | Prop rod's bracket, through the lid-side wall (head outside, on the sealing washer) |
| 1 | M4 × 25 button head + washer + nyloc nut | Prop rod's pivot pin, through the bracket's cheeks and the rod: head on the lower cheek, the nut in the upper cheek's hex trap |
| 1 | M3 × 16 pan head + nut | In place of one window retainer's M3 × 12: holds the prop rod's clip (nut on the clip) |
| (2) | #8 × 11 mm (7/16") stainless sheet-metal screws, wide dome head (about 9.5 × 3 mm) | Prop rod's optional socket to the lid, as a backup to the solvent weld: 4 mm into the lid, no further |
| | ASA scraps and acetone, in a small glass jar with a lid | Slurry to solvent-weld the prop rod's optional socket to the lid |
| 10 | Roofing screws | Fixed slope: 3 into each gable top, 2 into the eave corbels per panel |
| 4 | Roofing screws | Latch keepers to the lid (2 each) |
| 6 | M4 × 25 button head + washers + nyloc nut | Door surround and inner ring (with the mounted tunnel, 4 of them hold the tunnel instead; the on-legs tunnel has its own four M4 × 30) |
| 4 | M4 × 20 countersunk + washer + nyloc nut | Escape-hatch frame (heads flush in the frame, nuts inside) |
| 1 | M4 stainless threaded rod, 175 mm, + 2 acorn nuts | Escape-hatch hinge pin |
| 4 | 6 × 3 mm neodymium disc magnets (8 × 3 mm if wind lifts the flap), **epoxy-coated**, not plain nickel-plated (that rusts outdoors) | Escape-hatch catch, set in epoxy in the pockets |
| | 2-part epoxy, 5-minute or slower | Magnets (bedded and skinned over); bowtie keys if you glue them |
| 0.5 m | Closed-cell foam tape, 1.5 mm (1/16") thick, 10–13 mm (up to 1/2") wide. Check the thickness when it arrives: 3 mm or more stops the flap closing | Escape-hatch gasket, on the frame along both sides and the bottom of the opening |
| 3 m | Closed-cell EPDM foam tape, 10 × 3 mm, self-adhesive, no thicker (the roof, ridge beam and latches are sized for it) | Under the lid (gable rafters and eave plate) and under the fixed slope (gable tops) |
| 1 cartridge (about 300 mL) | Clear neutral-cure outdoor silicone | Window panes, standing seams, ridge-cap leg on the lid, wall-seam flanges, hatch frame, door surround |
| (2 m) | Butyl tape, 10–15 mm wide (optional) | Instead of silicone on the wall-seam flanges |
| (2 + 2 + 4) | M4 × 25 + washers + nyloc nut (in place of the z = 245 gable seam bolts); M4 × 20 + 1 washer + plain nut with threadlocker (in the z = 255 holes: there is no room for a longer bolt); M4 × 20 + washers + nyloc nut (optional) | Ridge beam: end plates to the seam flanges, and beam to end plates |
| (4) | M4 × 25 stainless button head + M4 bonded sealing washer (steel with an EPDM face, about 10 mm across) + flat washer + nyloc nut (optional) | Ridge beam: down through the fixed slope into the tabs on its top flange |
| (1) | UV-resistant cord, about 1 m, with a stainless snap hook or small carabiner (optional) | Backup to the prop rod: ties the open lid down (see [Opening the roof](#opening-the-roof)) |

### On legs

| Qty | Part | Where |
|---|---|---|
| 4 | M6 × 70 flat (countersunk) head + M6 nyloc nut | Corner legs: the nut sits in the 10 mm hex pocket under the foot, 4 mm above the ground. Legs printed before 2026-12-06 have a 6 mm pocket: use a plain M6 nut with threadlocker (a nyloc wouldn't reach its nylon), or M6 × 75 with a nyloc, trimmed 3 mm |
| 4 | M6 × 20 flat head + plain M6 nut and threadlocker, or M6 × 25 + nyloc | Centre leg (the longer bolt ends in free air under the plate) |
| 4 | 2 mm UV-stabilised clear polycarbonate, cut to 77 × 97 mm | Window panes |
| 16 | M3 × 12 pan head + nut | Window retainers, 4 per window |
| 4 | Anchors, one per corner foot (see [Wind and anchoring](STRUCTURAL.md#10-on-legs-wind-and-anchoring)): a concrete paver with a stainless two-hole strap and 2 stainless concrete screws, or an earth anchor with stainless wire rope and 2 wire-rope clips | Holds the house down in wind |

### Mounted

| Qty | Part | Where |
|---|---|---|
| 16 | M5 × 20 button head + washers + nyloc nut | House cleat and standoff |
| 3 | M5 × 20 button head + washers + nyloc nut | Landing ledge (heads inside the house) |
| 2 | 2 mm UV-stabilised clear polycarbonate, cut to 77 × 97 mm | Window panes |
| 8 | M3 × 12 pan head + nut | Window retainers, 4 per window |
| 4 | 25 mm fender washers | Under the lock-screw heads, inside the house |

- **Brackets, required.** Either 2 steel shelf brackets, 12 × 8 in (305 × 200 mm), heavy duty, each rated for
  at least 45 kg, in stainless or hot-dip galvanised steel. They bolt to the floor with 4 × M6 × 25 flat
  head + washers + nuts through the centre-leg holes. Drill each bracket arm 6.5 mm at 216 and 276 mm from
  the inside face of its upright.
- **Or the printed brackets.** These take 4 × M6 × 35 flat head + washers + nuts through the arms and floor
  (the holes are printed). Add a washer under every screw head on the plastic.
- **Fence, post or wall.**
  - Mount cleat: 4 × #10 × 1½" stainless countersunk screws.
  - Bracket uprights: 6 × #10 × 2".
  - Lock screws: 4 × #10 × 3" (5 × 80 mm) stainless wood screws.
- **Tree.**
  - Bracket uprights: 6 × M5 × 35 + nuts, or M5 × 40 with printed brackets. The nuts sit in pockets on the
    trunk side.
  - Lock screws into the plate: 4 × #10 × 2¼" stainless screws.
  - Straps: three 25 mm UV-resistant ratchet straps with stainless hardware, or stainless worm-drive hose
    clamps chained round the trunk.

### Entrance tunnel (optional)

| Qty | Part | Where |
|---|---|---|
| 4 | of the door's M4 × 25 bolts (listed above) | Mounted only: the tunnel's round boss and the inner ring, through the wall |
| 4 | Roofing screws | Tunnel roof onto its tabs |
| 0.3 m | EPDM foam tape, 10 × 3 mm (from the roll above) | On the tunnel roof's upstand against the wall |
| | Silicone | Round the back of the tunnel's boss |
| *On legs, instead of the door's six bolts:* | | |
| 4 | M4 × 30 button head + EPDM-bonded sealing washer + washer + nyloc nut | Landing box to the house, through the wall and the inner ring (head in the tunnel) |
| 4 | M4 × 16 button head + washers + nyloc nut | Ramp onto the landing box's tongues |
| 4 | Stainless countersunk self-tapping screw, #8 (4.2 mm) × 32 mm | Landing box onto its base, from inside |
| 4 | Roofing screws | The ramp's own roof |
| 4 | 2 mm UV-stabilised clear polycarbonate, cut to 77 × 88 mm (88 upright) | Tunnel windows, set in silicone |

## Cutting the window panes

All the panes come from one 12 × 24 in (305 × 610 mm) polycarbonate sheet. The pockets are drawn for
2 mm sheet; 0.093 in (2.4 mm) sheet also fits, sitting 0.4 mm proud, and the silicone bead covers that.
Every pocket is a plain rectangle, so the corners need no trimming. The house panes do need four notches each,
drilled once the pane sits in its window (see [Notching the house panes](#notching-the-house-panes)); the tunnel
panes don't.

| Panes | Size | Pocket | Opening |
|---|---|---|---|
| 4 house windows (2 when mounted) | 77 × 97 mm, 97 upright | 78 × 98 mm | 70 × 90 mm |
| 4 tunnel windows (on legs) | 77 × 88 mm, 88 upright | 78.6 × 88.6 mm | 70 × 80 mm |

**Layout.** Cut four strips across the sheet's 305 mm width, then cut the strips into panes. This uses
370 mm of the sheet and leaves a spare piece about 235 × 305 mm for re-cuts.

| Strip | Width | Cut into |
|---|---|---|
| A | 97 mm | 3 house panes, 77 mm each |
| B | 88 mm | 3 tunnel panes |
| C | 88 mm | 1 tunnel pane |
| D | 97 mm | 1 house pane |

**Cutting guides** (`release/cat_cottage_H2D_pane_jig.3mf`, ASA-CF, 106 g, about 2.4 h; model in
`tools/pane_jig.scad`). ASA-CF is stiffer than ASA and shrinks about half as much, so the guides stay straight
and come out closer to size. Carbon fibre wears out brass nozzles: print it with a hardened steel one. Three printed guides set the cut line, so nothing needs marking:

| Guide | Cut line from the edge | Use |
|---|---|---|
| `strip97` | 97 mm | Strips A and D, across the sheet |
| `strip88` | 88 mm | Strips B and C, across the sheet |
| `pane77` | 77 mm | Panes from the end of each strip. The tunnel panes are 77 × 88 mm in 78.6 × 88.6 mm pockets over a 70 × 80 mm opening, so they overlap it by 3.5 mm each side. |

Lay the guide on the piece you are keeping, with its two lips hooked over the sheet's edge (or the end
of the strip) and pressed against it. Hold or clamp it there and run the knife along the guide's far edge,
marked "cut this edge", on the waste side. Each new strip starts from the edge the last cut left. ASA-CF
shrinks a little as it cools, so the guides can print up to about 0.3 mm narrower and the panes come out a
little loose in their pockets, never tight. Check a guide with calipers before the first cut. An ultrasonic
blade warms the guide's edge where it rubs: keep light, steady passes so the edge doesn't soften.

**Before cutting.** Leave the protective film on both sides. Without the guides, mark the lines on the
film with a fine pen. Cut strips first, then panes, and make a test cut on the spare end to check your
method.

**Ways to cut.**
- **Score and snap** (cleanest by hand). Clamp a steel straightedge (or a guide) on the line. Score it 6–8 times with a
  plastic-scoring knife or a sharp utility knife, then score the same line lightly twice from the other
  side. Line the score up with a table edge, clamp the sheet down and snap it with one quick press.
- **Ultrasonic knife.** Take 2–3 passes of about 1 mm each along a clamped straightedge, without
  pushing, or one or two passes to half the depth and then snap it as above. The blade melts its way through
  and leaves a small raised lip on both edges, which must come off (see below). Peel the film back a few
  millimetres along the line so it doesn't gum the blade, work with ventilation (hot polycarbonate
  fumes), and let the blade cool between strips.
- **Saw.** A fine-tooth plywood or plastic blade on a jigsaw or table saw, at a slow feed, with the sheet
  backed by scrap wood so it doesn't chatter or crack.

**Finishing.** File or sand the edges with 220 grit to remove burrs and any melt lip; with 0.3–0.5 mm of
clearance, a burr stops the pane going in. Test-fit each pane in its pocket, and peel the film only just
before setting it in silicone.

### Notching the house panes

Each house window is clamped by four M3 bolts through the wall and the retainer, 38 mm each side of the
window's centre and 35 mm above and below it. The pane's long edges are 38.5 mm from the centre, so each bolt
(36.5–39.5 mm out) passes through the pane's edge. Each pane needs four half-round notches, two in each 97 mm
edge, centred 13.5 mm from its ends, about 4 mm wide and 2.5 mm deep. The bottom of each notch is then 36 mm
from the centre, 1 mm outside the 70 mm opening and under the retainer, and the bolts centre the pane to
±0.5 mm. A 4 mm round file makes them, but drilling through the bolt holes with the pane in place is easier:

1. Seat the pane in its pocket on the inside of the wall, film still on, and back it with the retainer (or a
   scrap of wood) held firmly against it so the polycarbonate can't chip or crack as the drill breaks through.
2. From outside, drill 3.5–4 mm through each of the four bolt holes in the window frame, square to the wall, at
   a slow speed with light pressure.
3. Take the pane out, deburr the four notches with a knife or a file, and blow out the chips.

Then fit the pane for good (assembly step 5). The tunnel panes have no bolts (they are set in silicone) and
need no notches. Retainers printed after 2026-12-06 have their nut pockets turned so a flat faces the opening;
older retainers work just as well.

## Mesh mat under the cushion

A TPU mat fills the floor under the cushion (`release/cat_cottage_H2D_cushion_mat.3mf`, model in
`tools/cushion_mat.scad`). It lies on the floor ribs, 2 mm thick over their tops, with fingers that reach down
between the ribs to the floor slab, and slots for the ribs, the leg and centre bosses and the bowtie keys. It has
no solid skin: the slicer prints it with no top or bottom layers, so the gyroid infill is open right through, air
moves under the cushion and water runs straight through to the drains.

- **Four tiles**, 213.75 mm square, one per corner module, in two mirror-image pairs. The floor ribs run front
  to back in every corner, so a tile only fits where its fingers run along the ribs: a tile turned 90° would
  sit on the ribs instead of between them. Print each plate of the project twice:
  - plate 1, the tile: back right, and front left (turned 180°);
  - plate 2, the mirrored tile: back left, and front right (turned 180°).

  In each corner, turn the tile so its two notches sit round the wall flanges.
- **Graded infill**, densest where the cushion sits: 20 % in the 2 mm top, then 16 %, 13 % and 10 % at the bottoms
  of the fingers (height-range modifiers in the project). 1 wall: TPU bonds well and the mat carries no real load.
- **Printed upside down**, the cushion side on the bed, so nothing overhangs.
- **0.6 mm nozzle, 0.42 mm layers** (the most it allows), the same nozzle as the rest of the house, so no hot-end
  swap. Bambu TPU 95A HF at 230 °C, from the external spool (TPU feeds badly through the AMS). About 1.8 h and
  85 g per tile. The high-flow TPU is what makes it fast: the standard TPU 90A profile is limited to 2.8 mm³/s
  (against 12), about four times slower. (Until 2026-12-08 the mat printed on a 0.8 mm hot end at 0.56 mm layers,
  1.6 h a tile, with 7 % at the finger tips; tiles printed that way fit and work the same.)

The mat adds 2 mm to the floor height. It is sized for the default 430 mm interior; with another cushion size,
change `iw` in `tools/cushion_mat.scad` too.

## Assembly

1. **Test-fit.** Stand the four corner modules on a flat surface, push them together and check that the
   battens overlap their neighbours. Clean up any brim or elephant's foot on the seam faces.
2. **Floor keys.** Drop the four bowtie keys into the pockets across the floor seams from above, narrow end
   first, and press them down until their wide upper part sits on the floor slab. The pockets go right through the
   floor; that stopper is what keeps a key from falling out underneath. Add a drop of glue if you like.
3. **Seams.** Run a thin bead of silicone (or lay a strip of butyl tape) down the middle of one flange face of
   each wall seam, from the floor to the top. The battens lap their neighbours with no clearance, which makes a
   capillary path for wind-driven rain; the bead closes it behind them. Then bolt the inner flanges with
   M4 × 20 bolts: 2 per side seam, 2 at the front (below and above the door), and 3 at the back (the gable holes at
   255 mm are for the optional ridge beam). Tighten them
   evenly so the battens close the outside gaps, and wipe off what squeezes out inside.
4. **Legs (skip when mounted).** Drop the M6 × 70 countersunk bolts through the floor at the corners into the legs,
   with a nyloc nut in the hex pocket under each foot (legs from before 2026-12-06: see the hardware list). Bolt
   the centre leg under the middle of the floor with 4 × M6 × 20 and threadlocker, or M6 × 25 with nylocs.
5. **Windows.** First notch each pane for the four clamp bolts (see
   [Notching the house panes](#notching-the-house-panes)). Then run a thin bead of silicone round the pocket on
   the inside, press the pane in, and clamp it with the printed retainer (4 × M3 × 12, heads outside in the
   window frame, nuts in the retainer's pockets). Wipe off any silicone that squeezes out.
6. **Escape hatch.** Set two epoxy-coated magnets into the frame's pockets and two into the flap's in 2-part
   epoxy (check the polarity so they attract), then skin each one over with a thin layer of epoxy so no metal
   shows. CA glue doesn't seal them, and a bare magnet rusts. Stick the 1/16" foam tape on the frame's face along
   both sides and the bottom of the opening, flush with its edge, and leave the top bare: just under the hinge
   the flap slides across the frame instead of lifting off it, and tape there drags on it and stops it opening
   (the hood keeps rain off that edge). Shut, the flap clears the tape by 0.5 mm, so the magnets close it; don't
   use thicker tape, or it won't close. (A flap printed before 2026-12-07 sits right on the tape and won't
   close over it: reprint the flap; the frame is unchanged.) Run a bead of silicone on the back of the frame plate along its top and both sides, not the bottom:
   water runs down the back gable onto the frame's top edge, and anything that gets behind it can still drain
   out underneath. Bolt the frame over the back-wall opening (4 × M4 × 20 countersunk from outside, nuts
   inside). Hang the flap between the cheeks on the M4 rod and cap it with acorn nuts.
7. **Door.** Run a bead of silicone on the back of the door surround's flange round its top half, leaving the
   bottom half open to drain. Hold the surround outside with the hood on top, and the inner ring inside. Bolt
   them through the wall with 6 × M4 × 25. They also lock the front seam. With the optional entrance tunnel,
   fit it instead of the surround (see [Entrance tunnel](#entrance-tunnel-optional)).
   The surround's bottom pair sits 40° below the horizontal each side, in the on-legs tunnel's two lower holes;
   the wall's two holes right behind the step (60° below the horizontal) stay empty: fill them with silicone
   before you fit the surround (the flange's bottom half is left unsealed, to drain).
   The front corners have the six holes since 2026-12-04, and the on-legs tunnel's four since 2026-12-05.
   Corners printed before that: print `door_drill_jig`, push it into the door opening from outside (point up)
   and drill through its guides, 4 mm then 4.5 mm (see [TUNNEL.md](TUNNEL.md)).
   **Surrounds printed before 2026-12-11** have their bottom pair behind the step, where no bolt fits (the two
   slots in the step's top). Fit the other four. Then, from inside the house, drill 4.5 mm through the wall's
   holes 40° below the horizontal (and the inner ring, if it has none there), on into the surround (it is solid
   there), and bolt those two. Fill the two slots in the step, and from inside the wall holes behind them, with
   silicone.
8. **Roof.** On each slope, run a continuous bead of neutral-cure silicone down one face of the standing
   seam's upstand, push the front and back panels together, slide the seam cap over the rib from the eave
   end, and bolt cap and seam together (3 × M4 × 20). Carry the bead on past the seam's top end to the
   panels' ridge edge, so the short plain stretch under the ridge cap is sealed too. Wipe off the excess.
   The cap ends 8 mm short of the upstands' top end, so the lid's ridge caps clear it as the lid opens. Over
   that bare stretch run a silicone fillet along the joint between the upstands, up to 4 mm short of their
   end, about 5 mm wide and no more than 1 mm proud, and seal the cap's top end.
   The right slope is fixed: stick a strip of the EPDM foam tape along the tops of the right-hand gable
   rafters, as on the lid side (step 10), set the slope so its eave overhangs evenly and drive its 10 roofing
   screws through the bosses into the pilot holes (3 into each gable top, 2 into the eave corbels per panel).
   Panels and corners printed before 2026-12-07 have only 2 gable screws per panel: drill the third with the
   slope in place, on the same line as the other two and 81 mm further up the slope from the upper one
   (measured along the roof). Easiest with `roof_drill_jig`: with the slope screwed down, take out a panel's two
   gable screws, set the jig on the shingles with its two pegs in their holes and the guide hole up towards the
   ridge, and hold it down. Drill 3.4 mm square to the roof through the guide, with tape on the bit 44 mm from
   its tip: that is about 22 mm into the gable top below. Lift the jig off, open the hole through the panel
   only to 4.8 mm (tape 9 mm from the tip), and put the two screws back. (The two jigs are mirror images: the one
   that seats flat is the right one.) Without the jig, mark and drill the same holes by hand. There is no flat
   pad there, so put a dab of silicone under the EPDM washer.
   Snug them so the EPDM washers just compress; don't crush them. The left slope is the lid: set it in
   place, but don't screw it down.
   *Ridge beam (optional, see [Strength](#strength)):* with the lid off, bolt the two end plates to the beam
   (4 × M4 × 20). Each plate goes on the outside of the beam's end, the face that will lie flat on the seam
   flange: from the ridge outwards the order is seam flange, end plate, beam, and the beam's top flange passes over
   the plate's top edge towards the fixed eave. Bolted the other way round, the beam sits 11 mm nearer the ridge,
   about 5.5 mm under the roof, and its tab holes come out 13 mm up the slope from their seats. At the front and back gable seams, take out the seam bolt at 245 mm above the floor and hang an
   end plate on each flange with an M4 × 25 in the 245 hole, and an M4 × 20 in the hole 10 mm above it, at 255 mm
   (one washer under the head, a plain nut with threadlocker: a longer bolt won't go in past the rafter).
   (Corners printed before 2026-12-07 have no 255 hole: leave that bolt out. A drill won't fit between the
   rafters there, and the four tab bolts below hold the beam upright instead.) The beam's flange sits about 2 mm higher than the gable tops, to meet the fixed slope where it
   rests on its EPDM foam tape: with the slope screwed down there is about a 0.2 mm gap. Push the beam up and tighten. Then
   bolt the slope to the beam through the roof. With the slope screwed down, drill 4.5 mm straight up through
   each of the four holes in the tabs on the beam's top flange and out through the panel: the tab keeps the bit
   on its mark, and the hole comes out in a flat round seat on the shingles (panels printed before 2026-12-07
   have no seats: put a dab of silicone under the washer there). From the roof, push an M4 × 25 down through a
   bonded sealing washer, the panel and the tab, and fit a washer and nyloc nut under the tab. Snug them until
   the sealing washer just compresses. (Optional TPU caps over these and the roofing screws, once the roof is screwed down:
   take out one screw at a time, put a `screw_cap_*_base` on it under the head, on top of the bonded washer, and
   drive it back into the same hole until the EPDM just compresses again. Then press the cap on until it clicks.
   The base stays above the washer, so the EPDM still seals straight onto the seat as before.) The bolts clamp both fixed panels to the beam across their joint at
   mid-span. They are 62 mm from the ridge line, past the lid's ridge caps and knuckles at every angle of its
   swing. (Beams printed before 2026-12-07 have short tabs 44 mm out, under the lid's caps: reprint the beam.) If the
   panel stands clear of the tabs (it sits higher on foam thicker than 10 × 3 mm), don't pull it down with the
   bolts: that dents the roof. Measure the gap at each tab, print `ridge_beam_spacer` with `rb_spacer` 0.2 mm under
   it, put a spacer round each bolt between tab and panel, and use M4 × 30 bolts for spacers over 3 mm. It goes under the fixed slope whichever side that is.
9. **Ridge and hinge.** Lay the two ridge caps along the peak so their knuckles mesh with the knuckles on
   the right slope. Slide one M4 rod, cut to 558–560 mm, through all the knuckles from one gable end, so it
   runs through both caps and stands about 7.5 mm proud at each end of the roof. Put a washer and an acorn nut
   on each end. Don't clamp: the washers bear on the ends of the lid's caps, which turn with the lid. Run each
   acorn nut on until it bottoms on the rod (or lock it with threadlocker) and leave about 1 mm of end float.
   Two shorter rods butted at mid-ridge don't work: nothing would stop each one sliding out. Bolt the caps to
   the lid (left) slope only (4 × M4 × 16), with a bead of silicone under the lid-side leg (they never come
   apart), so storm wind can't push water up under it. Put the saddle over the joint between them, with a dab
   of silicone in that joint, and bolt its left leg (2 × M4 × 20).
10. **Seal and latches.** Stick the EPDM foam tape along the tops of the left-hand gable rafters and the
   left eave plate, where the lid rests. Screw each latch keeper under the lid's gable overhang, pin facing
   out, front and back (2 × #8 × 1" roofing screws each, through the bosses). `latch_keeper` goes on the
   gable where the lid is on your left as you face it, `latch_keeper_mirrored` on the other.
   Then the hook in the hole below and beside each keeper, from outside in: an M4 × 25 button head, a
   washer (they sit in the hook's cup), the hook of the same name as the keeper, back to the wall, a second
   washer, a nyloc, the EPDM sealing washer, the wall, and inside a washer and a nyloc. Tighten the inner
   nyloc to clamp the bolt and seal the hole; set the outer one so the hook turns. Don't leave out the washer
   behind the hook: without it the hook locks on the pin for good.
   Close the lid and turn each hook down: it rides over the keeper's pin and draws the lid down onto the foam.
   Lifting the lid can't turn it; turning it firmly up towards the ridge frees it.
   *Prop rod:* see [Prop rod on a built house](#prop-rod-on-a-built-house): the same steps, before or after the
   roof goes on.
11. **Mount (optional).**
     - Bolt the house cleat (top) and the standoff (bottom) to the right-hand wall, and the landing ledge to
      the front wall (3 bolts). No legs: print and fit none of them. The brackets use the centre-leg holes, and
      the four corner-leg holes stay open as extra drains.
    - *Fence:* screw the mount cleat level to the post, rail or wall, bevel up, with its high edge facing
      out.
    - *Tree:* put the bracket nuts into their pockets, then strap the tree plate to the trunk with the
      V-groove against the bark. Tension the 3 straps. Loosen them each season so the tree can grow.
    - Screw the two brackets' uprights to the post or plate, 60 mm apart and centred under where the
      cleat will be. Their arms' top edges must sit 61 mm below the bottom edge of the mount cleat
      (that's where the floor's underside lands). Easiest: hang the house first and mark. Printed
      brackets go webs inward, with the open side out so a driver reaches the screws past the diagonal.
    - Hang the house on the cleat, so the house cleat's lip drops behind the mount cleat. Bolt the bracket
      arms to the floor (4 × M6 × 25 through the centre-leg holes).
    - From inside, drive the 4 lock screws, with fender washers, through the wall into the post or plate:
      2 through the house cleat and 2 through the standoff.
    - Do the proof test in [STRUCTURAL.md](STRUCTURAL.md) before letting the cat in.
12. **Anchor it (on legs).** The house on its legs is light for its size: by the estimate in
    [STRUCTURAL.md](STRUCTURAL.md#10-on-legs-wind-and-anchoring) a gust of about 25 mph can slide it and about
    35 mph can tip it over. Hold each corner foot down, with no new holes in the printed parts:
    - *On pavers:* stand each corner foot on a concrete paver (30 × 30 cm or larger), bend a stainless two-hole
      strap (a conduit strap for 1¼ in pipe fits) over the foot's cone, and fix it to the paver with two
      stainless concrete screws in drilled holes.
    - *On soil or sand:* screw an earth anchor (an auger-type tie-down) into the ground beside each corner foot,
      loop stainless wire rope round the leg just above the foot's cone, and clamp it tight to the anchor with two
      wire-rope clips. The cone stops the loop sliding up.
    Do the proof test in [STRUCTURAL.md](STRUCTURAL.md) before letting the cat in.

## Opening the roof

![Roof open](renders/roof_open.png)

Turn each hook firmly 75° up towards the ridge, and lift the left eave. The whole left slope, with the ridge caps, swings up on the
hinge just below the ridge. Stop ears on the knuckles land on the fixed slope at about 117°, past the
balance point (about 111°), so the lid stays open on its own while you swap the cushion. It opens away
from the mount, so a post or tree is not in the way. To close it, lower the lid and turn the hooks back down until they snap in.

The open lid rests only about 6° past its balance point, so a breeze from the fixed side can blow it shut.
**Prop it:** lift the lid past halfway, take the prop rod out of its clip on the lid-side wall and swing it up
towards the lid. Lower the lid onto the rod's head: the lid then rests on the rod at about 100° (70° from
horizontal), held there by its own weight. With the optional socket, slide the head sideways into it, towards
the back gable, until it stops; it then can't slide off. To close, lift the lid a little (and slide the head
back out of the socket), swing the rod down and snap it into its clip, and lower the lid. Close the lid only with the rod in its clip.

![Prop rod, propped](renders/prop_propped.png)
![Prop rod, stowed](renders/prop_stowed.png)

As a backup, clip a cord with a stainless snap hook or small carabiner round a latch keeper's pin or the web it
stands on, and tie it down to the fixed side (a leg on that side when on legs, the post, plate or fence when
mounted).

The lid's ridge edge stops 4 mm short of the fixed slope so it clears as it swings; the ridge cap covers
that gap when closed.

**Lid in a storm.** The two hooks hold the lid against ordinary storm gusts (about 20 N on each at
60 mph, by the estimate in [STRUCTURAL.md](STRUCTURAL.md#10-on-legs-wind-and-anchoring)). Lifting the lid can't
turn them, but each is a printed pin and hook on a single stud. When a strong storm is forecast, also strap the lid: a 25 mm ratchet strap
round the house over the roof, snug, not cranked.

### Keeping the opening roof watertight

The lid is sealed the same way as the fixed roof, with no gap that faces the rain:

- **Ridge.** The ridge cap belongs to the lid and overlaps the fixed slope, so water runs off the cap,
  over the hinge knuckles and down the fixed slope. A 2 mm weather rib along the fixed slope sits in a
  groove under the cap, so wind-driven rain can't creep up under the cap to the ridge gap.
- **Gables and eave.** The lid overhangs every edge it sits on (70 mm at the front, 35 mm at the back,
  50 mm at the eave). The EPDM foam under it closes the joint, and the latches keep it compressed.
- **Holes.** The lid has no storm-screw holes any more: the hinge and the two latches hold it. The only holes
  through the lid are the four keeper screws (same bosses and EPDM washers as the other roof screws) and the
  six ridge-cap bolts under the cap. The fixed slope keeps 10 roofing screws, 3 into each gable top and 2 into
  the eave per panel (the gable screw nearest the ridge was dropped: it sat under the hinge knuckles; a third
  one 70 mm from the ridge line was added on 2026-12-07, clear of the caps and the lid's swing): it carries the hinge and is what holds the roof on. The pilot holes under the
  lid stay in the walls, hidden, in case you ever want to screw the lid down for a storm. The latch-hook studs sit under the gable overhang, with
  rubber washers.
- **Seams.** The seam caps end 8 mm short of the upstands' top end, so the lid's ridge caps clear them as
  it opens (see [Lid stop on a built house](#lid-stop-on-a-built-house)). A silicone fillet seals the bare
  stretch and the cap's end; the ridge caps don't reach over it.
- **Hinge.** The knuckles sit on top of the fixed slope. Rain runs round them, and nothing under them
  leads indoors.

## Entrance tunnel (optional)

![Entrance tunnel, mouth towards the mount](renders/tunnel.png)

A short tunnel with a corner that replaces the door surround. The cat walks along the landing, goes in at
the mouth, turns and reaches the door. Rain driven by the wind can't follow the corner: in the rain test
([RAIN.md](RAIN.md)) the door stays dry up to 22 mph of wind from every direction. Without the tunnel,
1.9 L/h reaches the cushion in the same storm. Set `door_tunnel = true`.

- **Size.** Inside it is 150 mm wide. Its ceiling clears the top of the door, and the mouth is 109 mm tall
  under a lintel. The floor and the roof plate are 6 mm thick, so they carry a cat jumping onto them (see
  [STRUCTURAL.md](STRUCTURAL.md)). The mouth sits 150 mm along from the door centre (`tun_run`); 200 mm stays dry to 43 mph too. The
  roof slopes down towards the mouth to pass under the house's front overhang, and outwards to shed rain.
- **Which way it faces (`tun_dir`).**
  - `"mount"` (default), for a post or tree: the mouth faces the mount, and the cat climbs from the post
    onto the landing.
  - `"away"`, for a wall. Next to a wall the mouth would face the wall with only 10 cm to spare, so the
    tunnel and the landing move to the free side of the door. The landing then runs 8 cm past the house
    corner, leaving a 15 × 9.5 cm porch at the mouth to jump onto. Under the porch, the web and gussets are
    deeper (50 mm), so the porch carries 20 kg at its corner. Print `corner_fl_away`, `landing_away`,
    `tunnel_body_away` and `tunnel_roof_away` instead of `corner_fl`, `landing`, `tunnel_body` and
    `tunnel_roof` (for a mount on the right; the model mirrors everything for a mount on the left).
- **Fitting.**
  1. Run a bead of silicone round the back of the round boss.
  2. Put the body on the landing with its boss in the cut-out round the door.
  3. Bolt it through the wall with 4 of the door's 6 bolts (M4 × 25, inner ring inside; the top two
     holes fall in the open doorway).
  4. Stick EPDM foam tape on the roof's back upstand.
  5. Screw the roof onto the four tabs with 4 roofing screws (#8 × 1", EPDM washers).
- **Printing.** Both parts print without slicer supports. The doorway in the body's back wall is open to the
  top, so it needs no bridge. The lintel over the mouth has 45° haunches, and its 80 mm flat between them, too
  long to bridge, stands on a built-in breakaway comb: snip its tabs and twist it out.
- **Roof latch.** The tunnel's closed end stops about 14 mm short of the front latch hook's knob (6 mm from
  the hook turned open), and its roof overhangs only 2 mm there, so you can still grip the hook from its outer
  side. With the wall layout (`tun_dir = "away"`) the tunnel runs under the latch: you reach over the tunnel
  roof and about 7 cm under the lid's overhang to work it.

### On legs: the ramp version

![Entrance tunnel on legs: a ramp down to the ground](renders/tunnel_legs.png)

![The base under the landing: four pillars and two crossing vaults](renders/tunnel_legs_below.png)

With the house on its legs, the tunnel reaches down to the ground (`tun_ground`, on automatically when
`mount = "none"`). The cat comes in at ground level, walks up a 27° ramp with grip ridges to a flat landing
at the door, and turns the same corner. Redesigned 2026-12-05: [TUNNEL.md](TUNNEL.md) has the reasons, the
options that were compared, and the drilling instructions for corners that are already printed.

![Exploded: box, base, ramp and roofs](renders/tunnel_legs_exploded.png)

- **Three printed pieces and two roofs.**
  - The landing box (`tunnel_body`): walls, floor and door boss, with a flat underside.
  - The base (`tunnel_base`): four pillars with flared feet under two crossing pointed vaults. The box is
    screwed onto it from inside (4 countersunk #8 self-tapping screws into the pillar heads).
  - The ramp (`tunnel_ramp`): a flat slab between two walls, down to the mouth 300 mm along from the door
    centre. It slides over two tongues on the box (4 × M4 × 16 with nuts), which carry its upper end; its lower
    end rests on the ground.
  - The main tunnel roof spans the box and the top of the ramp and screws into both. A second, lower
    roof (`tunnel_ramp_roof`) covers the rest of the ramp, sloping down under the house's eave, and tucks
    under the main roof. Both roofs are unchanged.
- **Cottage look.** The outer wall has the same horizontal siding grooves as the house, and four clear
  windows with raised trim frames: 77 × 88 mm panes (88 upright) of 2 mm polycarbonate in pockets on the inside, sealed
  with silicone. The cat can see out, and the tunnel is light inside. `tun_windows = false` or
  `tun_siding = false` leaves them out.
- **Drainage.**
  - The landing falls 1.5° towards the ramp, away from the door, and ends 1 mm above the ramp. Water
    a wet cat brings in runs onto the ramp, not into the house. There are no drain holes.
  - The ramp's grip ridges have gaps, so water runs straight down and out of the mouth.
  - The window trims have sloped sills.
- **Printing.** The default 5 mm brim: every piece lies on a broad flat face.
  - The box prints floor down (91 % of its footprint on the bed), with Bambu's tree (auto) supports under its
    window heads (set on the part in the project file).
  - The base prints **upside down**, on its flat top (78 %), so the vaults have no overhang. 5 % infill.
  - The ramp prints **lying on its slab** (75 %), tilted 27° so its walls stay upright. Its two window heads
    have built-in breakaway combs: snip the tabs and twist them out.
  - `python3 -I tools/overhang_check.py stl/<part>.stl` lists what overhangs are left in a part.
- **Rain.** Dry in every case tested (up to 43 mph), because the mouth is farther from the door. On legs
  there is no lintel over the mouth (see RAIN.md).
- **Bolting to the house.** The tunnel stands on its own feet. Four M4 × 30 hold it against the wall: on
  the door's bolt circle, 40° above and below the horizontal each side, through the box's back wall and
  boss, the house wall and the inner ring. Their heads are inside the tunnel on sealing washers, the nuts
  inside the house. The box's holes are upright slots, so nothing is forced if the ground settles.
  - Corners printed before 2026-12-05 don't have these four holes: drill them with the printed guide
    (`door_drill_jig`, see [TUNNEL.md](TUNNEL.md)).
  - The door ring's own six holes aren't used on legs. If the two side ones are drilled, plug them (M4 × 12
    with a sealing washer, or silicone); the box hides the other four.
- **Fitting.**
  1. Screw the box onto the base (4 screws, from inside the box).
  2. Run a bead of silicone round the back of the box's boss. Stand the tunnel against the house, boss in the
     cut-out round the door, and bolt it (4 × M4 × 30, inner ring inside) once its feet sit firmly.
  3. Slide the ramp over the box's tongues and bolt it (4 × M4 × 16).
  4. Set the four panes in silicone, from inside, while the roofs are off. Each pane sits in a 2.2 mm pocket in
     the inside face of the outer wall, on a 3.5 mm ledge round the opening: a cat leaning on it from inside,
     or wind on that side, presses it onto the ledge; only the silicone holds it inward, so seal it all round.
     (Unlike the house windows there is no retainer: the tunnel is a tight fit, and nothing may stick out into it
     where it could catch the cat. See [TUNNEL.md](TUNNEL.md).) For each one:
     - Snip off any support left under the window head, then wipe the pocket with isopropyl alcohol. Peel the
       film off both sides of the pane.
     - Run a thin, even bead of clear neutral-cure silicone round the ledge, about 2 mm from the opening's
       edge, so it doesn't squeeze into view. Not acetoxy (vinegar-smelling) silicone: it can craze
       polycarbonate.
     - Press the pane into the pocket, centred, and hold it a few seconds so the bead spreads into an unbroken
       seal.
     - Fill the gap round the pane's edge (about 0.8 mm at the sides) with a small bead and smooth it with a wet
       finger: this locks the pane in.
     - Tape the pane in place with painter's tape until the silicone cures, about 24 hours: on wet silicone a
       pane can slide down its pocket.
     - Once cured, look from outside for gaps in the seal and fill any from outside.
  5. Screw on both roofs (8 roofing screws).

## Printed support brackets (optional)

`support_bracket` is a printable replacement for the two steel shelf brackets: an L-section triangle with a
300 mm arm and a 200 mm upright, the same bolt and screw positions as the steel ones, and no drilling.
Set `brackets = "printed"` to see them in the assembly.

- **Print them lying on the web**, as exported, so the arm, upright and diagonal are all loaded along their
  layers, never across them. Use **6 walls, 40 % gyroid infill and 6 top and bottom layers** (the
  included `release/cat_cottage_H2D_printed_brackets.3mf` already has these). Each takes about 301 g and
  5.4 h with its 0.6 mm profile.
- **Strength.** At the 20 kg design load, on the far side of the floor, the highest stress is about 7.5 MPa, and
  under everyday load (house plus a resting cat) about 1–2 MPa. ASA's allowable stress for a short load is
  about 10 MPa for a light-coloured part, less for a darker one (see
  [STRUCTURAL.md](STRUCTURAL.md#2b-printed-support-brackets)).
- **Heat.** ASA creeps slowly when hot and loaded, and the brackets carry the house's weight all the time.
  Print them in a light colour (white or the wall grey, not the green trim of the renders), keep them in shade
  under the house where possible, and check after the first hot month that the arm hasn't sagged (a level on
  the floor is enough). If it has dropped more than 3 mm, swap to steel.
- **When to choose steel instead:** a heavier cat (over 7 kg), two cats, or a spot in full afternoon sun.

## Escape hatch

![Back, with the escape hatch](renders/assembly_back.png)

A second way out, in the back wall opposite the door, so a cat can't be cornered inside. It is a 140 × 140 mm
opening with a flap hung from a pin at the top. The flap sits *outside* its frame and overlaps it by 10 mm
all round, so:

- **It only opens outwards.** From inside, a push swings it up and out. From outside, pushing only presses
  it harder against the frame, and the flap sits recessed 14 mm between side cheeks under a hood, so there is
  no edge to grab.
- **Wind can't blow through it.** Shut, the flap hangs 0.5 mm clear of the foam tape on the sides and bottom,
  overlapping the opening by 15 mm all round; wind from outside presses it onto the tape and seals it. Suction from wind passing the house is held by two pairs of small magnets at the bottom. The pull
  is enough for an ordinary gusty storm and still easy for a cat to push. If it rattles in your spot, swap to
  8 × 3 mm magnets (set `hatch_magnet = [8.3, 3.2]` and reprint the frame and flap). The hood and cheeks keep rain and side wind off the flap's edges.
- **Leave room behind it.** The flap swings out about 15 cm. If the house stands near a wall, keep the back
  15 cm or more away.

Turn it off with `hatch = false`. It sits in the back-left corner module; `hatch_x` moves it.

## Is the cat home?

Every window is real and glazed: the two on the lid-side wall when mounted, all four when the house stands
on legs. Each is 70 × 90 mm, with the decorative mullions on the outside. They sit under the 50 mm eave
with sloped sills, and from either one you can see the cushion. Each pane sits in a pocket inside the wall
and is sealed with silicone. `peek_all = false` glazes only the front window on the lid side, and
`peek_window = false` none.

Without looking in at all: a small battery presence sensor (a mmWave sensor that sees a sleeping cat, or
a PIR motion sensor) can be stuck under the ridge on the inside of the fixed slope. Pick one that runs on
batteries and talks to your phone. Nothing in the house needs to change for that.


## Strength

Rain: see [RAIN.md](RAIN.md) for a driven-rain check. The door is the only real way in, when wind blows
rain straight at it. Fit the optional entrance tunnel, or face the door away from the usual storm wind.

Checked by hand for a 20 kg load: on the floor, on the roof and on the ledge, standing on legs or mounted.
See [STRUCTURAL.md](STRUCTURAL.md). In short: on its legs it is fine as printed, but it must be anchored
against wind. **Mounted, it needs the two brackets underneath** (steel, or the printed ones). Do the proof test
before first use.

Nothing holds the ridge up between the two gables. If it sags in the proof test, or from the start if cats will
sit on the roof, fit the optional ridge beam (`ridge_beam` and 2 × `ridge_beam_end`, three flat prints; set
`ridge_beam = true` to see it): it hangs under the fixed slope's ridge edge from the two gable seam flanges, two
bolts at each, and four short screws tie the fixed panels down to it. Instead of printing it, a 430 × 65 × 3 mm aluminium flat bar on
edge works too (see [STRUCTURAL.md](STRUCTURAL.md#4b-ridge-at-mid-span)).

## Placing it in Florida

- Put it in shade if you can. Face the entrance away from the prevailing wind and rain, and away from
  sprinklers.
- On the ground, the legs have wide 84 mm feet (`leg_foot_d`), about 9 times the old foot's area, so they
  don't sink into sand. Pavers or gravel under them still help the floor drain and stay dry.
- **Anchor it.** On its legs the house weighs only about 5–6 kg: an estimated 25 mph gust can slide it and
  35 mph tip it, well within a Florida thunderstorm. Fix each corner foot to a paver or an earth anchor
  (assembly step 12, and [STRUCTURAL.md](STRUCTURAL.md#10-on-legs-wind-and-anchoring)).
- **Hurricane watch:** bring it inside, or at least take the roof off and store it. A mounted house with its
  anti-lift screws, or an anchored house on legs, will ride out ordinary summer storms, not a hurricane.
  For a strong storm short of that, strap the lid down (see [Opening the roof](#opening-the-roof)).
- Once a year, check the screws and straps, clear the drain holes and louvres, and wash it with mild soap.
  Avoid solvents on ASA.

## Notes

- Target printer: Bambu Lab H2D, single-nozzle build volume 325 × 320 × 325 mm (dual-nozzle printing
  shrinks X to 300 mm). The file checks every part against `bed`.
- Made with OpenSCAD 2021.01, no libraries.

## Contributing

Open an issue first: a print or fit problem, or a change you'd like (the issue forms ask for what's needed).
Then send a pull request that links it (`Closes #12`); a check fails a pull request that links no issue. `main`
is protected: every pull request needs the owner's review before it is merged.

## Licence

Cat Cottage is licensed under [Creative Commons Attribution-NonCommercial-ShareAlike 4.0
International (CC BY-NC-SA 4.0)](https://creativecommons.org/licenses/by-nc-sa/4.0/). You may print it,
share it and remix it with credit. You may not use it commercially, and remixes must use the same licence.
