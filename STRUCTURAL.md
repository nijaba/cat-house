# Structural check: 20 kg design load

Hand calculations, 2026-11-20; bracket statics, heat and wind (section 10) revised 2026-12-06. These are
engineering estimates with conservative assumptions, not a finite-element analysis. Before letting a cat in, do
the proof test at the end.

## Short answer

| Case | Result |
|---|---|
| On its legs, 20 kg anywhere | ✅ OK (floor, legs, seams) |
| Mounted, **no support underneath** | ❌ **Not OK.** The floor centre has nothing under it and is overstressed (≈ 24 MPa against an allowable ≈ 10 MPa). The whole moment would hang on two lock screws. |
| Mounted **with two steel shelf brackets** under the floor | ✅ OK, so **brackets are required when mounted** |
| Mounted with the two **printed** `support_bracket`s instead | ✅ OK (≈ 7.5 MPa peak, 1–2 MPa everyday); print them in a light colour and check for sag after the first hot month |
| Roof, 20 kg standing on it | ✅ OK, after raising the standing seam from 14 to 20 mm (at 14 mm: ≈ 16 MPa, over the limit) |
| Landing ledge, 20 kg at its outer edge | ✅ OK, after moving its bolts up to 26 mm |
| Entrance tunnel (optional): floor, roof, bolts | ✅ OK after thickening the floor and the roof plate from 4 to 6 mm (at 4 mm: ≈ 18 MPa each) |
| Landing as a porch past the corner (tunnel facing away from a wall) | ✅ OK after deepening the web and end gusset to 50 mm and adding a second gusset (at 30 mm: ≈ 19 MPa) |
| Ridge at mid-span, as built | ⚠️ Not calculated. Nothing holds the ridge up between the gables: the panels and ridge caps all split at the same plane. Proof-test it (10 kg). |
| Ridge with the optional `ridge_beam`, 20 kg at mid-span | ✅ ≈ 7.0 MPa, ≈ 1.8 mm deflection (section 4b) |
| On its legs in wind, **not anchored** | ❌ An estimated 25 mph gust slides it and 34 mph tips it over. **Anchor each corner foot** (section 10). |
| On its legs in wind, anchored | ✅ About 40 N per anchor at 60 mph |
| French cleat as first designed | ❌ **Bug, fixed.** The bevels sloped the wrong way and pushed the house away from the fence. Even when correct, a 45° cleat can only resist an outward pull equal to the weight it carries, and this house needs 4–7 times that. Lock screws now carry that pull. |

## Assumptions

- **Design load P = 20 kg = 196 N**, applied as a static point load. That covers a 5 kg cat landing with
  about 4 g of impact, or a heavier cat with margin. On top of that, the house's own weight is
  W ≈ 5–6.5 kg: the 0.6 mm project files slice at 5.5 kg for the house on legs (test prints left out) and
  about 5.8 kg for the parts on a fence-mounted house, 6.5 kg on a tree with its tree plate (4.4 kg with a
  0.4 mm nozzle), plus about 0.7 kg of hardware. The checks use W = 65 N where the weight
  loads a part (the mount and brackets) and W = 50 N, the lightest house, where it holds the house down (wind).
- **Material: printed ASA**, roughly 35 MPa tensile strength in the print plane and about 20 MPa across
  layers (typical datasheet values). Allow **×0.6 for 60 °C** and a **safety factor of 2**. That gives
  allowable stress of **≈ 10 MPa** in the print plane and **≈ 6 MPa** across layers.
