# The on-legs entrance tunnel: design notes

This note covers the tunnel that goes with the house on its legs (`mount = "none"`, `door_tunnel = true`): why it
was redesigned on 2026-12-05, what was considered, what was chosen and how it bolts to the house. The last section
is for houses printed before that date: where to drill their corners and what to reprint. The mounted tunnel (on
the landing ledge) kept its shape; since 2026-12-12 it bolts to the house through the same four holes, with the
same doorway outline in its back wall (see the [README's Entrance tunnel](README.md#entrance-tunnel-optional), Fitting).

Not yet fitted to a house, and not yet proof-tested. The numbers below come from the model,
`tools/overhang_check.py` and a Bambu Studio slice.

![The tunnel on legs](renders/tunnel_legs.png)

## What was wrong

- The landing printed standing on four thin posts (16 % of its footprint on the bed, 291 mm tall), with joists and
  beams whose undersides started in mid-air. The first print failed there. The modelled support tree got knocked
  over by the nozzle.
- The fix was Bambu's painted tree supports, which need painting again after every mesh change, and a brim to keep
  the posts down.
- No door bolt lined up with anything: an ear and a boss with a splice plate were added to catch the two side
  holes. One bolt's nut sat outside the tunnel and the other had to be reached through the door.

## What stays as it is

- Both tunnel roofs (`tunnel_roof`, `tunnel_ramp_roof`): same sizes, same tabs, same screw positions.
- The four polycarbonate panes (77 × 88 mm, in 78.6 × 88.6 mm pockets) and their openings.
- The four corner modules. They need four more holes (below); nothing else.
- The mouth (300 mm from the door centre), the landing's height and its 1.5° fall away from the door.

## Options compared

| Option | Printing | Structure and water | Verdict |
|---|---|---|---|
| Keep the deck frame on slicer trees | 16 % contact, painted supports, 32 h | Works once printed | The mess this replaces |
| One piece, underside as a 45° groin vault (the arch idea as first drawn) | Feet on the bed, 291 mm tall on a small contact: still warps and wobbles | Good: all compression | Tall print on small feet is the same risk again |
| Flat-bottomed box with four bolt-on cone legs | All easy | 8 more bolts, legs can work loose, looks like a table | Too many joints |
| V-belly and keel (the design before the deck) | Needs supports under the belly | Heavy, holds water in the V | Already dropped once |
| Deck frame printed upside down, box on top | Easy | Beams and joists carry bending across thin sections | More parts than the vault, weaker |
| Hang it from the house, no feet | Easy | All 20 kg on four bolts in a 5 mm wall, and the ramp levers on them | Fails the load check's spirit |
| 3 × 3 lancet arcade under the landing | Upside down, easy | Nine feet to keep level on soil | Fussy, more plastic |
| **Box + vaulted base printed upside down + ramp lying on its slab** | **Every part on a broad flat face; tree (auto) supports only under the box's window heads** | **Compression in the arches and pillars; water runs off** | **Chosen** |

## The choice: a box on a vaulted base, and a ramp that prints lying down

![Exploded: box, base, ramp and the two roofs](renders/tunnel_legs_exploded.png)

![The three parts as they print](renders/tunnel_legs_plates.png)

The arch idea is kept, but as a separate part printed upside down. That turns the hardest feature into the easiest
one: arches and vaults have no overhang when they are printed crown down.

- **`tunnel_body`, the landing box.** The landing's walls, floor and door boss, with a flat underside. Prints floor
  down: 192 × 164 × 183 mm, 91 % of its footprint on the bed. The doorway is an open teardrop, so its sides rise
  at 45° and need nothing under them. The two windows are 70 mm wide, but their top corners are cut at 45°
  (25 mm each side), so each head is a 20 mm flat; the pane pockets above them have 45° roofs. The box prints
  on Bambu's tree (auto) supports under the window heads, set on the part in the project file (the owner's
  test, 2026-12-05).
- **`tunnel_base`, the base.** Four pillars with flared feet, joined by two crossing pointed barrel vaults of
  true circular arcs, like a cathedral crossing. Prints upside down on its flat top: 198 × 180 × 108 mm, 78 %
  contact. The only overhangs are the feet's flares, at 45° or steeper. 5 % infill is enough (set in the project
  file): the walls carry the load.
