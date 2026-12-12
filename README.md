# Cat Cottage: a 3D-printable outdoor cat house

A parametric outdoor cat house in plain OpenSCAD, sized for a cat of about 5 kg. It looks like a small
cottage, with lap siding, board-and-batten gables, shuttered windows, a fish-scale shingle roof, and a
round entrance with a hood and step. It is built for Florida weather: UV, heat, humidity and
hurricane-season rain. Every part fits a **Bambu Lab H2D** (or an H2S) on a single nozzle (325 × 320 × 325 mm).
The house itself prints in ASA. The optional pane-cutting guides need ASA-CF and a hardened nozzle, and the
optional mesh mat and magnet boots print in TPU 95A. Most supports are built into the parts as breakaway
combs. Bambu's tree supports, already set in the project files, are used on only two house parts, the ridge
caps and the on-legs tunnel's landing box, and on the hinge test coupon.

Source, issues and pull requests: https://github.com/nijaba/cat-house. Free to print, share and remix
under CC BY-NC-SA 4.0 (see [Licence](#licence)). Contributions are welcome: see [Contributing](#contributing).

![The finished house on its legs, door side](photos/door_side.jpg)

*A finished house: on legs with the door surround, magnet boots (yellow) on the feet. More photos in
[photos/](photos/).*

![Front](renders/assembly_front.png)

| Gable end | Exploded |
|---|---|
| ![Gable](renders/assembly_front_gable.png) | ![Exploded](renders/exploded.png) |

| Fence mount | Tree mount |
|---|---|
| ![Fence](renders/assembly_fence_mount.png) | ![Tree](renders/assembly_tree_mount.png) |

![Landing ledge](renders/landing.png)

## Quick start

1. **Choose a build:** on legs; on legs with the entrance tunnel; mounted on a fence, post or wall; or mounted
   on a tree (each mounted build with or without a tunnel). See [How it is built](#how-it-is-built).
   Built and in use: the house on legs with the door surround, ridge beam, prop rod, mesh mat and magnet boots.
   Not yet printed or fitted: the mounted build, the printed brackets and both entrance tunnels; if you build
   one, please report how it fits (see [Contributing](#contributing)).
2. **Buy** the filament ([How much ASA to buy](#how-much-asa-to-buy)), the hardware
   ([Hardware](#hardware-all-stainless-steel-a2304-or-better-a4316), with
   [Shopping list](#shopping-list-totals-per-build)) and the [tools](#tools).
3. **Print the house** with the project file for your build, plate by plate, in order
   ([Print order](#print-order)). Plates 1 and 2 are the test prints ([Test print first](#test-print-first)).
   Each plate prints with one filament, so the files work in one colour or in three ([Colours](#colours)).
   - on legs: `release/cat_cottage_H2D_on_legs.3mf`, plus `cat_cottage_H2D_on_legs_tunnel.3mf` for the tunnel;
   - mounted: `release/cat_cottage_H2D_mounted.3mf`, plus `cat_cottage_H2D_mounted_tunnel.3mf` for a tunnel;
   - the prop rod is a plate of each build file; the ridge beam and the printed brackets are optional plates;
   - optional, any build: `cat_cottage_H2D_pane_jig.3mf` (ASA-CF), `cat_cottage_H2D_cushion_mat.3mf` and
     `cat_cottage_H2D_magnet_boot.3mf` (TPU).
4. **Cut the window panes** ([Cutting the window panes](#cutting-the-window-panes)).
5. **Assemble** ([Assembly](#assembly), steps 1–13).
6. **Do the proof test** in [STRUCTURAL.md](STRUCTURAL.md#proof-test-before-first-use) before letting the cat in.

## The cushion it is sized for

The defaults assume a **40 × 40 cm (16 in) square cushion or a 40 cm round pet bed**, up to about 10 cm
thick. The interior is 43 × 43 cm at the floor. That leaves 41 cm between the seam flanges, so a 40 cm bed
drops in with a little room. Inside height is 18 cm at the side walls and 30 cm under the ridge.

The cushion cannot pass through the 16 cm door. Instead, the left roof slope (left and right are as you stand
outside facing the door) opens like a lid (see [Opening the roof](#opening-the-roof)).

For a different cushion, change `cushion_w`, `cushion_d` and `wall_h` in the **Cushion and interior**
group. The file stops with an error if a part would no longer fit the bed. Up to about 41 cm still fits;
for a 45 cm bed, set `pitch = 25` and `eave_ov = 35` so the corner modules and roof panels still fit.

## How it is built

- **Four corner modules.** Each prints upright and carries a quarter of the floor, half a front or back
  wall with half its gable, and half a side wall. They are up to 239 × 236 × 320 mm. At each seam, inner flanges
  bolt together. A printed batten covers the outside joint so rain can't run into it, and four bowtie
  (dovetail) keys lock the floor quarters together, one across each floor seam.
- **Four roof panels.** Each prints flat, with the shingles on top. The front and back panels on each
  slope bolt together along a standing seam, under a printed seam cap. The fixed slope screws down into the
  gable walls and into corbels under the eaves. The other slope is a hinged lid held shut by two
  latch hooks.
- **Two ridge caps and a saddle** over the joint between them.
- **Door surround** (hood, step and keystone) and an **inner ring**, which clamp the wall between them.
- **Four legs and a centre leg**, with wide 84 mm feet for sand or soil. They hold the floor 60 mm off the
  ground.
- **Prop rod**, which folds down along the lid-side wall and holds the open lid at about 100°.
- **Optional entrance tunnel** with a corner, which keeps wind-driven rain off the cushion (see
  [Entrance tunnel](#entrance-tunnel-optional)).
- **Optional mount**, chosen with `mount = "none" | "tree" | "fence"`. It goes on a long (eave) wall,
  the right one by default (`mount_side = "right" | "left"`). That leaves the door in the front gable, on
  the side next to the post or trunk, so a cat coming along the fence or down the tree can reach it.
  - The house carries a **house cleat** (top) and a **standoff** (bottom). It hangs on a 45° French cleat,
    then 4 lock screws, driven from inside, fix it to the mounting surface.
  - *fence*: the **post cleat** (`fence_post_cleat`) screws to a fence post, rail or wall.
  - *tree*: the **tree plate** (the post cleat's profile on a tall backing board) straps to the trunk with 3
    ratchet straps or hose clamps. A V-groove on its back centres it on the trunk.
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

### Words used in this guide

**Left and right** are always as you stand outside the house facing the door. With the default layout the
left roof slope is the lid, the right slope is fixed, and a mount goes on the right-hand wall.

![Part names on the closed house, seen from the front: lid, fixed slope, seam cap, standing seam, ridge caps, saddle, hinge knuckles, latch, gable, door surround hood and step; inset: the eave corbel](renders/glossary.png)

| Word | Meaning |
|---|---|
| Batten | The printed vertical strip on the outside of each wall seam, which covers the joint between two corner modules. |
| Bonded sealing washer | A steel washer with an EPDM rubber face bonded to it. Squashed under a screw or bolt head, it seals the hole. The roofing screws come with one. |
| Boss | A raised round pad round a screw or bolt hole. |
| Bowtie key | The printed dovetail-shaped key (`bowtie_key`) that locks two floor quarters together across a floor seam. |
| Corbel | A deep rib under the wall plate, at the eave, that the fixed slope's eave screws go into. |
| Elephant's foot | The slight bulge of the first layers at the bottom of a print. |
| Fixed slope, lid | The right roof slope is screwed down (the fixed slope). The left slope, with the ridge caps, swings open on the hinge (the lid). |
| French cleat | Two strips with matching 45° bevels; one hooks down behind the other and holds by its weight. |
| Gable, gable rafters | The triangular top of the front and back walls; its two sloping top edges (the gable rafters) carry the roof. |
| Hinge knuckles, stop ears | The round barrels along the ridge that the hinge rod runs through, on the ridge caps and the fixed slope. The stop ears on the knuckles land on the fixed slope and stop the lid at about 117°. |
| Inner ring | The printed ring (`door_inner_ring`) inside the door; the door surround or tunnel bolts through the wall to it. |
| Landing box, landing ledge | The landing box (`tunnel_body`) is the on-legs tunnel's box at the door. The landing ledge (`landing`) is the mounted house's shelf along the front wall. |
| Latch hook, latch keeper | The keeper (`latch_keeper`), screwed under the lid's gable overhang, carries a pin. The latch hook (`latch_hook`), bolted to the gable wall below it, turns down over the pin to hold the lid shut. |
| Nyloc | A lock nut with a nylon insert, which stops it working loose. |
| Ridge caps, saddle | The two printed caps along the top of the roof (`ridge_pair`, printed as one piece; `ridge_front` and `ridge_back` are the same caps as separate files), part of the lid, and the small saddle (`ridge_saddle`) over the joint between them. |
| Seam flanges | The inner flanges along each wall seam, which bolt the corner modules together. |
| Standing seam, upstand, seam cap | Along the joint between the front and back panels of a slope, each panel has a raised rib (an upstand). The two upstands bolt together into a standing seam, under a printed U-shaped seam cap. |
| Wall plate (eave plate) | The top edge of a side wall, under the eave, where a roof slope rests. |

### Weather details

- **Rain.** The roof overhangs 70 mm at the front, 35 mm at the back and 50 mm at the sides. Shingles
  shed water downslope. Each standing seam is sealed with silicone between its two upstands and covered by a
  printed seam cap, so rain can't reach the joint from above. The ridge caps cover the ridge, and battens cover
  the wall seams. The entrance is shielded by the roof overhang, a 45 mm hood and a 40 mm sill, and its step
  slopes outward. [RAIN.md](RAIN.md) has a driven-rain check: the door is the only real way in, when wind
  blows rain straight at it. Fit the optional entrance tunnel, or face the door away from the usual storm wind.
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
| `build.sh` | Exports the parts of `cat_house.scad` to `stl/` and renders the previews in `renders/`. Run `./build.sh` (about 2 minutes). It doesn't build `stl/test/`, `stl/jig/`, the cushion mat tiles (`stl/cushion_mat_tile.stl` and `stl/cushion_mat_tile_mirrored.stl`), the screw caps (`stl/screw_cap_*.stl`) or the magnet boot (`stl/magnet_boot.stl`): those come from `tools/test_coupons.scad`, `tools/breakaway_test.scad`, `tools/pane_jig.scad`, `tools/cushion_mat.scad`, `tools/screw_caps.scad` and `tools/magnet_boot.scad`. |
| `stl/` | One STL per part with the default settings, already in print orientation. |
| `renders/` | The preview images and the labelled assembly pictures. |
| `photos/` | Photos of a printed house. |
| `release/` | Ready-made Bambu Studio project files for the H2D with the 0.6 mm nozzle: one per build (`on_legs`, `mounted`), with the test prints, the prop rod and the optional ridge beam and printed brackets as plates; one per tunnel (`on_legs_tunnel`, `mounted_tunnel`); and the optional pane guides (ASA-CF), cushion mat and magnet boots (TPU). The four ASA files hold three filaments, grey walls, white roof and green trim, and each plate prints with one of them. |
| `STRUCTURAL.md`, `RAIN.md` | Strength checks for a 20 kg load and for wind, and the driven-rain check. |
| `TUNNEL.md` | Design notes for the on-legs entrance tunnel. |
| `RETROFITS.md` | Fixes for houses printed from files older than v1.0.0, and the design history. A new build doesn't need it. |
| `tools/` | The rain test, the test-print coupons, the pane-cutting guides (`pane_jig.scad`, STLs in `stl/jig/`), the cushion mat (`cushion_mat.scad`), the TPU screw caps (`screw_caps.scad`), the magnet boot (`magnet_boot.scad`), the plate names for the project files (`name_plates.py`), and the scripts that build the slicer profiles and assemble, fix and check the project files. |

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
otherwise. The `stl/` folder holds every variant; pick the tables that match your build. A quantity in
brackets is optional.

### Every build

| STL | Qty | Size | Orientation and notes |
|---|---|---|---|
| `corner_fl` | 1 | 239 × 236 × 320 | floor down (with the tunnel on a wall: `corner_fl_away`, see below) |
| `corner_bl` | 1 | 239 × 225 × 320 | floor down; carries the escape-hatch opening |
| `roof_fl`, `roof_bl` | 1 each | 311 × 272 × 26 | shingles up; the lid slope (no screw pads) |
| `ridge_pair` | 1 | 72 × 157 × 272 | both ridge caps as one object: **standing on end**, built-in lattices under the knuckles, painted tree supports, 30 mm brim. `ridge_front` and `ridge_back` (72 × 57 × 272 each) are the same caps one by one, to reprint one |
| `ridge_saddle` | 1 | 55 × 50 × 25 | as exported |
| `door_inner_ring` | 1 | Ø208 × 4 | the inner ring: flat |
| `bowtie_key` | 4 | 54 × 35 × 13 | flat, upside down (the wide stopper on the bed) |
| `latch_keeper`, `latch_keeper_mirrored` | 1 each | 55 × 45 × 14 | wall side down, pin up. The plain one goes on the gable where the lid is on your left as you face it from outside (the front, unless the lid is on the right); the mirrored one on the other gable |
| `latch_hook`, `latch_hook_mirrored` | 1 each | 32 × 31 × 10.5 | back down (the track in its back is bridged, 12 mm at most); with the keeper of the same name |
| `prop_rod` | 1 | 338 × 14 × 14 | the lid's prop rod (see [assembly step 11](#assembly)): lying flat on the bed's diagonal, the notch near its head facing down (the neck bridges it, about 6 mm); solid (100 % infill) in the project files, or at least 4 walls. Check the printed rod lies flat (gap under 1 mm) before fitting |
| `prop_socket` | (1) | 77 × 48 × 30 | optional: without it the rod's head rests against the lid's underside, held by the lid's weight; the socket stops the head sliding off if the lid is pushed. Lid face down, its two screw ears on the bed; no supports (the lip that catches the rod's head grows up out of the socket's wall at 47°) |
| `prop_bracket` | 1 | 35 × 26 × 71 | as exported: it stands tilted about 19° on a bevelled foot, so nothing overhangs; no supports |
| `prop_clip` | 1 | 32 × 62 × 14 | standing on one end, as exported |
| `hatch_frame` | 1 | 170 × 174 × 43 | wall side down, hood and cheeks up |
| `hatch_flap` | 1 | 157 × 164 × 11.5 | inside face down |
| `ridge_beam` | (1) | 304 × 304 × 62 | optional ridge beam under the fixed slope (see [Ridge beam](#ridge-beam-optional)): flat, on the bed's diagonal, no supports |
| `ridge_beam_end` | (2) | 51 × 63 × 5 | with `ridge_beam`: flat; front and back are the same part turned over |
| `ridge_beam_spacer` | (1) | 76 × 16 × 7.8 | only if the fixed slope sits above the beam's tabs: four spacers, flat, set `rb_spacer` to the gap you measure less 0.2 mm |
| `screw_cap_roofing_base`, `_cap` | (10 each) | base 15.9 × 3.6, cap 18.3 × 7.7 | optional, **untested** (not yet printed; no project file), TPU: a cap over each roofing screw on the fixed slope (and the 4 keeper and 8 tunnel-roof screws if you like). The base, stiff TPU (64D–68D), goes under the screw head on top of the bonded washer; the cap, TPU 95A, snaps onto it, top down. Buy both TPUs only for these. See [Screw caps](#screw-caps-optional-untested) |
| `screw_cap_m4_base`, `_cap` | (4 each) | base 15.5 × 3.6, cap 17.9 × 6.4 | the same, for the ridge beam's 4 bolts; untested |
| `magnet_boot` | (5) | Ø88.8 × 13.6 | optional, TPU 95A: one per foot, to stand the house on a steel table. Floor down, no supports, no brim; magnets dropped in at a print pause. See [Magnet boots](#magnet-boots-optional-for-a-steel-table) |

### On legs

| STL | Qty | Size | Orientation and notes |
|---|---|---|---|
| `corner_fr`, `corner_br` | 1 each | 227 × 236 × 320, 227 × 225 × 320 | floor down; windows on both sides |
| `roof_fr`, `roof_br` | 1 each | 315 × 272 × 26 | shingles up; the fixed slope, with the hinge knuckles |
| `seam_cap` | 2 | 260 × 13 × 19 | top down, open side up |
| `leg` | 4 | Ø84 × 60 | wide foot down (`leg_foot_d = 0` for a narrow foot), 6 mm brim |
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
| `fence_post_cleat` | 1 | 300 × 58 × 26 | the post cleat: post, fence or wall |
| `tree_plate` | 1 | 300 × 308 × 51 | trunk side down; instead of `fence_post_cleat` for a tree |
| `landing` | 1 | 241 × 101 × 51 | the landing ledge: walking surface down |
| `door_surround_mount` | 1 | Ø216 × 50 | flange down; no step, the landing ledge replaces it; not with the tunnel |
| `support_bracket` | 2 | 200 × 300 × 36 | optional, instead of steel shelf brackets: web down, 6 walls, 40 % infill |

### Entrance tunnel (optional, replaces the door surround)

| Build | STL | Qty | Size | Orientation and notes |
|---|---|---|---|---|
| On legs | `tunnel_body` | 1 | 192 × 164 × 183 | the landing box; floor down |
| | `tunnel_base` | 1 | 198 × 180 × 108 | four pillars and two vaults under the landing box; **upside down**, flat top on the bed, 5 % infill |
| | `tunnel_ramp` | 1 | 306 × 161 × 169 | the ramp; lying on its slab, as exported |
| | `tunnel_roof` | 1 | 256 × 176 × 16 | shingles up |
| | `tunnel_ramp_roof` | 1 | 173 × 176 × 9 | shingles up |
| Mounted on a post or tree | `tunnel_body_mount` | 1 | 240 × 161 × 178 | the tunnel body; floor down |
| | `tunnel_roof` | 1 | 256 × 176 × 16 | shingles up |
| Mounted on a wall | `tunnel_body_away`, `tunnel_roof_away` | 1 each | 240 × 161 × 178, 256 × 176 × 16 | the tunnel on the free side of the door |
| | `landing_away` | 1 | 292 × 101 × 58 | instead of `landing`: runs past the corner as a porch |
| | `corner_fl_away` | 1 | 239 × 236 × 320 | instead of `corner_fl`: has the landing ledge's bolt holes |

### How much ASA to buy

These weights and times are Bambu Studio slices of the project files in `release/` (2026-12-12), which all use
the 0.6 mm nozzle: "0.30mm Standard @BBL H2D 0.6 nozzle", 4 walls (3 for the corner modules), 5 top and
5 bottom layers, 15 % gyroid infill, a 5 mm brim (other widths where the brim rule below says so), Bambu ASA on
the textured PEI plate. The times include each plate's start-up, heating and calibration, about 17 minutes a
plate. A 0.4 mm nozzle uses less filament but takes about 40 % longer: the on-legs house with its tunnel
sliced at about 5.7 kg and 180 h with the 0.4 mm nozzle (2026-11-26, 4 walls everywhere), against 6.9 kg and 130 h here.

Each build is the plates listed for it in [Print order](#print-order): the test prints, the house and the prop
rod. "Buy" is the need plus about 10 % for a failed print or two and the purge lines, rounded up to whole 1 kg
spools.

| Build | Filament | Print time | Buy, one colour |
|---|---|---|---|
| On its legs (no mount), `on_legs` plates 1–17 | 5.66 kg | ≈ 107 h | **7 spools** |
| On its legs with the entrance tunnel, `on_legs` plates 1–16 and `on_legs_tunnel` | 6.93 kg | ≈ 130 h | **8 spools** |
| Fence, post or wall mount + landing ledge, `mounted` plates 1–20 | 5.90 kg | ≈ 111 h | **7 spools** |
| Tree mount + landing ledge, `mounted` plates 1–19 and 21 | 6.61 kg | ≈ 124 h | **8 spools** |
| Fence or post mount with the tunnel | 6.51 kg | ≈ 121 h | **8 spools** |
| Tree mount with the tunnel | 7.21 kg | ≈ 134 h | **8 spools** |
| Wall mount with the tunnel (wall layout) | 6.55 kg | ≈ 122 h | **8 spools** |
| Ridge beam (optional, beam and 2 end plates), the last plate | +0.16 kg | +≈ 3 h | from the green leftover |
| Printed support brackets (optional, 2; 6 walls, 40 % infill), `mounted` plates 22–23 | +0.60 kg | +≈ 11.3 h | add 1 spool |

### Colours

The four ASA project files each hold three filaments: **1 grey** (#A7ABAD), **2 white**, **3 green** (#00A6A0).
Each plate prints with one of them, so a plate never changes filament part-way through. When you send a plate,
Bambu Studio asks which spool its filament prints from: for a one-colour house, pick the same spool every time.

- **Grey, the walls:** the corner modules and the breakaway test; mounted, also the landing ledge, the cleats,
  the tree plate and the printed brackets. These carry the house's weight, and [STRUCTURAL.md](STRUCTURAL.md)
  asks for a light colour on them.
- **White, the roof:** the roof panels, the tunnel roofs and the test coupons.
- **Green, the trim:** the ridge caps, saddle, seam caps, keys, latches, window retainers, hatch, inner ring,
  door surround, legs, prop rod, ridge beam and the tunnel bodies.

Each colour has its own leftover, so three colours take more spools than one:

| Colour | On legs | On legs, with the tunnel | Fence or post + ledge | Tree + ledge |
|---|---|---|---|---|
| Grey | 2.64 kg → 3 spools | 2.64 kg → 3 spools | 3.31 kg → 4 spools | 4.02 kg → 5 spools |
| White | 1.77 kg → 2 spools | 2.14 kg → 3 spools | 1.67 kg → 2 spools | 1.67 kg → 2 spools |
| Green | 1.25 kg → 2 spools | 2.16 kg → 3 spools | 0.93 kg → 2 spools | 0.93 kg → 2 spools |
| In all | 7 spools | 9 spools | 8 spools | 9 spools |

A mounted tunnel adds 0.54 kg of green (tunnel body) and 0.22 kg of white (its roof), less the 0.14 kg green
door surround; the wall layout's corner and landing ledge replace the plain ones in grey. The ridge beam's
0.16 kg comes out of the green leftover; the printed brackets add 0.60 kg of grey.

Three grey spools hold the four corners only with the AMS switching to the next spool part-way through a corner,
and only at 3 walls.

The heaviest single prints are the tree plate (836 g, about 15 h) and the corner modules, 640–690 g each with
3 walls. Start each of them on a full spool, or keep a second spool of the same ASA loaded: with the AMS's
auto-refill it takes over if the first runs out. The margins above cover a failed print or two and the purge
lines. They don't cover a full reprint of a corner module.

## Material and print settings

**Use ASA.** It holds up to Florida sun and heat: it keeps its colour and strength under UV, and it softens
only near 95–100 °C. PLA softens at about 55 °C, a temperature a dark part reaches in summer sun. PETG is
UV-tolerant but creeps under constant load and turns chalky, so treat it as a short-term stand-in only.
Pick light colours, because a white or pale roof runs much cooler than a dark one. The renders and project
files use a white roof, grey walls and green trim; the walls take more sun than the trim, so they get the
lighter of the two.

Starting settings for Bambu Studio (generic ASA profile on the H2D):

- Nozzle 0.4 mm at 0.20 mm layers, or **0.6 mm at 0.30 mm** (about 30 % less time, more filament; every
  project file in `release/` uses 0.6)
- 4 walls, 5 top and 5 bottom layers, 15–20 % gyroid infill
- Nozzle 260–270 °C, bed 100 °C, door closed, chamber heating on (the project files use Bambu ASA's 270 °C and a
  65 °C chamber). Keep the cooling fan low (10–30 %) except on
  bridges.
- **Let every part cool down in the closed printer.** When a plate finishes, keep the door shut and leave the
  part on the plate until the bed reads below about 40 °C (half an hour to an hour for the big parts). Only then
  open the door and flex the plate. ASA shrinks as it cools: opened hot, the outside cools faster than the
  inside, and a long part warps or splits along a layer line. A split glues back with acetone and ASA slurry
  (see [Repairing printed parts](#repairing-printed-parts)), but it is far easier not to get one. The longer and thinner the part, the more this matters: corners, roof
  panels, ridge caps and the tunnel parts.
- 5 mm outer brim on every part, because ASA warps. **Brim rule:** a part taller than 100 mm whose first
  layer covers less than 40 % of its footprint gets 8 mm, and less than 15 % gets 10 mm. The ridge caps
  (272 mm on 8 %) get 30 mm: 10 mm was not enough in testing. The on-legs tunnel's three parts all lie on
  75 % or more of their footprint, so they keep 5 mm. The legs keep 6 mm. Four parts take a narrower brim to
  fit where both of the H2D's nozzles reach: roof FR and BR 3 mm (315 mm long, 312 mm along their first
  layer, and broad-based), and the pane-cutting guides' two strips (`strip97` and `strip88`) 4 mm; the pane
  guide (`pane77`) keeps 5 mm. The project files set these on the parts themselves (`BRIM` in
  `tools/fix_3mf.py`).
- **Cooling filter on** (printer settings). ASA gives off styrene, so keep the door closed and let the
  printer filter the air. On the H2D this printer setting is the one that counts; the filament's "air
  filtration" option (on in Bambu ASA's profile, exhaust fan 70 %) applies to printers that support it.
  The project files have both switched on.
- **Supports.** Most supports are built into the parts as breakaway combs and print with them:
  - thin combs under the corner modules' window heads (70 mm), the escape-hatch top (98 mm) and the half
    door top on each front corner (35 mm, free at the seam);
  - a comb under the entrance tunnel's lintel (80 mm) on the mounted tunnel bodies, and under the two window
    heads of the on-legs tunnel's ramp. Those heads print as sloped ceilings, so their combs have a solid top
    across the head's full depth, trim included;
  - small lattices under the ridge caps' hinge knuckles and stop ears.

  Each stops one 0.30 mm layer short of the surface it holds and 1 mm from the sides, so it doesn't fuse, and
  stands on small tabs. After printing, snip the tabs with flush cutters and lift or twist the comb out. Bambu
  Studio still shades those surfaces red in its overhang preview; that's expected.

  Slicer supports (Bambu's tree supports) are used on exactly three parts, and are already set on those parts
  in the project files, so keep the files' support settings as they are:
  - the ridge caps: painted organic trees in critical regions only, on top of the built-in lattices, with the
    30 mm brim;
  - the on-legs tunnel's landing box (`tunnel_body`): tree (auto), under its window heads;
  - the hinge test coupon (`hinge_cap`): tree (auto).

  The latch keepers and the hatch flap need none.
- **Design rule for every part:** a flat underside may bridge at most 40 mm, which is Bambu's figure for ASA
  (community tests see sag start at about 40 mm), and any flat with a free end longer than about 3 mm needs
  holding up. Where a surface can be reshaped to 45° without hurting the design it is; otherwise it gets a
  breakaway comb. `print_supports = false` in `cat_house.scad` leaves the combs out, for another slicer's own
  supports.
- Dry the filament first (4 h at 65 °C) if the spool has been open in Florida humidity.

## Test print first

Before the big parts, print the test coupons, plate 1 of your build's project file (`on_legs` or `mounted`),
with the nozzle you'll use for the house: about 123 g and 3.1 h with a 0.6 mm nozzle, in white. It holds small
pieces cut from the real parts, in their real print orientation, so they show whether the joints fit on your
printer and filament. Only the hinge cap gets slicer supports, set on the part:

| Pieces | Check | If it's off, change in `cat_house.scad` |
|---|---|---|
| `seam_front`, `seam_back`, `seam_cap_slice` | Push the two upstands together and slide the cap over them. Bolt through all three with an M4 × 20. The upstands should meet flat, and the cap should slide on firmly without rocking. | `gap` (seam clearance, 0.15 per side), `seam_cap_cl` (now 0.15) |
| `hinge_panel`, `hinge_cap` | Mesh the knuckles and push an M4 rod or a long M4 bolt through. It should swing freely, and the stop ears should land at about 117°. | `hinge_gap` (0.6), `hinge_pin` (4.5 hole), `hinge_stop` (134) |
| `key_left`, `key_right`, `bowtie_key` | Press the key into both pockets: the two halves should close with no gap and no play. | the pockets' 0.15 offset and the key's size (`bowtie_key`, now drawn size) |
| `latch_hook`, `latch_keeper` | Put an M4 × 25 through a washer, the hook (head in its cup), a second washer and a nyloc. Set the keeper's pin in the hook's pocket: turning the hook down should take it over the pin and hold it, and turning it back up firmly should free it. | `latch_track_r`, `latch_nut_t` |

If something is too tight or too loose, measure the gap with a feeler gauge or calipers, change the value,
and rebuild the parts that use it with `./build.sh stl`.

### Breakaway test

Before the first corner, print the breakaway test, plate 2 of the same file (16 g, about 50 minutes, grey,
supports off). It's a 70 mm opening whose head stands on the same comb as the window heads. Snip the tabs, then
twist the comb out.

| Check | If it's off, change in `cat_house.scad` |
|---|---|
| The comb comes away by hand, without tearing the head | fused: `bk_gap` 0.3 → 0.4 (and check the slicer's layer height is 0.30) |
| The head's underside is flat between the comb's lines, sagging no more than about 0.5 mm | sagging: `bk_pitch` 7 → 5 |
| The comb's ends didn't stick to the sides of the opening | stuck: `bk_side` 1 → 1.5 |
| The comb stood up straight to the top | wobbled: open an issue (see [Contributing](#contributing)) |

The coupons' STLs are in `stl/test/`, and `tools/test_coupons.scad` makes them.

## Print order

All project files are for the H2D with a **0.6 mm nozzle**: "0.30mm Standard @BBL H2D 0.6 nozzle", 4 walls
(3 for the corners), 15 % gyroid, 5 top and bottom layers, Bambu ASA, textured PEI plate. Most supports are
built into the parts (see [Material and print settings](#material-and-print-settings)); the few slicer
supports needed are already set on their parts, so keep the files' support settings as they are. The prop rod
parts print solid and the printed brackets with 6 walls and 40 % infill, also set on the parts. Every part and
its brim stays between 25 and 325 mm across the bed, where both of the H2D's nozzles reach, and 1 mm inside its
front and back edges, so either nozzle, or an H2S, prints it. The ridge beam and the tree plate are the
exceptions: with their brims they are 315 and 310 mm wide, so on the H2D they print with the right-hand nozzle
(Bambu Studio picks it).

Print the plates in order. Plates 1 and 2 are the test prints ([Test print first](#test-print-first)). Then
print the front-left corner, and check it for warping and for the fit of its seam flanges before printing the
other three.

| Build | Plates to print (files in `release/`, names shortened from `cat_cottage_H2D_…`) |
|---|---|
| On legs | `on_legs` 1–17 |
| On legs with the entrance tunnel | `on_legs` 1–16 (skip 17, the door surround), then `on_legs_tunnel` 1–5 |
| Fence, post or wall mount | `mounted` 1–20 (skip 21, the tree plate) |
| Tree mount | `mounted` 1–19 and 21 (skip 20, the post cleat) |
| Mounted with the tunnel, post or tree | as the mount above, skipping 17 (the door surround), then `mounted_tunnel` 1–2 |
| Mounted with the tunnel, wall layout | `mounted` 1–20, skipping 3, 17 and 18, then `mounted_tunnel` 3–6 (the `_away` corner, landing ledge, tunnel body and roof) |
| Optional, any build | the ridge beam (the last plate of `on_legs` or `mounted`); `mounted` 22–23, the printed brackets, if you don't buy steel ones; `pane_jig` (ASA-CF, hardened nozzle); `cushion_mat` (TPU 95A HF); `magnet_boot` (TPU 95A) |

### The plates

| File | Plate | Parts | Colour | ASA | Time |
|---|---|---|---|---|---|
| `on_legs` | 1 | Test coupons (hinge cap with tree supports) | white | 123 g | ≈ 3.1 h |
| | 2 | Breakaway test | grey | 16 g | ≈ 50 min |
| | 3–6 | Corner FL, BL, FR, BR: **3 walls**, built-in combs under the window heads, the hatch top and the door top | grey | 640–678 g each, 2.62 kg | ≈ 11.9 h each, 47.6 h |
| | 7–10 | Roof FR, BR (3 mm brim), FL, BL | white | 405–421 g each, 1.65 kg | ≈ 7.5–7.8 h each, 30.5 h |
| | 11 | Ridge caps, standing on end: built-in lattices under the knuckles, Bambu's painted tree supports, 30 mm brim | green | 290 g | ≈ 6.5 h |
| | 12 | 4 legs, centre leg, 2 seam caps, ridge saddle, latch hooks (plain and mirrored), 1 window retainer | green | 364 g | ≈ 6.9 h |
| | 13 | Inner door ring, 3 window retainers, 4 bowtie keys | green | 123 g | ≈ 2.6 h |
| | 14 | Hatch frame, latch keepers (plain and mirrored) | green | 108 g | ≈ 2.1 h |
| | 15 | Hatch flap | green | 89 g | ≈ 1.6 h |
| | 16 | Prop rod (on the bed's diagonal), bracket, clip and the optional socket, all solid | green | 115 g | ≈ 3.8 h |
| | 17 | Door surround (skip with the tunnel) | green | 157 g | ≈ 2.7 h |
| | 18 | Ridge beam and its 2 end plates (optional; see [Ridge beam](#ridge-beam-optional)) | green | 155 g | ≈ 3 h |
| `on_legs_tunnel` | 1 | Landing box, tree (auto) supports under its window heads | green | 394 g | ≈ 6.8 h |
| | 2 | Ramp, lying on its slab | green | 404 g | ≈ 6.9 h |
| | 3 | Base, upside down, 5 % infill | green | 267 g | ≈ 4.5 h |
| | 4–5 | Tunnel roof, door section; tunnel roof, ramp | white | 219 g, 142 g | ≈ 4.3 h, 3 h |
| `mounted` | 1–2 | Test coupons, breakaway test, as in `on_legs` | white, grey | 123 g, 16 g | ≈ 3.1 h, 50 min |
| | 3–4 | Corner FL, BL, as in `on_legs` (**3 walls**) | grey | 654 g, 640 g | ≈ 11.9 h each |
| | 5–6 | Corner FR (mount), corner BR (mount) | grey | 645 g, 686 g | ≈ 11.2 h, 11.6 h |
| | 7–10 | Roof FR (mount), BR (mount), FL, BL | white | 368–405 g each, 1.55 kg | ≈ 6.9–7.5 h each, 28.7 h |
| | 11 | Ridge caps, as in `on_legs` | green | 290 g | ≈ 6.5 h |
| | 12 | Seam cap, seam cap (mount), ridge saddle, latch hooks, 2 window retainers | green | 84 g | ≈ 1.8 h |
| | 13 | Inner door ring, 4 bowtie keys | green | 90 g | ≈ 1.9 h |
| | 14–16 | Hatch frame and latch keepers; hatch flap; prop rod set, as in `on_legs` | green | 108 g, 89 g, 115 g | ≈ 2.1 h, 1.6 h, 3.8 h |
| | 17 | Door surround (mount) (skip with a tunnel) | green | 145 g | ≈ 2.5 h |
| | 18 | Landing ledge (skip with the wall tunnel) | grey | 214 g | ≈ 3.7 h |
| | 19 | House cleat and standoff | grey | 324 g | ≈ 6.5 h |
| | 20 | Post cleat: fence, post or wall (skip for a tree) | grey | 130 g | ≈ 2.7 h |
| | 21 | Tree plate (tree only) | grey | 836 g | ≈ 15 h |
| | 22–23 | Printed support brackets (optional), 6 walls, 40 % infill | grey | 302 g each | ≈ 5.7 h each |
| | 24 | Ridge beam and its 2 end plates (optional) | green | 155 g | ≈ 3 h |
| `mounted_tunnel` | 1 | Tunnel body, post or tree | green | 542 g | ≈ 8.5 h |
| | 2 | Tunnel roof, post or tree | white | 219 g | ≈ 4.3 h |
| | 3 | Corner FL, wall layout (`corner_fl_away`, instead of `mounted` plate 3), 3 walls | grey | 650 g | ≈ 11.8 h |
| | 4 | Landing ledge, wall layout (`landing_away`, instead of `mounted` plate 18) | grey | 267 g | ≈ 4.6 h |
| | 5–6 | Tunnel body and tunnel roof, wall layout | green, white | 542 g, 219 g | ≈ 8.5 h, 4.4 h |
| `pane_jig` | 1 | Guides for cutting the polycarbonate panes (see [Cutting the window panes](#cutting-the-window-panes)), in **ASA-CF**: needs a hardened nozzle | black ASA-CF | 106 g | ≈ 2.4 h |
| `cushion_mat` | 1–4 | The mesh mat under the cushion, one tile a plate (see [Mesh mat](#mesh-mat-under-the-cushion)), in **TPU 95A HF** on the **0.6 mm nozzle**, from the external spool | TPU | 85 g each, 0.34 kg | ≈ 1.8 h each, 7.2 h |
| `magnet_boot` | 1–2 | One magnet boot to check the fit, then four, each plate with a pause for the magnets (see [Magnet boots](#magnet-boots-optional-for-a-steel-table)), in **TPU 95A** | TPU | 27 g, 106 g | ≈ 1.8 h, 7 h |

In all, on legs with the tunnel, the ridge beam and the optional extras: about 7.1 kg of ASA, 0.1 kg of ASA-CF
and 0.47 kg of TPU (mat and boots), and about 151 h. The corner modules print with 3 walls instead of 4. With
0.62 mm lines that's 3 × 0.62 = 1.9 mm of shell each side, slightly more than the 4 × 0.42 mm (1.7 mm) the
strength checks assumed, and it keeps the grey within 3 spools. The other parts keep 4 walls.

- After each corner, snip the combs' tabs with flush cutters and twist the combs out (window, hatch, door).
- The tunnel's base prints upside down and its ramp lying on its slab (see
  [On legs: the ramp version](#on-legs-the-ramp-version)); snip the ramp's two window combs out afterwards.
- Each corner takes 640–690 g. Three spools hold four corners only with the AMS switching to the next grey
  spool part-way through, so keep two grey spools loaded with auto-refill on.

## Tools

- Drill (slow speed for ASA and polycarbonate), with bits of 2.8 mm (prop socket pilots), 3.5–4 mm (pane
  notches), 4.3 mm (prop bracket hole), 4.5 mm (ridge beam tab holes) and, for steel brackets, 6.5 mm.
  A drill stop, or tape on the bit, for the 4.5 mm-deep socket pilots.
- A masonry bit for the concrete screws, sized as their packet says, to anchor the legs to pavers (step 13).
- Hex keys or bits for M3, M4, M5 and M6 button and countersunk heads, and a screwdriver or driver bit for the
  roofing screws and the wood screws.
- Spanners: 5.5 mm (M3 nuts), 7 mm (M4), 8 mm (M5, mounted builds) and 10 mm (M6).
- Flush cutters, for the breakaway combs' tabs.
- Hacksaw and file, to cut and deburr the two threaded rods.
- 4 mm round file or a knife, to deburr the pane notches.
- Caulking gun and rags, for the silicone.
- Medium-strength threadlocker.
- Calipers (and a feeler gauge for the test prints).
- For the panes: a plastic-scoring knife or a sharp utility knife, a steel straightedge, clamps, and 220 grit
  sandpaper (or an ultrasonic knife or a fine-tooth saw; see
  [Cutting the window panes](#cutting-the-window-panes)).
- Isopropyl alcohol and painter's tape, for the tunnel panes.
- For the optional prop socket: 120 grit sandpaper, acetone and a small glass jar with a lid.
- A spirit level, for the mount and to check the printed brackets.
- A marker, to mark round the prop socket on the lid.
- For the proof test ([STRUCTURAL.md](STRUCTURAL.md#proof-test-before-first-use)): a 20 kg and a 10 kg weight
  (sandbags or books) and a luggage scale.

## Hardware (all stainless steel, A2/304 or better A4/316)

Stainless only: zinc-plated steel rusts and stains within a season near the coast. "Roofing screws" are
#8 × 1" (4.2 × 25 mm) pan-head self-tapping screws with bonded EPDM sealing washers.

The same hardware is listed twice. The tables below go job by job: each row says what the part is, how many,
and where it goes, for use while you assemble. The [Shopping list](#shopping-list-totals-per-build) at the end
adds them up per build, for ordering, since the same bolt or nut turns up in many rows.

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
| 6 | M4 × 25 button head + washers + nyloc nut | Door surround and inner ring (not with the tunnel: it has its own four M4 × 30) |
| 4 | M4 × 20 countersunk + washer + nyloc nut | Escape-hatch frame (heads flush in the frame, nuts inside) |
| 1 | M4 stainless threaded rod, 175 mm, + 2 acorn nuts | Escape-hatch hinge pin |
| 4 | 6 × 3 mm neodymium disc magnets (8 × 3 mm if wind lifts the flap), **epoxy-coated**, not plain nickel-plated (that rusts outdoors) | Escape-hatch catch, set in epoxy in the pockets |
| | 2-part epoxy, 5-minute or slower | Magnets (bedded and skinned over); bowtie keys if you glue them |
| 0.5 m | Closed-cell foam tape, 1.5 mm (1/16") thick, 10–13 mm (up to 1/2") wide. Check the thickness when it arrives: 3 mm or more stops the flap closing | Escape-hatch gasket, on the frame along both sides and the bottom of the opening |
| 3 m | Closed-cell EPDM foam tape, 10 × 3 mm, self-adhesive, no thicker (the roof, ridge beam and latches are sized for it) | Under the lid (gable rafters and wall plate) and under the fixed slope (gable tops) |
| 1 cartridge (about 300 mL) | Clear neutral-cure outdoor silicone | Window panes, standing seams, ridge-cap leg on the lid, wall-seam flanges, hatch frame, door surround |
| (2 m) | Butyl tape, 10–15 mm wide (optional) | Instead of silicone on the wall-seam flanges |
| (2) | M4 × 25 + washers + nyloc nut (optional) | Ridge beam: end plates to the gable seam flanges, in the 245 mm holes, in place of those two M4 × 20 seam bolts |
| (2) | M4 × 20 + 1 washer + plain nut with threadlocker (optional) | Ridge beam: end plates, in the 255 mm holes (there is no room for a longer bolt) |
| (4) | M4 × 20 + washers + nyloc nut (optional) | Ridge beam: beam to end plates |
| (4) | M4 × 25 stainless button head + M4 bonded sealing washer (steel with an EPDM face, about 10 mm across) + flat washer + nyloc nut (optional) | Ridge beam: down through the fixed slope into the tabs on its top flange |
| (1) | UV-resistant cord, about 1 m, with a stainless snap hook or small carabiner (optional) | Backup to the prop rod: ties the open lid (see [Opening the roof](#opening-the-roof)) |
| (60) | 10 × 2 mm neodymium disc magnets (optional) | Magnet boots: 12 per boot, 5 boots (see [Magnet boots](#magnet-boots-optional-for-a-steel-table)) |

### On legs

| Qty | Part | Where |
|---|---|---|
| 4 | M6 × 70 flat (countersunk) head + M6 nyloc nut | Corner legs: the nut sits in the 10 mm hex pocket under the foot, 4 mm above the ground |
| 4 | M6 × 20 flat head + plain M6 nut and threadlocker, or M6 × 25 + nyloc | Centre leg (the longer bolt ends in free air under the plate) |
| 4 | 2 mm UV-stabilised clear polycarbonate, cut to 77 × 97 mm | Window panes |
| 16 | M3 × 12 pan head + nut | Window retainers, 4 per window (one of them is the M3 × 16 listed above) |
| 4 | Anchors, one per corner foot (see [Wind and anchoring](STRUCTURAL.md#10-on-legs-wind-and-anchoring)): a concrete paver with a stainless two-hole strap and 2 stainless concrete screws, or an earth anchor with stainless wire rope and 2 wire-rope clips | Holds the house down in wind |

### Mounted

| Qty | Part | Where |
|---|---|---|
| 16 | M5 × 20 button head + washers + nyloc nut | House cleat and standoff |
| 3 | M5 × 20 button head + washers + nyloc nut | Landing ledge (heads inside the house) |
| 2 | 2 mm UV-stabilised clear polycarbonate, cut to 77 × 97 mm | Window panes |
| 8 | M3 × 12 pan head + nut | Window retainers, 4 per window (one of them is the M3 × 16 listed above) |
| 4 | 25 mm fender washers | Under the lock-screw heads, inside the house |

- **Brackets, required.** Either 2 steel shelf brackets, 12 × 8 in (305 × 200 mm), heavy duty, each rated for
  at least 45 kg, in stainless or hot-dip galvanised steel. They bolt to the floor with 4 × M6 × 25 flat
  head + washers + nuts through the centre-leg holes. Drill each bracket arm 6.5 mm at 216 and 276 mm from
  the inside face of its upright.
- **Or the printed brackets.** These take 4 × M6 × 35 flat head + washers + nuts through the arms and floor
  (the holes are printed). Add a washer under every screw head on the plastic.
- **Fence, post or wall.**
  - Post cleat: 4 × #10 × 1½" stainless countersunk screws.
  - Bracket uprights: 6 × #10 × 2".
  - Lock screws: 4 × #10 × 3" (5 × 80 mm) stainless wood screws.
- **Tree.**
  - Bracket uprights: 6 × M5 × 35 + nuts, or M5 × 40 with printed brackets. The nuts sit in pockets on the
    trunk side.
  - Lock screws into the plate: 4 × #10 × 2¼" stainless screws.
  - Straps: three 25 mm UV-resistant ratchet straps with stainless hardware, or stainless worm-drive hose
    clamps chained round the trunk.

### Entrance tunnel hardware (optional)

| Qty | Part | Where |
|---|---|---|
| 4 | M4 × 30 button head + EPDM-bonded sealing washer + washer + nyloc nut, instead of the door's six M4 × 25 | Tunnel body (on legs, the landing box) to the house, through its back wall and boss, the wall and the inner ring (head in the tunnel) |
| 4 | Roofing screws | Tunnel roof onto its tabs |
| 0.3 m | EPDM foam tape, 10 × 3 mm (from the roll above) | On the tunnel roof's upstand against the wall |
| | Silicone | Round the back of the tunnel's boss |
| *On legs, also:* | | |
| 4 | M4 × 16 button head + washers + nyloc nut | Ramp onto the landing box's tongues |
| 4 | Stainless countersunk self-tapping screw, #8 (4.2 mm) × 32 mm | Landing box onto its base, from inside |
| 4 | Roofing screws | The ramp's own roof |
| 4 | 2 mm UV-stabilised clear polycarbonate, cut to 77 × 88 mm (88 upright) | Tunnel windows, set in silicone |

### Shopping list (totals per build)

Counted from the tables above, without the optional items. "Washers" are plain M4 flat washers, counted as 2 per
bolt where a row says "washers". Mounted with the tunnel (post or tree layout): as mounted, but 4 M4 × 25 (for
the latches and the prop rod) and 4 M4 × 30 (the tunnel, in place of the door's 6 M4 × 25), 35 M4 nylocs, 59 M4
washers, 7 bonded sealing washers and 18 roofing screws.

| Item | On legs | On legs with the tunnel | Mounted (fence or tree) |
|---|---|---|---|
| M4 × 16 button head | 4 | 8 | 4 |
| M4 × 20 button head | 17 | 17 | 17 |
| M4 × 25 button head | 10 | 4 | 10 |
| M4 × 30 button head | — | 4 | — |
| M4 × 20 countersunk | 4 | 4 | 4 |
| M4 nyloc nuts | 37 | 39 | 37 |
| M4 flat washers | 67 | 67 | 67 |
| M4 washers, 9 mm OD | 2 | 2 | 2 |
| M4 bonded sealing washers | 3 | 7 | 3 |
| M4 acorn nuts | 4 | 4 | 4 |
| M4 threaded rod | 1 m (558–560 mm + 175 mm) | 1 m | 1 m |
| Roofing screws (#8 × 1", EPDM washer) | 14 | 22 | 14 |
| #8 × 32 mm countersunk self-tapping | — | 4 | — |
| M3 × 12 pan head | 15 | 15 | 7 |
| M3 × 16 pan head | 1 | 1 | 1 |
| M3 nuts | 16 | 16 | 8 |
| M5 × 20 button head + nyloc + 2 washers | — | — | 19 |
| M6 × 70 countersunk + nyloc | 4 | 4 | — |
| M6 × 20 countersunk + plain nut (or M6 × 25 + nyloc) | 4 | 4 | — |
| M6 countersunk + washers + nuts, for the brackets | — | — | 4 (M6 × 25 steel brackets, M6 × 35 printed) |
| Shelf brackets 305 × 200 mm | — | — | 2 (or print them) |
| Mount screws | — | — | fence: 4 × #10 × 1½", 6 × #10 × 2", 4 × #10 × 3"; tree: 4 × #10 × 2¼" and 6 × M5 × 35 + nuts (M5 × 40 with printed brackets) |
| 25 mm fender washers | — | — | 4 |
| Tree straps | — | — | 3 (tree only) |
| 6 × 3 mm epoxy-coated magnets | 4 | 4 | 4 |
| Polycarbonate panes, 2 mm (one 305 × 610 mm sheet) | 4 × (77 × 97) | 4 × (77 × 97) + 4 × (77 × 88) | 2 × (77 × 97) |
| Foam tape 1.5 mm / EPDM 10 × 3 mm | 0.5 m / 3 m | 0.5 m / 3 m | 0.5 m / 3 m |
| Silicone, epoxy, threadlocker | 1 cartridge, 1 pack, 1 bottle | same | same |
| Anchors | 4 | 4 | — |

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

**Pane-cutting guides** (`release/cat_cottage_H2D_pane_jig.3mf`, ASA-CF, 106 g, about 2.4 h; model in
`tools/pane_jig.scad`). ASA-CF is stiffer than ASA and shrinks about half as much, so the guides stay straight
and come out closer to size. Carbon fibre wears out brass nozzles: print it with a hardened steel one. Three
printed guides set the cut line, so nothing needs marking:

| Guide | Cut line from the edge | Use |
|---|---|---|
| `strip97` | 97 mm | Strips A and D, across the sheet |
| `strip88` | 88 mm | Strips B and C, across the sheet |
| `pane77` | 77 mm | Panes from the end of each strip. The tunnel panes are 77 × 88 mm in 78.6 × 88.6 mm pockets over a 70 × 80 mm opening, so they overlap it by 3.5 mm each side. |

![The strip97 guide hooked over the sheet's edge, its "cut this edge" side towards the rest of the sheet](renders/pane_jig.png)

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
- **Score and snap** (cleanest by hand). Clamp a steel straightedge (or a guide) on the line. Score it 6–8 times
  with a plastic-scoring knife or a sharp utility knife, then score the same line lightly twice from the other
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
need no notches.

## Mesh mat under the cushion

A TPU mat fills the floor under the cushion (`release/cat_cottage_H2D_cushion_mat.3mf`, model in
`tools/cushion_mat.scad`). It lies on the floor ribs, 2 mm thick over their tops, with fingers that reach down
between the ribs to the floor slab, and slots for the ribs, the leg and centre bosses and the bowtie keys. It has
no solid skin: the slicer prints it with no top or bottom layers, so the gyroid infill is open right through, air
moves under the cushion and water runs straight through to the drains.

![Two mat tiles in the back half of the floor, the front half bare to show the ribs, bosses and bowtie keys they fit round](renders/cushion_mat_in_house.png)

![A tile from below: the fingers that sit between the floor ribs, and the cut-outs for the bosses](renders/cushion_mat_bottom.png)

- **Four tiles**, 213.75 mm square, one per corner module, in two mirror-image pairs. The floor ribs run front
  to back in every corner, so a tile only fits where its fingers run along the ribs: a tile turned 90° would
  sit on the ribs instead of between them. The project has one plate per tile; print each once:
  - plates 1 and 3, the tile: back right, and front left (turned 180°);
  - plates 2 and 4, the mirrored tile: back left, and front right (turned 180°).

  In each corner, turn the tile so its two notches sit round the wall flanges.
- **Graded infill**, densest where the cushion sits: 20 % in the 2 mm top, then 16 %, 13 % and 10 % at the bottoms
  of the fingers (height-range modifiers in the project). 1 wall: TPU bonds well and the mat carries no real load.
- **Printed upside down**, the cushion side on the bed, so nothing overhangs.
- **0.6 mm nozzle, 0.42 mm layers** (the most it allows), the same nozzle as the rest of the house, so no hot-end
  swap. Bambu TPU 95A HF at 230 °C on the Cool Plate (set in the project file), from the external spool (TPU
  feeds badly through the AMS). About 1.8 h and
  85 g per tile. The high-flow TPU is what makes it fast: the standard TPU 90A profile is limited to 2.8 mm³/s
  (against 12), about four times slower.

The mat adds 2 mm to the floor height. It is sized for the default 430 mm interior; with another cushion size,
change `iw` in `tools/cushion_mat.scad` too.

## Assembly

Print every part and have the hardware and tools at hand first. Left and right are as you stand outside
facing the door.

![The front-left corner module from inside: the seam flanges with their bolt holes on both edges, the half door, and the floor ribs with the bowtie-key half-pockets at the floor's edges](renders/corner_fl_inside.png)

![The same corner from outside: the battens along its seam edges, the window and the half door](renders/corner_fl_outside.png)

1. **Test-fit.** Stand the four corner modules on a flat surface, push them together and check that the
   battens overlap their neighbours and that the bowtie keys drop into their pockets. Clean up any brim or
   elephant's foot on the seam faces. Then pull the corners apart again.
2. **Seal the seams.** With the corners apart, run a thin bead of silicone (or lay a strip of butyl tape) down
   the middle of one flange face of each wall seam, from the floor to the top. The battens lap their
   neighbours with no clearance, which makes a capillary path for wind-driven rain; the bead closes it behind
   them.
3. **Floor keys and seam bolts.** Push the four corners together while the silicone is wet. Drop the four
   bowtie keys into the pockets across the floor seams from above, narrow end first, and press them down until
   their wide upper part sits on the floor slab. The pockets go right through the floor; that stopper is what
   keeps a key from falling out underneath. Add a drop of epoxy if you like. Then bolt the inner flanges with
   M4 × 20 bolts, a washer each side and a nyloc: 2 per side seam (the holes at 25 and 135 mm above the floor),
   2 at the front (5 mm, below the door, and 245 mm, above it) and 3 at the back (5, 125 and 245 mm). The holes
   at 255 mm in the front and back seams are for the optional ridge beam; leave them empty. Tighten evenly so
   the battens close the outside gaps, and wipe off what squeezes out inside.

   ![A bowtie key across a floor seam, its wide stopper on the floor slab between the ribs](renders/bowtie_key_in_floor.png)

   ![The bowtie key: the wider upper part is the stopper that rests on the floor slab](renders/bowtie_key_stop.png)
4. **Legs (skip when mounted).** Drop the M6 × 70 countersunk bolts through the floor at the corners into the
   legs, with a nyloc nut in the hex pocket under each foot. Bolt the centre leg under the middle of the floor
   with 4 × M6 × 20 and threadlocker, or M6 × 25 with nylocs.

   ![A corner leg cut through its bolt: the M6 × 70 countersunk flush in the floor, the nyloc in the hex pocket under the foot](renders/leg_section.png)
5. **Windows.** First notch each pane for the four clamp bolts (see
   [Notching the house panes](#notching-the-house-panes)). Then run a thin bead of silicone round the pocket on
   the inside, press the pane in, and clamp it with the printed retainer (4 × M3 × 12, heads outside in the
   window frame, nuts in the retainer's pockets). Wipe off any silicone that squeezes out.

   ![A window from inside, pulled apart: notched pane, retainer, nuts, and the 4 × M3 × 12 from outside](renders/window_exploded.png)
6. **Escape hatch.** Set two epoxy-coated magnets into the frame's pockets and two into the flap's in 2-part
   epoxy (check the polarity so they attract), then skin each one over with a thin layer of epoxy so no metal
   shows. CA glue doesn't seal them, and a bare magnet rusts. Stick the 1/16" foam tape on the frame's face along
   both sides and the bottom of the opening, flush with its edge, and leave the top bare: just under the hinge
   the flap slides across the frame instead of lifting off it, and tape there drags on it and stops it opening
   (the hood keeps rain off that edge). Shut, the flap clears the tape by 0.5 mm, so the magnets close it; don't
   use thicker tape, or it won't close. Run a bead of silicone on the back of the frame plate along its top and
   both sides, not the bottom: water runs down the back gable onto the frame's top edge, and anything that gets
   behind it can still drain out underneath. Bolt the frame over the back-wall opening (4 × M4 × 20 countersunk
   from outside, nuts inside). Hang the flap between the cheeks on the M4 rod and cap it with acorn nuts.
7. **Door.** With the optional entrance tunnel, skip this step and fit the tunnel instead (see
   [Entrance tunnel](#entrance-tunnel-optional)). On legs, fit the tunnel last, after step 13, with the house
   standing where it will stay. The front wall has ten holes round the door; the surround uses six of them,
   with or without its step (`door_surround` on legs, `door_surround_mount` with the landing ledge). First fill
   the two holes 60° below the horizontal with silicone: on legs they are right behind the step, and mounted the
   landing ledge stands in front of one of them. The surround's bottom pair goes in the holes 40° below the
   horizontal each side.

   Run a bead of silicone on the back of the door surround's flange round its top half, leaving the bottom half
   open to drain. Hold the surround outside with the hood on top, and the inner ring inside. Bolt them through
   the wall with 6 × M4 × 25. The bolts also lock the front seam.

   ![On legs: the surround's six bolt holes, the two unused holes 60° below the horizontal (fill with silicone), and the tunnel's holes at ±40°](renders/door_bolts.png)

   ![Mounted: the same six holes as on legs, the two unused holes 60° below the horizontal (fill with silicone), and the landing ledge's plate in front of one of them](renders/door_bolts_mount.png)
8. **Roof.**
   - **8a. Join the panels.** On each slope, run a continuous bead of neutral-cure silicone down one face of the
     standing seam's upstand, push the front and back panels together, slide the seam cap over the rib from the
     eave end, and bolt cap and seam together (3 × M4 × 20). Carry the bead on past the seam's top end to the
     panels' ridge edge, so the short plain stretch under the ridge caps is sealed too. Wipe off the excess.
     The cap ends 8 mm short of the upstands' top end, so the lid's ridge caps clear it as the lid opens. Over
     that bare stretch run a silicone fillet along the joint between the upstands, up to 4 mm short of their
     end, about 5 mm wide and no more than 1 mm proud, and seal the cap's top end.

     ![A standing seam cut across at a bolt: the two upstands, the silicone bead, the seam cap and the M4 × 20; inset: bolted up](renders/roof_seam_section.png)
   - **8b. Fix the right slope.** For a mounted build, bolt the house cleat and the standoff to the right-hand
     wall first (step 12): one end of each bolt is inside the house, and that wall is easier to reach before
     this slope goes on. Stick a strip of the EPDM foam tape along the tops of the right-hand gable
     rafters, as on the lid side (step 8c). Set the slope so its eave overhangs evenly and drive its 10 roofing
     screws through the bosses into the pilot holes (3 into each gable top, 2 into the eave corbels per panel).
     Snug them so the EPDM washers just compress; don't crush them. If you fit the optional
     [ridge beam](#ridge-beam-optional), fit it now, before the lid goes on.

     ![The right slope from above: its 10 roofing screws, 3 into each gable top and 2 into the eave corbels per panel](renders/fixed_slope_screws.png)
   - **8c. Set the lid in place.** Stick the EPDM foam tape along the tops of the left-hand gable rafters and
     the left wall plate, then set the left slope (the lid) on it; don't screw it down.
9. **Ridge and hinge.** Run a bead of silicone along the lid's ridge edge where the caps' left leg will sit.
   The caps never come apart from the lid again, and the bead stops storm wind pushing water up under the leg.
   Lay the two ridge caps along the peak so their knuckles mesh with the knuckles on the right slope. Slide one
   M4 rod, cut to 558–560 mm, through all the knuckles from one gable end, so it runs through both caps and
   stands about 7.5 mm proud at each end of the roof. Put a washer and an acorn nut on each end. Don't clamp:
   the washers bear on the ends of the lid's caps, which turn with the lid. Run each acorn nut on until it
   bottoms on the rod (or lock it with threadlocker) and leave about 1 mm of end float. Two shorter rods butted
   at mid-ridge don't work: nothing would stop each one sliding out. Put the saddle over the joint between the
   caps, with a dab of silicone in that joint.
   Bolt the caps to the lid (left) slope only: push 4 × M4 × 16, each with a washer, down through the caps'
   left leg and the lid, and 2 × M4 × 20 through the saddle's left leg, the caps and the lid. To reach the nuts,
   lift the lid's eave and swing it open on the hinge, holding it against the caps: the bolt ends stand out of
   its underside along the ridge edge. Put a washer and a nyloc on each, tighten, and close the lid.

   ![The ridge pulled apart: hinge rod through the knuckles with a washer and acorn nut each end, the saddle and its bolts, the caps' bolts into the lid](renders/hinge_exploded.png)
10. **Latches.** Screw each latch keeper under the lid's gable overhang, pin facing out, front and back
    (2 roofing screws each, from on top of the lid, down through its bosses into the keeper). `latch_keeper`
    goes on the gable where the lid is on your left as you face it, `latch_keeper_mirrored` on the other.
    Then the latch hook in the hole below and beside each keeper, from outside in: an M4 × 25 button head, a
    washer (they sit in the hook's cup), the hook of the same name as the keeper, back to the wall, a second
    washer, a nyloc, the EPDM sealing washer, the wall, and inside a washer and a nyloc. Tighten the inner
    nyloc to clamp the bolt and seal the hole; set the outer one so the hook turns. Don't leave out the washer
    behind the hook: without it the hook locks on the pin for good.
    Close the lid and turn each hook down: it rides over the keeper's pin and draws the lid down onto the foam.
    Lifting the lid can't turn it; turning it firmly up towards the ridge frees it.

    ![The front-gable latch shut: keeper under the lid's overhang, hook on its M4 × 25; inset: turned open](renders/latch.png)

    **Check the latches.**
    - The hook should not rub the keeper's web behind it.
    - Close the lid and turn the hook down. It should ride up over the pin, draw the lid down and snap in with
      the pin about 4.5 mm deep in its pocket. The foam under the lid's gable should be squeezed to about half.
    - Lift the lid hard at the front eave. The hook must not turn, and the lid should not lift more than about
      1 mm at the latch.
    - Turn the hook firmly 75° up towards the ridge. It should come off the pin, and the lid should then lift
      freely.
    - If the hook won't close, or the lid still rattles when latched, change `latch_track_r` (now 17.25): 0.5 mm
      less draws the lid down about 0.5 mm more. Reprint the hook only.
    - Check the pin on the keeper for cracks at its base after a few openings.
11. **Prop rod.** It needs one hole, through the lid-side wall, and none through the roof.

    ![Where the bracket and the clip go: the lid-side wall from inside, the rod stowed](renders/prop_fit_wall.png)

    - **Check the parts.** Lay the rod on a flat table: it should lie flat along its length, with no gap over
      about 1 mm. If you printed the socket, hold it and slide the rod's head into its slot from the open side:
      it should go in to the end without forcing, and when you pull the rod along its length the head should
      catch on the lip, with less than 1 mm of play.
    - **Drill.** The bracket's foot goes on the inside of the lid-side wall at the back corner, nested under the
      back eave corbel, its 45° top against the corbel's underside. Hold it there; it is its own drill guide:
      drill 4.3 mm through the wall through its lower hole, square to the wall. Take it down.

      ![The bracket under the back eave corbel, with the rod's tongue between its cheeks](renders/prop_fit_bracket.png)
    - **Rod on the bracket, on the bench.** The pin goes in from the lower cheek only: past the upper cheek the
      bracket's own foot (and, on the wall, the corbel) leaves about 6.5 mm, too little for a bolt head to start
      in or a spanner to turn a nut. Press the M4 nyloc into the hex trap in the upper cheek's outer face. Put the
      rod's tongue between the cheeks, the notch at its head facing down, away from the corbel. Push the M4 × 25
      in from the lower cheek with a washer under its head and turn it into the trapped nut: snug, but free to
      swing.
    - **Bracket.** Hold the bracket and rod back in place and bolt the bracket to the wall with the other
      M4 × 25, head outside on the EPDM sealing washer and a washer, and inside a washer and the nyloc (swing the
      rod out of the way). Tighten until the sealing washer just squashes.
    - **Clip.** It goes on the front window's top retainer bolt, the one nearer the middle of the wall. Take that
      bolt out (the other three keep the pane clamped), set the clip's plate against the retainer, and put the
      M3 × 16 back in from outside, with the nut on the clip. Swing the rod down and press it into the clip: it
      snaps in.

      ![The clip on the front window's top retainer bolt, the rod snapped in](renders/prop_fit_clip.png)
    - **Socket (optional).** Without it, the rod's head rests against the lid's underside, and the lid's
      weight holds it there. The socket also stops the head sliding off if the lid is pushed. To fit it: prop
      the lid open at about 100° (a helper or a stick), swing the rod up and fit the socket on its head (the
      slot's open end faces the front gable: the head goes in towards the back gable), then press the socket
      against the lid's underside and mark round it. Take it off and solvent-weld it on: sand both faces with
      120 grit and wipe them with acetone; make a slurry of ASA scraps dissolved in acetone, as thick as cream;
      brush a thin coat on both faces, wait a minute, a second thin coat, then press the socket in place within
      its marks and hold it still for 2–5 minutes. Leave it 24 h before loading it. Then the backup screws:
      drill a 2.8 mm pilot through each ear's hole into the lid, **4.5 mm deep with a drill stop** (the lid is
      6 mm thick: any deeper and the drill comes through the roof), and drive the two #8 × 11 mm dome-head
      screws until the heads seat, not harder.
    - **Check.** Close the lid with the rod in its clip: nothing should touch. Open it, prop it and push the lid
      gently towards closed and then open: it should stay on the rod (and the head in the socket, if fitted).
12. **Mount (optional).**
    - Bolt the house cleat (top) and the standoff (bottom) to the right-hand wall (8 × M5 × 20 each), and the
      landing ledge to the front wall (3 bolts). The cleat and standoff are easier to fit before the fixed slope
      goes on (step 8b): one end of each bolt is inside the house. No legs: print and fit none of them. The
      brackets use the centre-leg holes, and the four corner-leg holes stay open as extra drains.
    - *Fence:* screw the post cleat level to the post, rail or wall, bevel up, with its high edge facing
      out.
    - *Tree:* put the bracket nuts into their pockets, then strap the tree plate to the trunk with the
      V-groove against the bark. Tension the 3 straps. Loosen them each season so the tree can grow.
    - Screw the two brackets' uprights to the post or plate, 60 mm apart and centred under where the
      cleat will be. Their arms' top edges must sit 61 mm below the bottom edge of the post cleat
      (that's where the floor's underside lands). Easiest: hang the house first and mark. Printed
      brackets go webs inward, with the open side out so a driver reaches the screws past the diagonal.
    - Hang the house on the cleat, so the house cleat's lip drops behind the post cleat. Bolt the bracket
      arms to the floor (4 × M6 × 25 through the centre-leg holes; M6 × 35 with printed brackets).
    - From inside, drive the 4 lock screws, with fender washers, through the wall into the post or plate:
      2 through the house cleat and 2 through the standoff.
    - Do the proof test in [STRUCTURAL.md](STRUCTURAL.md#proof-test-before-first-use) before letting the cat in.
13. **Anchor it (on legs).** The house on its legs is light for its size: by the estimate in
    [STRUCTURAL.md](STRUCTURAL.md#10-on-legs-wind-and-anchoring) a gust of about 25 mph can slide it and about
    34 mph can tip it over. Hold each corner foot down, with no new holes in the printed parts:
    - *On pavers:* stand each corner foot on a concrete paver (30 × 30 cm or larger), bend a stainless two-hole
      strap (a conduit strap for 1¼ in pipe fits) over the foot's cone, and fix it to the paver with two
      stainless concrete screws in drilled holes.
    - *On soil or sand:* screw an earth anchor (an auger-type tie-down) into the ground beside each corner foot,
      loop stainless wire rope round the leg just above the foot's cone, and clamp it tight to the anchor with two
      wire-rope clips. The cone stops the loop sliding up.

    With the on-legs entrance tunnel, fit it now, with the house standing where it will stay (see
    [On legs: the ramp version](#on-legs-the-ramp-version)). Then do the proof test in
    [STRUCTURAL.md](STRUCTURAL.md#proof-test-before-first-use) before letting the cat in.

## Ridge beam (optional)

Nothing holds the ridge up between the two gables (see [Strength](#strength)). The ridge beam hangs under the
fixed slope's ridge edge from the two gable seam flanges and ties the fixed panels to it at mid-span. The beam
goes under the fixed slope, whichever side that is. Fit it in assembly step 8b, with the fixed slope screwed
down and the lid not yet on. It is the last plate of the build file (plate 18 on legs, 24 mounted). With its
brim it is 315 mm wide, so on the H2D it prints with the right-hand nozzle (Bambu Studio picks it).

![The ridge beam at the back gable, cut through: seam flanges, end plate, beam, and a tab bolt down through the fixed slope](renders/ridge_beam_section.png)

1. **End plates on the beam.** Bolt the two end plates to the beam (4 × M4 × 20). Each plate goes on the
   outside of the beam's end, the face that will lie flat on the seam flange: from the ridge outwards the order
   is seam flange, end plate, beam, and the beam's top flange passes over the plate's top edge towards the fixed
   eave. Bolted the other way round, the beam sits 11 mm nearer the ridge, about 5.5 mm under the roof, and its
   tab holes come out 13 mm up the slope from their seats.
2. **Hang it.** At the front and back gable seams, take out the seam bolt at 245 mm above the floor and hang an
   end plate on each flange with an M4 × 25 in the 245 hole, and an M4 × 20 in the hole 10 mm above it, at
   255 mm (one washer under the head, a plain nut with threadlocker: a longer bolt won't go in past the
   rafter). The beam's flange sits about 2 mm higher than the gable tops, to meet the fixed slope where it rests
   on its EPDM foam tape: with the slope screwed down there is about a 0.2 mm gap. Push the beam up and tighten.
3. **Drill the roof.** Drill 4.5 mm straight up through each of the four holes in the tabs on the beam's top
   flange and out through the panel: the tab keeps the bit on its mark, and the hole comes out in a flat round
   seat on the shingles.
4. **Bolt the slope to the beam.** From the roof, push an M4 × 25 down through a bonded sealing washer, the
   panel and the tab, and fit a washer and nyloc nut under the tab. Snug them until the sealing washer just
   compresses. The bolts clamp both fixed panels to the beam across their joint at mid-span. They are 62 mm
   from the ridge line, past the lid's ridge caps and knuckles at every angle of its swing.
5. **If the panel stands clear of the tabs** (it sits higher on foam thicker than 10 × 3 mm), don't pull it
   down with the bolts: that dents the roof. Measure the gap at each tab, print `ridge_beam_spacer` with
   `rb_spacer` 0.2 mm under it, put a spacer round each bolt between tab and panel, and use M4 × 30 bolts for
   spacers over 3 mm.

Instead of printing it, a 430 × 65 × 3 mm aluminium flat bar on edge works too (see
[STRUCTURAL.md](STRUCTURAL.md#4b-ridge-at-mid-span)).

## Screw caps (optional, untested)

TPU caps over the roofing screws on the fixed slope (and the ridge beam's 4 bolts) shade the EPDM washers from
the sun. They are not yet printed or tested, and there is no project file: the STLs come from
`tools/screw_caps.scad`, and you need two TPUs, stiff TPU (64D–68D) for the bases and TPU 95A for the caps.
Measure your screws first (see the file).

Fit them once the roof is screwed down: take out one screw at a time, put a `screw_cap_*_base` on it under the
head, on top of the bonded washer, and drive it back into the same hole until the EPDM just compresses again.
Then press the cap on until it clicks. The base stays above the washer, so the EPDM still seals straight onto
the seat as before. The cap's short skirt shades the washer and stops 1 mm above the seat so water drains out.

## Magnet boots (optional, for a steel table)

![A magnet boot: the cup that pulls over a leg's foot, with the three slits down its sleeve; the magnets are sealed in its floor](renders/magnet_boot.png)

A TPU boot that pulls over each leg's 84 mm foot, with 12 disc magnets sealed in its floor, to hold the house
on a steel table. Model in `tools/magnet_boot.scad`; project file `release/cat_cottage_H2D_magnet_boot.3mf`.

![A boot on a leg's foot, cut in half: the sleeve on the cone, the 12 magnets sealed in the floor under a one-layer skin, the vent hole](renders/magnet_boot_section.png)

- **How many.** 5 boots, one per foot including the centre leg, so all five feet stand at the same height.
  12 neodymium disc magnets of 10 × 2 mm per boot (8 on an outer ring, 4 on an inner one): 60 in all.
- **Print.** TPU 95A on the H2D with the 0.6 mm nozzle, on the Cool Plate (set in the project file), 0.3 mm
  layers, 3 walls, 15 % gyroid, floor down, no supports, no brim. About 27 g and 1 h 45 min a boot. The
  project has a **pause before layer 11** (z 3.3 mm), once the magnet pockets are complete; check in the
  preview that the pockets are still open on the layer below it. At the pause, press a magnet into each pocket, all the same way up, flat on the pocket's floor and
  below its top, then resume: the printer closes them over, so TPU seals them on every side and they can't
  rust. With other layer heights, set `lh` in the file and move the pause to match. Plate 1 is one boot:
  print it first and check a magnet's fit and that the roof closes cleanly over the magnets. Plate 2 holds the
  other four (106 g, about 7 h); it has the same pause.
- **Fit.** No glue. The sleeve hugs the foot's 45° cone and has three slits so it goes over the rim. Soften the
  boot in hot water, start one petal over the rim and work round. A 3 mm hole in the middle of the floor lets
  the air out as it goes on, and any water out after.
- **Height.** Each boot raises the house 3.6 mm. The on-legs tunnel stands on its own feet: if it stands on the
  table too, put 3.6 mm pads under its feet.

## Opening the roof

![Roof open](renders/roof_open.png)

Turn each latch hook firmly 75° up towards the ridge, and lift the left eave. The whole left slope, with the
ridge caps, swings up on the hinge just below the ridge. Stop ears on the knuckles land on the fixed slope at
about 117°, past the balance point (about 111°), so the lid rests open on its own in still air while you reach
for the prop rod. It opens away from the mount, so a post or tree is not in the way. To close it, lower the lid
and turn the hooks back down until they snap in.

The open lid rests only about 6° past its balance point, so a breeze from the fixed side can blow it shut.
**Prop it:** lift the lid past halfway, take the prop rod out of its clip on the lid-side wall and swing it up
towards the lid. Lower the lid onto the rod's head: the lid then rests on the rod at about 100° (70° from
horizontal), held there by its own weight. With the optional socket, slide the head sideways into it, towards
the back gable, until it stops; it then can't slide off. To close, lift the lid a little (and slide the head
back out of the socket), swing the rod down and snap it into its clip, and lower the lid. Close the lid only
with the rod in its clip.

![Prop rod, propped](renders/prop_propped.png)
![Prop rod, stowed](renders/prop_stowed.png)

As a backup, clip a cord with a stainless snap hook or small carabiner round a latch keeper's pin or the web it
stands on, and tie it to the fixed side so the lid can't swing shut (a leg on that side when on legs, the post,
plate or fence when mounted).

The lid's ridge edge stops 4 mm short of the fixed slope so it clears as it swings; the ridge caps cover
that gap when closed.

**Lid in a storm.** The two latch hooks hold the lid against ordinary storm gusts (about 20 N on each at
60 mph, by the estimate in [STRUCTURAL.md](STRUCTURAL.md#10-on-legs-wind-and-anchoring)). Lifting the lid can't
turn them, but each is a printed pin and hook on a single stud. When a strong storm is forecast, also strap the
lid: a 25 mm ratchet strap round the house over the roof, snug, not cranked.

### Keeping the opening roof watertight

The lid is sealed the same way as the fixed roof, with no gap that faces the rain:

- **Ridge.** The ridge caps belong to the lid and overlap the fixed slope, so water runs off the caps,
  over the hinge knuckles and down the fixed slope. A 2 mm weather rib along the fixed slope sits in a
  groove under the caps, so wind-driven rain can't creep up under them to the ridge gap.
- **Gables and eave.** The lid overhangs every edge it sits on (70 mm at the front, 35 mm at the back,
  50 mm at the eave). The EPDM foam under it closes the joint, and the latches keep it compressed.
- **Holes.** The hinge and the two latches hold the lid. The only holes through the lid are the four keeper
  screws (same bosses and EPDM washers as the other roof screws) and the six ridge-cap bolts under the caps.
  The fixed slope keeps 10 roofing screws, 3 into each gable top and 2 into the eave per panel, all clear of
  the hinge knuckles, the ridge caps and the lid's swing: it carries the hinge and is what holds the roof on.
  The pilot holes under the lid stay in the walls, hidden, in case you ever want to screw the lid down for a
  storm. The latch-hook studs sit under the gable overhang, on bonded sealing washers.
- **Seams.** The seam caps end 8 mm short of the upstands' top end, so the lid's ridge caps clear them as
  it opens. A silicone fillet seals the bare stretch and the cap's end; the ridge caps don't reach over it.
- **Hinge.** The knuckles sit on top of the fixed slope. Rain runs round them, and nothing under them
  leads indoors.

## Entrance tunnel (optional)

![Entrance tunnel, mouth towards the mount](renders/tunnel.png)

A short tunnel with a corner that replaces the door surround. The cat walks along the landing ledge, goes in at
the mouth, turns and reaches the door. Rain driven by the wind can't follow the corner: in the rain test
([RAIN.md](RAIN.md)) the door stays dry up to 22 mph of wind from every direction. Without the tunnel,
1.9 L/h reaches the cushion in the same storm. Set `door_tunnel = true`.

- **Size.** Inside it is 150 mm wide. Its ceiling clears the top of the door, and the mouth is 109 mm tall
  under a lintel. The floor and the roof plate are 6 mm thick, so they carry a cat jumping onto them (see
  [STRUCTURAL.md](STRUCTURAL.md)). The mouth sits 150 mm along from the door centre (`tun_run`); 200 mm stays
  dry to 43 mph too. The roof slopes down towards the mouth to pass under the house's front overhang, and
  outwards to shed rain.
- **Which way it faces (`tun_dir`).**
  - `"mount"` (default), for a post or tree: the mouth faces the mount, and the cat climbs from the post
    onto the landing ledge.
  - `"away"`, for a wall. Next to a wall the mouth would face the wall with only 10 cm to spare, so the
    tunnel and the landing ledge move to the free side of the door. The ledge then runs 8 cm past the house
    corner, leaving a 15 × 9.5 cm porch at the mouth to jump onto. Under the porch, the web and gussets are
    deeper (50 mm), so the porch carries 20 kg at its corner. Print `corner_fl_away`, `landing_away`,
    `tunnel_body_away` and `tunnel_roof_away` instead of `corner_fl`, `landing`, `tunnel_body_mount` and
    `tunnel_roof` (for a mount on the right; the model mirrors everything for a mount on the left).

    ![The wall layout: the tunnel on the free side of the door, and the landing ledge running past the corner as a porch](renders/tunnel_wall.png)
- **Fitting.**
  1. The tunnel uses the four holes 40° above and below the horizontal each side, like the on-legs tunnel. Fill
     the door ring's other six holes with silicone: the two level with the door centre, the two 60° above and
     the two 60° below the horizontal. Some end up behind the tunnel, but the side hole at the closed end
     (just outside it) and the one 60° above on the mouth side (at the roof's edge) stay open to the weather.
  2. Run a bead of silicone round the back of the round boss.
  3. Put the tunnel body on the landing ledge with its boss in the cut-out round the door.
  4. Bolt it through the wall with 4 × M4 × 30, inner ring inside: from inside the tunnel, the head on a
     bonded sealing washer, through the body's back wall and boss, the wall and the ring, then a washer and a
     nyloc inside the house. Tighten until the sealing washers just squash.
  5. Stick EPDM foam tape on the roof's back upstand.
  6. Screw the roof onto the four tabs with 4 roofing screws (#8 × 1", EPDM washers).
- **Printing.** Both parts print without slicer supports. The doorway in the body's back wall is a teardrop
  with its point above the roof, so it is open to the top and needs no bridge. The lintel over the mouth has
  45° haunches, and its 80 mm flat between them, too long to bridge, stands on a built-in breakaway comb: snip
  its tabs and twist it out.
- **Roof latch.** The tunnel's closed end stops about 14 mm short of the front latch hook's knob (6 mm from
  the hook turned open), and its roof overhangs only 2 mm there, so you can still grip the hook from its outer
  side. With the wall layout (`tun_dir = "away"`) the tunnel runs under the latch: you reach over the tunnel
  roof and about 7 cm under the lid's overhang to work it.

### On legs: the ramp version

![Entrance tunnel on legs: a ramp down to the ground](renders/tunnel_legs.png)

![The base under the landing box: four pillars and two crossing vaults](renders/tunnel_legs_below.png)

With the house on its legs, the tunnel reaches down to the ground (`tun_ground`, on automatically when
`mount = "none"`). The cat comes in at ground level, walks up a 27° ramp with grip ridges to a flat landing
at the door, and turns the same corner. [TUNNEL.md](TUNNEL.md) has the reasons for this design and the options
that were compared.

![Exploded: landing box, base, ramp and roofs](renders/tunnel_legs_exploded.png)

- **Three printed pieces and two roofs.**
  - The landing box (`tunnel_body`): walls, floor and door boss, with a flat underside.
  - The base (`tunnel_base`): four pillars with flared feet under two crossing pointed vaults. The landing box
    is screwed onto it from inside (4 countersunk #8 self-tapping screws into the pillar heads).
  - The ramp (`tunnel_ramp`): a flat slab between two walls, down to the mouth 300 mm along from the door
    centre. It slides over two tongues on the landing box (4 × M4 × 16 with nuts), which carry its upper end;
    its lower end rests on the ground.
  - The main tunnel roof spans the landing box and the top of the ramp and screws into both. A second, lower
    roof (`tunnel_ramp_roof`) covers the rest of the ramp, sloping down under the house's eave, and tucks
    under the main roof.
- **Cottage look.** The outer wall has the same horizontal siding grooves as the house, and four clear
  windows with raised trim frames: 77 × 88 mm panes (88 upright) of 2 mm polycarbonate in pockets on the
  inside, sealed with silicone. The cat can see out, and the tunnel is light inside. `tun_windows = false` or
  `tun_siding = false` leaves them out.
- **Drainage.**
  - The landing falls 1.5° towards the ramp, away from the door, and ends 1 mm above the ramp. Water
    a wet cat brings in runs onto the ramp, not into the house. There are no drain holes.
  - The ramp's grip ridges have gaps, so water runs straight down and out of the mouth.
  - The window trims have sloped sills.
- **Printing.** The default 5 mm brim: every piece lies on a broad flat face.
  - The landing box prints floor down (91 % of its footprint on the bed), with Bambu's tree (auto) supports
    under its window heads (set on the part in the project file).
  - The base prints **upside down**, on its flat top (78 %), so the vaults have no overhang. 5 % infill.
  - The ramp prints **lying on its slab** (75 %), tilted 27° so its walls stay upright. Its two window heads
    have built-in breakaway combs: snip the tabs and twist them out.
- **Rain.** Dry in every case tested (up to 43 mph), because the mouth is farther from the door. On legs
  there is no lintel over the mouth (see [RAIN.md](RAIN.md)).
- **Bolting to the house.** The tunnel stands on its own feet. Four M4 × 30 hold it against the wall: on
  the door's bolt circle, 40° above and below the horizontal each side, through the landing box's back wall
  and boss, the house wall and the inner ring. Their heads are inside the tunnel on sealing washers, the nuts
  inside the house. The landing box's holes are upright slots, so nothing is forced if the ground settles.
  - The wall's other six holes round the door aren't used on legs. Fill the two side holes (level with the door
    centre) and the hole 60° above the horizontal on the ramp side with silicone before the tunnel goes on; the
    landing box hides the other three. (The ramp-side side hole ends up behind the ramp's back wall.)

  ![The door from inside the house, with the on-legs tunnel behind it and the bolt holes round the door that the inner ring covers](renders/tunnel_legs_inside.png)
- **Fitting.** Fit the tunnel last, after assembly step 13, with the house standing where it will stay.
  1. Fill the wall's two side holes and the 60° hole above the horizontal on the ramp side with silicone (see
     Bolting to the house, above).
  2. Screw the landing box onto the base (4 screws, from inside the landing box).
  3. Run a bead of silicone round the back of the landing box's boss. Stand the tunnel against the house, boss
     in the cut-out round the door, and bolt it (4 × M4 × 30, inner ring inside) once its feet sit firmly.
  4. Slide the ramp over the landing box's tongues and bolt it (4 × M4 × 16).
  5. Set the four panes in silicone, from inside, while the roofs are off. Each pane sits in a 2.2 mm pocket in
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
  6. Stick EPDM foam tape on the main roof's upstand against the wall, then screw on the main roof and then the
     ramp's roof (4 roofing screws each).

## Printed support brackets (optional)

`support_bracket` is a printable replacement for the two steel shelf brackets: an L-section triangle with a
300 mm arm and a 200 mm upright, the same bolt and screw positions as the steel ones, and no drilling.
Set `brackets = "printed"` to see them in the assembly.

- **Print them lying on the web**, as exported, so the arm, upright and diagonal are all loaded along their
  layers, never across them. Use **6 walls, 40 % gyroid infill and 6 top and bottom layers** (plates 22
  and 23 of `release/cat_cottage_H2D_mounted.3mf` already have these, on the grey filament). Each takes about
  302 g and 5.7 h with the 0.6 mm nozzle.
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
opening with a flap hung from a pin at the top. The flap sits *outside* its frame and overlaps the opening by
8.5 mm at the sides and 10 mm at the top and bottom, so:

- **It only opens outwards.** From inside, a push swings it up and out. From outside, pushing only presses
  it harder against the frame, and the flap sits recessed 14 mm between side cheeks under a hood, so there is
  no edge to grab.
- **Wind can't blow through it.** Shut, the flap hangs 0.5 mm clear of the foam tape on the sides and bottom;
  wind from outside presses it onto the tape and seals it. Suction from wind passing the house is held by two
  pairs of small magnets at the bottom. The pull is enough for an ordinary gusty storm and still easy for a cat
  to push. If it rattles in your spot, swap to 8 × 3 mm magnets (set `hatch_magnet = [8.3, 3.2]` and reprint
  the frame and flap). The hood and cheeks keep rain and side wind off the flap's edges.
- **Leave room behind it.** The flap swings out about 15 cm. If the house stands near a wall, keep the back
  15 cm or more away.

Turn it off with `hatch = false`. It sits in the back-left corner module; `hatch_x` moves it.

## Repairing printed parts

ASA dissolves in acetone, so a crack or a part that came loose can be welded back with ASA itself, about as
strong as the rest of the wall. Work with nitrile gloves and an open window: acetone fumes.

**ASA slurry.** Put a small handful of offcuts of the same ASA (failed prints, brim, support, purge), about
5 g, in a small glass jar with a lid, and cover them with about 20 ml of acetone. Close the lid and leave it a
few hours or overnight, stirring now and then. It is ready when it runs like honey: add scraps to thicken it,
acetone to thin it. Closed, it keeps for weeks. The same slurry welds the prop rod's optional socket to the lid
(assembly step 11), mixed a little thicker, like cream.

**A layer crack** (a long part that split along a layer line as it cooled):

1. Check from the other face whether the crack goes right through, and push beside it to see how far it opens.
2. Brush off any dust. Open the crack slightly with a thin blade, just enough for a brush tip.
3. Brush plain acetone into the crack and wait about 10 seconds, so both faces soften.
4. Work slurry into the crack along its whole length with the brush, and pull the blade out. Press any step at
   the edge back flush.
5. If the crack goes right through, run a thin bead of slurry along it on the other face too.
6. Clamp the part between two flat boards across the crack, firmly but without bending it, with baking paper
   under each board so they don't stick.
7. Leave it clamped for 24 h somewhere ventilated. Then scrape off the squeezed-out slurry with a knife and
   sand it level.

Check: press on both sides of the crack; nothing should flex or open. If it does, repeat steps 2 to 7. Keep
slurry out of bolt holes and pane pockets: run a 4.5 mm drill through a bolt hole by hand if some got in.

**Rough or stringy overhangs** (a window head that sagged above its breakaway comb):

1. Snip any comb left in the opening at its tabs and twist it out.
2. Cut the loose strings off flush with flush cutters, from both faces.
3. Scrape back to firm plastic with a deburring tool or a sharp knife, working along the edge from the outer
   face inward so you don't lever chips out of the trim. Sand smooth with 120 grit on a flat stick.
4. In a window, clean the pane pocket: nothing may stand proud of the ledge the pane sits on. Dry-fit the pane:
   it must lie flat with no rocking. Don't fill dips with slurry or filler before glazing; the silicone bead
   fills them, and a hard filler could stand proud of the ledge.

**Too tight a fit** (a key, a seam or a pane that won't go in): look first for elephant's foot or a brim
left on the mating face, and pare it off with a knife or a deburring tool. Then sand or file only the face that
touches, a little at a time, and try again. If a joint is tight on every part, change the clearance in
`cat_house.scad` and reprint (see [Test print first](#test-print-first)).

**A roofing screw that won't grip** (a stripped pilot hole): take the screw out, fill the hole with slurry,
let it harden for 24 h, drill a new 3.4 mm pilot (the size the model uses) and drive the screw again.

**To avoid cracks next time:** keep the chamber heated and the door shut for the whole print, turn the
auxiliary (side) fan down for ASA, and let the part cool in the closed printer before taking it off the plate
(see [Material and print settings](#material-and-print-settings)).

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

Checked by hand for a 20 kg load: on the floor, on the roof and on the ledge, standing on legs or mounted.
See [STRUCTURAL.md](STRUCTURAL.md). In short: on its legs it is fine as printed, but it must be anchored
against wind. **Mounted, it needs the two brackets underneath** (steel, or the printed ones). Do the proof test
before first use.

Nothing holds the ridge up between the two gables. If it sags in the proof test, or from the start if cats will
sit on the roof, fit the optional ridge beam (`ridge_beam` and 2 × `ridge_beam_end`, three flat prints; set
`ridge_beam = true` to see it): it hangs under the fixed slope's ridge edge from the two gable seam flanges, two
bolts at each, and four M4 × 25 bolts through the roof tie the fixed panels down to it (see
[Ridge beam](#ridge-beam-optional)).

## Placing it in Florida

- Put it in shade if you can. Face the entrance away from the prevailing wind and rain, and away from
  sprinklers.
- On the ground, the legs have wide 84 mm feet (`leg_foot_d`), about 9 times the area of the narrow foot
  (`leg_foot_d = 0`), so they don't sink into sand. Pavers or gravel under them still help the floor drain and
  stay dry.
- **Anchor it.** On its legs the house weighs only about 5–6 kg: an estimated 25 mph gust can slide it and
  34 mph tip it, well within a Florida thunderstorm. Fix each corner foot to a paver or an earth anchor
  (assembly step 13, and [STRUCTURAL.md](STRUCTURAL.md#10-on-legs-wind-and-anchoring)).
- **Hurricane watch:** bring it inside, or at least take the roof off and store it. A mounted house with its
  lock screws, or an anchored house on legs, will ride out ordinary summer storms, not a hurricane.
  For a strong storm short of that, strap the lid down (see [Opening the roof](#opening-the-roof)).
- Once a year, check the screws and straps, clear the drain holes and louvres, and wash it with mild soap.
  Avoid solvents on ASA.

## Notes

- Target printer: Bambu Lab H2D, single-nozzle build volume 325 × 320 × 325 mm (dual-nozzle printing
  shrinks X to 300 mm). The file checks every part against `bed`.
- Made with OpenSCAD 2021.01, no libraries.
- Houses printed from files older than v1.0.0, and the design history: see [RETROFITS.md](RETROFITS.md).

## For developers

The slicer profiles behind the project files come from `tools/flatten_profiles.py`. After exporting project
files from the command line, run `python3 -I tools/fix_3mf.py release/*.3mf`. It records which settings differ
from Bambu's built-in profile, which Bambu Studio needs in order to keep them, keeps slicer supports off
globally (only the hinge coupon, the ridge caps and the on-legs landing box get them, set on the part), sets the
other per-part settings (3 walls on the corners, the solid prop rod, the brackets' 6 walls) and the filament
colours, and checks that each plate uses one filament.

- `python3 -I tools/merge_3mf.py tools/release_plates.json` assembled the release files from the plates of
  earlier project files, keeping every object as it was (mesh, painted supports, settings, place on the plate)
  and giving each plate its filament slot. Use it to move plates between files or reorder them, with the current
  files as sources; `--out DIR` writes the result elsewhere first. Then run `fix_3mf.py`, `name_plates.py` and
  `check_3mf.py`.

- After changing a part, `./build.sh stl` and then `python3 -I tools/swap_meshes.py release/<file>.3mf` put the
  new mesh into a project file without moving anything on its plates; run `fix_3mf.py` on it afterwards.
- When the parts on the plates change (a new part, another size),
  `python3 -I tools/set_objects.py release/<file>.3mf "Plate name=part.stl" ...` rebuilds the plates from `stl/`
  and keeps the settings. `set_objects.py` also takes `part.stl@X:Y` to place a part's centre at X, Y on its
  plate.
- `python3 -I tools/check_3mf.py` checks every object in every release project file against its STL in `stl/`
  (size, triangle count, volume) and fails on a mismatch.
- `tools/overhang_check.py` lists a part's unsupported overhangs
  (`python3 -I tools/overhang_check.py stl/<part>.stl`).
- `tools/tunnel_clash.scad` checks the on-legs tunnel's parts for clashes.
- `tools/lid_sweep.sh` swings the lid from 0 to 135° and reports where its ridge caps, saddle, panels and seam
  cap touch the fixed slope's seam cap and upstands (`seam`), and where the stop ears land (`ears`).
- `tools/prop_check.sh` checks the prop rod stowed, propped and swinging, with its positive controls.
- `tools/breakaway_test.scad` makes the breakaway test piece.

## Contributing

Contributions are welcome: a report of how your print fitted (especially of the builds not yet tried: the
mounted house, the printed brackets and both tunnels), photos of your house, fixes to the model or this guide,
and new options. All of it goes through https://github.com/nijaba/cat-house.

Open an issue first: a print or fit problem, or a change you'd like (the issue forms ask for what's needed).
Then send a pull request that links it (`Closes #12`); a check fails a pull request that links no issue. `main`
is protected: every pull request needs the owner's review before it is merged.

## Licence

Cat Cottage is licensed under [Creative Commons Attribution-NonCommercial-ShareAlike 4.0
International (CC BY-NC-SA 4.0)](https://creativecommons.org/licenses/by-nc-sa/4.0/). You may print it,
share it and remix it with credit. You may not use it commercially, and remixes must use the same licence.