- **The ×0.6 assumes a light-coloured part near 60 °C.** The roof (white) and walls (grey) fit that. The green
  trim colour of the renders does not: a mid-green part in full sun runs hotter than a white one, and ASA
  loses strength faster as it nears its softening point (95–100 °C). In the renders the trim colour covers the
  load-bearing mount parts (house cleat, standoff, post cleat, tree plate), the landing, the tunnel and the
  printed brackets. The project files (2026-12-12) put the mount parts, the landing ledges and the printed
  brackets on the grey filament; the tunnel bodies, the on-legs ramp and the trim stay green. Taking ×0.5 for those instead of ×0.6 (an assumption, not a measured value) puts their
  allowable at **≈ 8 MPa**. Against that, four parts shown green in the renders come close: the landing ledge's web (8.3 MPa,
  section 5), the tunnel floor (8.2 MPa, section 7, shaded by the tunnel roof), the on-legs ramp slab (8 MPa,
  section 9, shaded) and the printed brackets (7.5 MPa, section 2b). These are short loads and the safety
  factor of 2 is still inside the allowable, so they are not failures, but the margin is thin. **For a mounted
  build, print the mount parts, the landing and the printed brackets in a light colour (the wall grey or the
  roof white, as the project files do), or keep them in shade.**
- **Wall thickness.** The checks take a printed wall's shell as 4 perimeters of 0.42 mm (1.7 mm each side,
  the 0.4 mm nozzle). The 0.6 mm project files print the corner modules with 3 walls of 0.62 mm, 1.9 mm each
  side (3.7 mm of shell in a 5 mm wall), and every other part with 4 × 0.62 mm = 2.5 mm, so every shell is at
  least as thick as assumed.
- **The allowables are for short loads** (a cat landing, a proof test). ASA creeps when hot, so a load that
  is there all the time, such as the mounted house's own weight on the cleats and brackets, should stay well
  below them: a few MPa at most. The everyday load (the house plus a resting 5 kg cat) is about a quarter of
  the design case: ≤ 3 MPa everywhere below.
- **Geometry** (defaults): interior 430 × 430 mm, walls 5 mm. The mount is on the right eave wall, and the
  mounting surface is 30 mm out from the wall, 250 mm from the house centre.

## 1. Mounted, no support underneath

- **Moment at the mounting surface, worst case** (20 kg against the far wall, 470 mm out):
  M = 196 × 0.47 + 65 × 0.25 = **108 N·m**. With the 20 kg at the centre it is 65 N·m.
- **Cleat.** On a 45° bevel the outward pull the cleat can resist is no more than the vertical load,
  about 261 N. Holding M would take T = M / 0.093 m ≈ 1.2 kN. **The cleat alone can't hold the house.**