- **`tunnel_ramp`, the ramp.** A flat 6 mm slab at 27° between two walls, with the ramp's two windows. Prints lying
  on the slab (the part is rotated 27°, so its walls stay upright): 306 × 161 × 169 mm, 75 % contact. The window
  heads print as sloped ceilings, 18 to 27° off the bed, on built-in breakaway combs with a solid top 0.3 mm under
  the whole head, trim included. A sloped ceiling can't bridge from rib to rib: the first ramp's combs (ribs only,
  and under the wall but not the trim) left its heads stringy (2026-12-07). Its layer lines run at 27° to the siding grooves; that is the visible cost.
- **No lintel on legs.** The rain test with this tunnel shows the doorway dry in all 25 cases (8 directions ×
  3 angles plus vertical, RAIN.md) without it, and without it the ramp needs no bridge.
- **No drain holes.** The landing falls 1.5° and runs over a 1 mm step onto the ramp, which runs out of the mouth.

Sliced in Bambu Studio 2.09.02 (0.6 mm nozzle, 0.30 mm layers, ASA, tree (auto) supports on the landing box):

| Plate | ASA | Time |
|---|---|---|
| Landing box | 394 g | ≈ 6.8 h |
| Ramp | 404 g | ≈ 6.9 h |
| Base, upside down, 5 % infill | 267 g | ≈ 4.5 h |
| Tunnel roof, door section | 219 g | ≈ 4.3 h |
| Tunnel roof, ramp | 142 g | ≈ 3.0 h |
| In all | 1.43 kg | ≈ 25.5 h |

The old landing and ramp took 1.55 kg and about 32 h. All five plates are in
`release/cat_cottage_H2D_on_legs_tunnel.3mf`. The door drill guide for corners printed before 2026-12-05 is
`stl/door_drill_jig.stl` (70 g, about 1.5 h; see [RETROFITS.md](RETROFITS.md)).

## How it goes together

| Joint | Hardware | Notes |
|---|---|---|
| Box to base | 4 × stainless countersunk self-tapping screws, #8 (4.2 mm) × 32 mm | Down through the landing floor into the pillar heads (3.4 mm pilot holes are printed). Heads flush in the floor. No glue: it comes apart again. |
| Ramp to box | 4 × M4 × 16 button head, washers, nyloc nuts | Two tongues on the box slide inside the ramp's walls; two bolts each. These carry the ramp's upper end. |
| Tunnel to house | 4 × M4 × 30 button head, EPDM-bonded sealing washer under the head, washer and nyloc nut | See below. |
| Roofs | 8 roofing screws | As before. |
| Panes | Silicone | No retainer, unlike the house windows (see below). |