- **Lock screws** (2 × #10 at z = 129, pivoting on the standoff's bottom edge, lever arm 127 mm):
  T = 108 / 0.127 = 850 N, so about 425 N per screw. A #10 wood screw with 30 mm in softwood holds about
  500 N as a reference design value (NDS, already with roughly a 5× margin to failure). That is only just
  enough as the sole support.
- **Floor centre.** Without the centre leg, each floor quarter hangs off its two walls, and the four
  quarters only meet through the bowtie keys. A quarter loaded with a quarter of P (49 N) at its free
  corner is a 210 mm cantilever with about 3 ribs working (section modulus about 430 mm³ with the deeper
  8 mm ribs):
  σ = 49 × 210 / 430 ≈ **24 MPa**, more than twice the allowable. ❌

**Verdict: a mounted house needs support under the floor.**

## 2. Mounted with two steel shelf brackets (required)

Use two **12 × 8 in (305 × 200 mm) heavy-duty shelf brackets, each rated for at least 45 kg**, in stainless
or hot-dip galvanised steel. They sit 60 mm apart under the middle of the floor. Each bracket's arm bolts
through the two existing centre-leg holes on its side (x = ±30 mm) with M6 × 25 bolts. Drill 6.5 mm holes in
each arm 216 mm and 276 mm from the inside face of its upright. The uprights go on the mounting surface:
3 × #10 × 2″ screws each into a fence or post, or M5 bolts into the tree plate, whose nuts sit in pockets
on the trunk side.

- **Floor.** The brackets carry the floor centre directly, so each quarter is supported on its two walls
  and its inner corner. Stress drops below 5 MPa. ✅
- **Statics.** Distances are measured out from the mounting surface. The house rests on the cleat line
  (d = 0) and on the brackets' floor bolts at d = 220 and 280 mm, taken together at d = 250 mm. Worst case:
  P at the far wall (d ≈ 470 mm), W at the house centre (d = 250 mm). Moments about the cleat line:
  - brackets, both together: R = (196 × 0.47 + 65 × 0.25) / 0.25 = 108 / 0.25 ≈ **435 N, so ≈ 217 N per
    bracket**;
  - cleat line: P + W − R = 261 − 435 ≈ **−175 N**: the wall side of the house lifts. The house tips forward
    over the brackets like a seesaw, and the cleat line has to be held *down*.
  - With P at the centre the brackets carry (P + W) / 2 ≈ 130 N each and the cleat nothing; with P just
    inside the mount wall, the cleat carries most of it, as a hook should.
- **Brackets.** Each carries at most about 217 N (22 kg), at d ≈ 250 mm: a moment of about 54 N·m at the
  mounting surface. That is well within a heavy-duty 12″ bracket rated for 45 kg. ✅
- **Bracket top screws.** 54 N·m over the roughly 170 mm screw spacing ≈ 310 N per bracket, shared by its
  top screws. ✅
- **What holds the cleat side down: the lock screws.** A 45° cleat can't resist uplift: the house cleat just
  lifts off it. The 175 N goes into the 4 lock screws (#10 with fender washers) in shear, through the 5 mm wall:
  about 45 N per screw, about 2 MPa of bearing on the wall. A #10 wood screw's lateral design value in softwood
  is several hundred newtons. ✅ So the lock screws are not only for storms: keep all four.
- **Tree plate.** The plate holds 3 straps. With ratchet straps tensioned to 1 kN or more, the V-groove's
  grip and friction carry the roughly 250 N vertical load many times over. Each bracket nut is pulled
  through a 20 mm backing with about 4 kN capacity. ✅

## 2b. Printed support brackets

Added 2026-11-21. `support_bracket` is a triangle: a 300 mm arm and a 200 mm upright, both
36 × 12 mm flanges, plus a diagonal from the upright's foot to the arm 250 mm out, between the two floor
bolts (220 and 280 mm), and a 7 mm web on one side. It prints lying on the web, so every member carries its
load in the print plane (allowable ≈ 10 MPa for a light colour, ≈ 8 MPa in the green trim colour; see
Assumptions). Loads per bracket are the same as for the steel ones (section 2): ≤ 217 N vertical and
≤ 54 N·m at the mounting surface.

- **Couple at the wall.** The top screw (z = −40) is 173 mm above the upright's foot:
  54 / 0.173 ≈ 310 N pulls on the top screw, and the foot pushes on the wall with the same force. That is
  the same as for a steel bracket, within a #10 wood screw's ≈ 500 N design value. ✅
- **Diagonal** (compression, about 35° from horizontal): 217 / sin 35° ≈ 380 N over its flange and web,
  ≈ 370 mm², ≈ 1 MPa. Its unbraced length is about 290 mm, but the web holds it against buckling. ✅
- **Arm** beyond the diagonal: the outer bolt is 30 mm past it. Taking the whole 217 N on the outer bolt (the
  house rocking forward loads it more than the inner one): M = 217 × 30 ≈ 6.5 N·m. The flange alone has
  Z = 36 × 12² / 6 = 864 mm³, giving σ ≈ **7.5 MPa**. ✅ against 10 MPa, but only just under the ≈ 8 MPa of a
  green bracket in sun: print them light. Shared evenly between the two bolts it would be 3.8 MPa. The inner
  bolt sits over the web.
- **Bolt bearing** (M6 in a 12 mm flange): 217 N / (6 × 12) ≈ 3 MPa. ✅
- **Everyday load and creep.** The house plus a resting 5 kg cat at the centre is about 57 N per bracket:
  1–2 MPa in the arm, there all the time. ASA under a steady load in the sun creeps, and the rate isn't known
  well enough here to predict a sag. Check the arm after the first hot month (README), and switch to steel for
  heavier cats or full sun.

## 3. On its legs

- **Legs.** 4 corner legs plus the centre leg share 246 N: a few kilonewtons of capacity each in
  compression, and M6 bolts. ✅
- **Floor.** Spans run 215 mm from a wall to the centre leg. With the 20 kg spread through the cushion,
  stress is about 3 MPa. For paw-sized loads, the slab is now 5 mm (was 4) and the ribs 8 mm (were 6),
  which is about 65 % stiffer. Local stress is about 6–8 MPa, within the allowable. ✅

## 4. Roof (a cat standing on it)

- **Panel field.** A 6 mm plate supported on the gable, eave and ridge, with a 196 N point load:
  σ ≈ 6.4 MPa. ✅
- **Standing seam.** The panel edges meet here halfway between the gables, so the seam works as a beam
  from the eave plate to the ridge (254 mm along the slope). M = P × L / 4 = 12.4 kN·mm:
  - seam 14 mm tall: σ ≈ 16 MPa ❌
  - **seam 20 mm tall (now the default): σ ≈ 9.4 MPa ✅**

## 4b. Ridge at mid-span

Added 2026-12-06. The ridge has nothing under it between the two gables: the roof panels and the two ridge caps
all split at the same plane, halfway along, and only the saddle and the one hinge rod cross that joint. The two
gable flanges are the only supports. That is not calculated as built; the proof test puts 10 kg on the ridge
centre. **Fit the ridge beam if the ridge sags in the test, or from the start if cats will sit on the roof.**

The beam (`ridge_beam = true`) is three flat prints under the fixed slope's ridge edge, on either mount side:
- `ridge_beam`: 400 mm long, a 6 mm upright web, deepest at mid-span (about 52 mm, 30 mm at the ends), with a
  sloped 14 × 5 mm flange on top that sits 0.2 mm under the roof panels. It prints flat, across the bed's
  diagonal (304 × 304 × 62 mm), so its layers run along the span.
- 2 × `ridge_beam_end`: 5 mm plates, 63 × 51 mm, between each gable seam flange and the beam.
- It hangs on the seam bolts at z = 245 (M4 × 25 in their place) and, since 2026-12-07, a second bolt at
  z = 255 through each plate and both flanges, so a plate can't pivot on a single bolt: an M4 × 20 with a plain
  nut, because the gable rafters leave about 35 mm of straight room either side there (263 left only 20–25 mm,
  too little to get a bolt in). Corners printed before then have no 255 hole, and it can't be drilled in place
  (35–40 mm of straight room is too little for a drill): leave that bolt out. With one bolt per plate the beam and
  plates could only lean about the line through the two 245 bolts, and the four tab bolts tying the flange to
  the fixed slope stop that. 4 × M4 × 20 join the beam to the end plates.
- Since 2026-12-07 the top flange has four tabs, 20 mm wide and 6 mm thick, reaching out to 62 mm from the ridge
  line, each with a rib under it that stops 12 mm short of the bolt. An M4 × 25 goes down through a bonded sealing
  washer, the fixed panel (on a flat 16 mm seat on the shingles) and the tab, with a washer and nyloc underneath.
  They clamp the two fixed panels to the beam on both sides of their mid-span joint, so the joint can't open and
  the panels can't lift there. A through bolt doesn't depend on a self-tapping screw's 4 mm of thread in the
  printed panel, and it can be re-tightened if the foam settles. The holes are drilled from below through the
  tabs, which keep the bit square, so no jig is needed.
- Why 62 mm: the flange itself is 10–30 mm from the ridge, under the lid's ridge caps and knuckles. Swept in the
  model with a head 16 mm across and 8 mm tall on the shingles, the lid from closed to 134°: at 44 mm (the first
  tabs, with screws from below) and 50 mm it hits; from 55 mm it is clear at every angle. 62 keeps 7 mm in hand.
  A nut socket 11 mm across under each tab, and a drill 13 mm across for 60 mm below it, are clear of the beam,
  its rib and the corners.
- The fixed slope stands on 3 mm EPDM foam tape, squeezed to about 2 mm by its screws, so the flange is set 2 mm
  (square to the roof) above the gable tops (`rb_foam`, 2026-12-07): it meets the real panel with about 0.2 mm
  to spare. The tips keep their 0.8 mm off the rafters. It is in three pieces because only the z = 245 bolts can carry it (at z = 280 the
  rafters leave no room for a nut), and a one-piece beam with its drops would be 429 × 66 mm, too big for the
  bed even on the diagonal. The joints are at the ends, where the bending is zero.
- Clash-checked in the model against the corners, the closed roof, the lid open at 115°, the caps, saddle and
  latches: clear, 0.8 mm from the rafters. Re-checked with the tabs and the second bolt's head and nut
  (2026-12-07): clear. Re-checked with the flange raised for the foam and the whole roof lifted 2 mm onto its
  foam (2026-12-07), lid swept 0–135° every 15°, both mount variants: clear. Re-checked with the long ribbed tabs
  (2026-12-07): clear of the lifted roof, the corners and the lid at 0, 45, 90, 115 and 134°.

Check, 20 kg (196 N) at mid-span, 420 mm between the seam bolts, simply supported:
- M = 196 × 0.42 / 4 ≈ 20.6 N·m. With the flange, I ≈ 85 800 mm⁴: **σ ≈ 7.0 MPa** in tension at the bottom
  edge, 5.1 MPa at the top. ✅ Deflection about 1.8 mm (E = 2 000 MPa).
- Each end takes 98 N: about 4.9 MPa of bearing on the end plate at the seam bolt with one bolt, half that
  shared between the two. ✅
- Printed and fitted; not yet proof-tested (end of this file). Creep under a hot roof isn't covered: it carries
  no load until something stands on the ridge, so that matters less than for the brackets.
- A metal alternative: a 430 × 65 × 3 mm aluminium flat bar on edge against the same flange faces, its top
  corners cut about 22 × 25 mm to clear the rafters, with Ø4.5 holes at y = ±210 mm, z = 245 and 255.

## 5. Landing ledge (a cat landing on its outer edge)

- **Web under the doorway stretch.** It cantilevers 68 mm from the bolted flange:
  σ = 13.3 kN·mm × 20 / 32 000 mm⁴ ≈ 8.3 MPa (bending in the print plane, since it prints upside down). ✅
- **Bolts.** The ledge tips about the bottom of its flange. With the bolts moved up to z = 26 mm (lever
  37 mm), 18.6 N·m gives ≈ 500 N across 3 × M5, about 170 N each. Each bolt's washer would need about
  2 kN to pull through the 5 mm wall. ✅

## 5b. Landing as a porch (tunnel facing away from a wall)

Added 2026-11-23. With `tun_dir = "away"` the landing runs 80 mm past the house corner, where nothing
holds it but its own web along the wall line and the gussets under it.

- **End gusset**, carrying 20 kg at the porch's outer corner (about 87 mm out from the web):
  - 30 mm deep: Z = 6 × 30² / 6 = 900 mm³, M = 196 × 87 ≈ 17 N·m, σ ≈ 19 MPa ❌
  - **50 mm deep (now the default for the porch): Z = 2 500 mm³, σ ≈ 6.8 MPa ✅**
  - A second gusset halfway along the porch shares the load.
- **The porch as a cantilever past the corner:** the 95 × 8 mm plate plus the 6 × 50 mm web have
  Z ≈ 5 400 mm³. M = 196 × 80 ≈ 15.7 N·m, so σ ≈ 2.9 MPa. ✅
- **Bolts:** the same three M5s and the same tipping moment as the standard ledge (section 5). ✅

## 6. Joints

- **Front and back seam bolts** (M4) carry the far half of the house as a cantilever (≈ 46 N·m over a
  240 mm couple between the bolts at 5 and 245 mm, ≈ 190 N in total, far below an M4's shear strength). ✅
  Two per side seam, two at the front and three at the back are enough (checked on an assembled house, 2026-12-06).
- **House cleat and standoff bolts** (8 × M5 each) carry the vertical shear, about 250 N in total. Bearing
  on the 5 mm wall is about 1.2 MPa. ✅

## 7. Entrance tunnel (optional)

Added 2026-11-23. A box 150 mm wide inside, bolted to the wall with four M4 × 30 on the door's bolt circle, 40°
above and below the horizontal each side (since 2026-12-12 on the mounted tunnel too; see section 9). Mounted,
its floor also rests on the landing. The plate stresses use the circular-plate formula for a point load
on a simply supported plate: σ = 3P / (2π t²) × [(1 + ν) ln(a / r₀) + 1], with P = 196 N, ν = 0.35 and a
paw of r₀ ≈ 15 mm.

- **Floor**, worst case on legs, where it spans 150 mm from the back wall to the front wall (a = 75 mm):
  - 4 mm: σ ≈ 18.5 MPa ❌
  - **6 mm (now the default): σ ≈ 8.2 MPa ✅**
  - Mounted, the floor rests on the landing, and only a 56 mm band past the landing's edge spans, at
    about 5 MPa.
- **Roof.** A cat will jump onto it. The plate rests on the wall tops along both sides and spans 150 mm:
  - 4 mm: σ ≈ 18.5 MPa ❌
  - **6 mm plate under the shingles (now the default): σ ≈ 8.2 MPa ✅**
  - Wind uplift is held by its 4 screws.
- **Front wall as a beam.** Taking 20 kg at the mouth's outer corner as a cantilever from the closed end
  (246 mm), with depth about 130 mm and 4 mm wall: σ ≈ 4.3 MPa. ✅ The floor and roof make it a closed tube,
  so the real stress is lower.
- **Door bolts on legs:** the tunnel stands on its own base and the bolts only hold it to the wall. See
  section 9.
- **Mounted, tipping over the landing's edge:** 20 kg on the floor's outer edge, 60 mm past the landing's
  edge, is about 12 N·m about that edge. The bolts resist it in tension, in proportion to their height above it:
  the upper pair, 140 mm up, take about 40 N each and the lower pair, 20 mm up, about 6 N each, under 100 N in
  all. ✅ (Until 2026-12-12 only one bolt passed through the mounted body, level with the door centre.)

## 8. On legs: wide feet

- **Wide feet.** The house (about 5–6 kg), a 20 kg design load and the tunnel's share come to about 260 N
  over 5 legs, about 52 N per leg. On an 84 mm foot (5 540 mm²) that's under 10 kPa. Loose dry sand
  carries about 50 kPa or more under a load that stays, so the feet won't sink. The old 28 mm foot pressed
  about 85 kPa. ✅

## 9. On legs: the tunnel on its vaulted base

Redesigned 2026-12-05 (see [TUNNEL.md](TUNNEL.md)). It replaces the deck frame of 2026-11-29 and the V-belly and
keel before it. Not yet fitted to a house, and not yet proof-tested (end of this file).

The load path is landing floor → base (vaults → pillars → feet) → ground. The tunnel stands on its own; the
house bolts only hold it against the wall. The checks use the 20 kg design load (196 N) from a landing on one
spot.

- **Landing floor.** 6 mm at its thinnest (10.7 mm at the closed end, because the top falls 1.5° and the
  underside is flat). It lies on the base's flat top over its whole area, so it doesn't span. ✅
- **Vault crown.** The base is 4 mm thick over the crown and 11 mm thick 20 mm to either side, so the thin zone
  is about 40 mm wide. Taking the floor and the crown as two loose plates (6 mm and 4 mm) spanning those 40 mm,
  with 196 N in the middle: M = 196 × 40 / 4 ≈ 2 N·m over 350 mm³, about 6 MPa. In practice the load goes into
  the vault as compression. ✅
- **Arch thrust.** The arches rise 78 mm over a 63 mm half-span. 196 N at the crown pushes the pillars apart
  with about 80 N, which the base's own top slab takes in tension: under 0.2 MPa. Nothing pushes on the
  ground sideways. ✅
- **Pillars.** 26 × 22 mm, and only about 12 mm tall between the foot's flare and the arches' spring. 196 N on
  one is 0.35 MPa on the full section, under 1 MPa on the four walls alone (which is why 5 % infill is enough).
  Printed upside down, the load runs across the layers in compression, the way layers are strongest. ✅
- **Feet.** 46 × 46 mm (2 100 mm²). Standing load (the tunnel's own weight and a 5 kg cat on the landing):
  under 10 kPa a foot, well inside the ≈ 50 kPa used for loose sand in section 8. ✅ A landing puts up to
  196 N on one foot, about 93 kPa, but only for an instant: on loose sand that foot may press in a millimetre
  or two, which the slotted house bolts allow. On loose sand, stand the base on a paver. ⚠️
- **Box to base.** Four #8 self-tapping screws into the pillar heads. They locate the box and stop it lifting;
  the weight goes through the flat joint. ✅
- **Ramp slab.** 6 mm, spanning 150 mm between the walls, printed lying down so the layers run along the
  span and the bending stress is in the print plane. 196 N in the middle, spread over 150 mm of slab:
  M ≈ 7.4 N·m over 900 mm³, about 8 MPa: within the 10 MPa allowable, and at the ≈ 8 MPa of the green trim
  colour in sun (see Assumptions). The ramp is shaded by its roof and the load is a landing, not a standing
  one. ✅
- **Ramp walls.** The slab hangs between two 4 mm walls that are 100 mm deep or more, spanning 210 mm from the
  box to the mouth, where the ramp rests on the ground: under 1 MPa. ✅
- **Top of the ramp.** With 196 N at mid-ramp, half goes to the ground and half to the box through four
  M4 bolts in the two tongues: about 25 N each, 1.5 MPa of bearing on the 4 mm walls. The tongues are loaded
  along their layers. ✅
- **Bolts to the house.** Four M4 × 30 at (±72.0, 180.4) and (±72.0, 59.6) mm from the house's centre line and
  floor top: on the door's bolt circle, 40° above and below the horizontal. Their holes in the box are upright
  slots (± 2 mm), so they carry no weight and settling doesn't load them. The feet reach the tunnel's outer face,
  so a load anywhere on the floor or roof falls inside them and doesn't tip the tunnel off the wall. A sideways
  pull is shared by four bolts, each good for about 1.2 kN before a washer pulls through the 5 mm wall backed by
  the inner ring. ✅

## 10. On legs: wind and anchoring

Added 2026-12-06. On its legs the house is light for its size, and the legs only stand on the ground. These are
estimates: wind on a small building near the ground depends on gusts, shelter and the exact shape, so take each
wind speed below as good to about ±30 %.

- **Wind pressure.** q = 0.613 · V² N/m² (V in m/s, air at sea level). Force = q · C · A.
- **The house** (no tunnel, on its legs):
  - weight W ≈ 50 N (5.1 kg, the lightest case: printed with a 0.4 mm nozzle). The 0.6 mm print, 5.5 kg plus
    0.7 kg of hardware, is about 61 N, which raises every wind speed below by about 10 % (sliding about
    27 mph, tipping about 37 mph): still well inside a thunderstorm;
  - side area, wind on an eave wall: the wall below the eave, 0.44 × 0.155 m, plus the roof slope above it,
    0.545 × 0.18 m: **A ≈ 0.17 m²**, about 0.18 m² with the legs. Wind on a gable meets less (about 0.13 m²);
  - centre of pressure about **h ≈ 0.24 m** above the ground (the wall part's centre is 0.14 m up, the roof
    part's 0.30 m);
  - drag coefficient **C ≈ 1.2**, a bluff box with a pitched roof;
  - roof lift: the roof's plan area is about 0.54 × 0.545 = 0.29 m², with a net lift coefficient of about 0.4;
  - footprint: the corner feet are centred 180 mm from the house's centre, Ø84 mm, so the house tips about the
    outer edge of the leeward feet, **b ≈ 0.22 m** from the centre;
  - friction, plastic feet on grass or sand: **μ ≈ 0.4** (about 0.3 on wet grass, 0.5 on dry sand).
- **Sliding** when q (C·A + μ · 0.4 · 0.29) = μ·W: q ≈ 20 / 0.26 ≈ 75 N/m², **V ≈ 11 m/s, about 25 mph**
  (27 mph with no roof lift).
- **Tipping** about the leeward feet when q (C·A·h + 0.4 · 0.29 · b) = W·b: q ≈ 11.1 / 0.078 ≈ 145 N/m²,
  **V ≈ 15 m/s, about 34 mph** (42 mph with no roof lift).
- **Verdict:** unanchored, an ordinary Florida thunderstorm gust (40–60 mph is common) can slide the house off
  its spot or roll it over, cat and all. ❌ The tunnel on legs adds about 1.3 kg and some side area, and its
  house bolts sit in slots, so don't count on it as ballast. **Anchor every corner foot.** ✅
- **Anchoring, without new holes in the printed parts.** The corner leg's foot is a 4 mm disc, Ø84, that cones
  up at 45° into the leg; the only hole is the M6 bolt's, with its nut in a pocket underneath. So hold the foot
  from above:
  - on a paver: a stainless two-hole strap bent over the foot's cone, with two stainless concrete screws into
    drilled holes in the paver. A 30 × 30 × 5 cm concrete paver weighs about 10 kg on its own.
  - in soil or sand: an earth anchor (auger tie-down) beside each corner foot, with stainless wire rope looped
    round the leg just above the cone and clamped with two wire-rope clips.
  - Screwing straight through the foot would need two drilled holes through its rim (about 5 mm, 36–38 mm from
    the centre, where the rim and cone are about 8–10 mm thick), and a washer would sit on the 45° cone. The
    strap is simpler.
- **Loads on the anchors**, at 60 mph (q ≈ 440 N/m²): drag about 95 N, roof lift about 50 N, overturning moment
  about 34 N·m against 11 N·m from the weight. The two windward anchors (0.40 m from the tipping edge) take
  about 30 N each in uplift, and the four share the 95 N sideways: about 40 N per anchor in all, 60 N at 75 mph.
  A paver, or any earth anchor, holds that many times over. The corner legs then carry about 25 N sideways
  each, under 1 MPa in the leg. ✅
- **The lid.** Its plan area is about 0.26 × 0.545 ≈ 0.14 m², and it weighs about 1 kg with the ridge caps.
  Taking a net uplift coefficient of 0.8 (suction over the roof plus some pressure inside through the door), it
  lifts with about 50 N at 60 mph and 75 N at 75 mph. The hinge takes part of that; the two latch hooks, about
  as far from the hinge as the lid's centre, take the rest less the lid's weight: **about 15–20 N per latch at
  60 mph, about 30 N at 75 mph.** The printed parts carry that. Until 2026-12-09 the latches were turn
  buttons, which the lid could turn open by lifting; a hook can't be turned that way (its pin pushes straight
  out from the pivot), but it is still a printed pin and hook on a single stud. ⚠️ When a strong storm is forecast, strap the lid down
  (a ratchet strap round the house over the roof). For a hurricane, the advice stands: bring the house in, or
  take the roof off and store it.

## Proof test before first use

1. **Floor.** With the house assembled (and mounted, if you're mounting it), put a 20 kg sandbag or a stack
   of books on a board on the floor centre for 10 minutes. Look for cracking at the floor seams and keys,
   and check that the floor doesn't sag by more than a few millimetres.
2. **Ledge and tunnel.** Mounted: hang or set 10 kg on the outer edge of the ledge for 10 minutes (on the
   porch's outer corner too, if it runs past the house corner). With the tunnel, on legs or mounted, also set
   10 kg on its floor at the mouth and on the middle of its roof.
3. **Roof.** Press firmly at the middle of the standing seam on each slope.
4. **Ridge.** With the lid latched, set 10 kg (a sandbag across the ridge, on a folded towel) on the ridge at the
   saddle, halfway between the gables, for 10 minutes. Sight along the ridge from a gable end: it should stay
   straight, with no visible sag at the saddle and no gap opening between the ridge caps or at the lid's
   seam. Nothing but the two gables holds the ridge up (section 4b): if it sags, fit the ridge beam.
5. **Anchors (on legs).** Pull sideways at the eave with about 10 kg (a luggage scale on a strap): the house
   shouldn't slide, and no foot should lift.
6. **Afterwards.** Re-tighten all the bolts. Recheck the screws and straps after the first hot month, since
   ASA settles a little under load.