**Nothing may stick out into the tunnel.** It is a tight fit for the cat, so a bolt head, nut, retainer frame
or tab on the inside could catch or scrape it. That is why the panes are set in silicone with no retainer
(owner's decision, 2026-12-07). If they ever need one, it must sit flush with the inside walls: for example a
frame in a recess printed round the pocket, held by countersunk screws from outside or by silicone, never by
bolt heads or nuts inside. The same goes for any other change to the tunnel's inside faces.

### To the house

- Four M4 bolts on the door's bolt circle (94 mm from the door centre), **40° above and below the horizontal on
  each side**. All four land in the landing box's back wall, clear of the doorway, the floor and the roof.
- Stack: box wall 4 + boss 3.5 + house wall 5 + inner ring 4 = 16.5 mm, so M4 × 30 leaves room for the washers and
  the nut.
- Head inside the tunnel with the sealing washer; washer and nyloc nut inside the house on the inner ring. Both
  ends are reached by hand: one through the tunnel (roof off), one through the house's open roof.
- The holes in the box are upright slots, ± 2 mm. The tunnel stands on its own four feet and the bolts only hold
  it against the wall, so if the house or the tunnel settles a little in the soil, nothing is forced.
- The door ring's own six holes are not used by the tunnel. Fill the two side holes and the 60° hole above the
  horizontal on the ramp side (at the roof's edge) with silicone. The other three are hidden behind the box.
- `door_inner_ring` now has the four holes as well as its six.

### Assembly order

1. Screw the box onto the base (4 screws from inside the box).
2. Run a bead of silicone round the back of the box's boss, stand the tunnel against the house with the boss in
   the cut-out round the door, and fit the four M4 × 30 with the inner ring inside. Tighten them only once the
   feet sit firmly on the ground.
3. Slide the ramp onto the box's tongues and fit the 4 × M4 × 16.
4. Set the four panes in silicone, from inside (step by step in the README's on-legs tunnel fitting).
5. Screw on the main roof, then the ramp's roof (foam tape on the upstand against the wall, as before).

To take it off: roofs, the four tongue bolts, the four house bolts. The box and base lift away as one.

## Checks

- **Printability.** `python3 -I tools/overhang_check.py stl/tunnel_body.stl` (and the others) lists every
  downward face shallower than 45° that isn't on the bed. What's left: the box's 20 mm window-head bridges and
  bolt-hole tops (the heads on tree supports), the ramp's window heads (on their combs) and a few 2 mm ledges.
- **Fit.** `tools/tunnel_clash.scad` intersects the tunnel's parts with each other, the house, the roofs and the
  legs. Every pair comes out empty or as a zero-volume contact face.
- **Load.** STRUCTURAL.md, sections 8 and 9.
- **Rain.** RAIN.md.

## For houses printed before 2026-12-05

A house printed from the current files needs none of this.

### Drilling corners that are already printed

![The drill guide in the door opening](renders/door_drill_jig.png)

The two front corners need four 4.5 mm holes through the front wall. With the two corners joined, measured from
the door's centre (which is on the seam, 120 mm above the floor's top):

| Hole | Sideways from the seam | Up from the door centre | Above the floor's top |
|---|---|---|---|
| Upper left, upper right | 72.0 mm each way | + 60.4 mm | 180.4 mm |
| Lower left, lower right | 72.0 mm each way | − 60.4 mm | 59.6 mm |

Don't measure: print `door_drill_jig` (flat, about 70 g).

1. Join the two front corners first (keys and seam bolts), so the door opening is complete.
2. From outside, push the guide's spigot into the door opening with its point up. It only fits one way.
3. Hold or clamp it flat against the wall. Drill 4 mm through the **four holes marked with an engraved ring**,
   square to the wall, with light pressure and a slow drill so the ASA doesn't melt.
4. Take the guide off and open the four holes to 4.5 mm. Deburr inside.
5. The guide's other six holes are the door ring's, for corners printed before 2026-12-04 that are fitted with
   the plain door surround instead of the tunnel.

An inner ring printed before this change gets the same four holes: lay it on the guide, line up its six holes
with pins or bolts, and drill through the four marked ones.

Corners printed since 2026-12-05 have all ten holes.

### What to reprint

| Part | Action |
|---|---|
| `tunnel_body` | Reprint (new landing box) |
| `tunnel_ramp` | Reprint (new ramp). A ramp printed on 2026-12-07 or before with stringy window heads: keep it, scrape the heads clean |
| `tunnel_base` | New part |
| `door_drill_jig` | New, only needed to drill printed corners |
| `door_inner_ring` | Reprint, or drill the four holes in the one you have |
| `corner_fl`, `corner_fr` | Keep. Drill four holes with the guide |
| `tunnel_roof`, `tunnel_ramp_roof`, the panes | Keep |
