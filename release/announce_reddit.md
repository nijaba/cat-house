# Reddit posts (drafts)

Post one subreddit at a time, a few days apart, each with real photos. Read each subreddit's rules first: some
want the link in a comment rather than in the post.

Links:
- MakerWorld: https://makerworld.com/en/models/3804032-cat-cottage-weatherproof-outdoor-cat-house-h2d
- GitHub: https://github.com/nijaba/cat-house
- Bambu forum thread: https://forum.bambulab.com/t/weatherproof-outdoor-cat-cottage-for-the-h2d-6-kg-of-asa-supports-built-in/264295

---

## r/BambuLab (posted 2026-12-12)

**Title:** Weatherproof outdoor cat cottage I designed for the H2D: 4 corner modules at 320 mm tall, 6 kg of ASA

**Photos:** door_side.jpg, lid_open_prop_rod.jpg, hatch_side.jpg, latch_closeup.jpg

Our outdoor cat needed a proper house for Florida weather, so I designed one that uses the H2D's full build
height. Four corner modules, 320 mm tall, bolt together; the roof is four fish-scale shingle panels with a
standing seam, and the round door has a rain hood. The floor has drainage ribs and 124 drain holes and sits on
legs, and louvres under the eaves let the heat out.

The roof lifts on a ridge hinge and rests on a fold-away prop rod to swap the cushion; two hook latches hold it
shut, and a one-way flap in the back wall is the cat's escape route.

Printing notes:
- Bambu ASA, 0.6 mm nozzle, 0.30 mm layers: about 107 h and 5.7 kg for the house on legs (18 plates).
- Supports are built into the parts as breakaway combs; only the ridge caps use tree supports (set in the
  profile).
- The profile has three filament slots (grey walls, white roof, green trim), so it prints in one colour or
  three.
- Optional TPU parts: a mesh mat under the cushion and magnet boots for the legs.

It needs an H2D or H2S: the corner modules don't fit a smaller bed.

MakerWorld (free): https://makerworld.com/en/models/3804032-cat-cottage-weatherproof-outdoor-cat-house-h2d

Source and assembly guide: https://github.com/nijaba/cat-house (CC BY-NC-SA 4.0)

---

## r/3Dprinting (Show-off flair, posted 2026-12-12)

**Title:** I designed and printed a weatherproof cottage for our outdoor cat: 6 kg of ASA, 107 hours

**Photos:** door_side.jpg, door_side_sun.jpg, lid_open_prop_rod.jpg, escape_hatch_open.jpg, inside_windows.jpg

Our outdoor cat lives through Florida sun and storms, so I designed a house for it in OpenSCAD and printed it
in ASA. It's lap siding, board-and-batten gables and shuttered windows on the outside; inside, a drained floor
on legs, vents under the eaves, glazed windows and room for a 40 cm cushion.

Some details I'm happy with:
- Breakaway support combs designed into the parts, so the slicer adds almost none.
- A roof that lifts on a ridge hinge and rests on a fold-away prop rod, held shut by two hook latches.
- A one-way escape flap that stays shut against the wind.
- Every joint covered by shingles, a standing seam or battens, and every ledge sloped so nothing holds water.

The parts are sized for a Bambu H2D (the corner modules are 320 mm tall). Files are free on MakerWorld:
https://makerworld.com/en/models/3804032-cat-cottage-weatherproof-outdoor-cat-house-h2d, and the source is on
GitHub: https://github.com/nijaba/cat-house.

---

## r/openscad (posted 2026-12-12)

**Title:** A parametric cat cottage in plain OpenSCAD (no libraries) that splits itself into bed-sized parts

**Photos:** door_side.jpg, plus renders/exploded.png and renders/assembly_front.png

Change the cushion size and the house re-sizes around it, and `assert`s check that the corner modules and
roof panels still fit a 325 × 320 × 325 mm bed. It flattens the roof panels and ridge caps into print
orientation and exports every part with one script. The textures are all CSG: V-groove lap siding, fish-scale
shingles, louvres. Breakaway support combs are modelled into the parts too.

It's one `cat_house.scad` with its parameters grouped for the Customizer, plus small separate files for the
test coupons, the TPU mat and boots, and the pane-cutting guides.

Code, STLs and assembly guide: https://github.com/nijaba/cat-house (CC BY-NC-SA 4.0). Issues and pull requests
welcome. Printed result and Bambu profiles:
https://makerworld.com/en/models/3804032-cat-cottage-weatherproof-outdoor-cat-house-h2d

---

## r/functionalprint (hold)

r/functionalprint asks for photos of the part in use, which here means the cat in or at the house. Hold this
post until there is such a photo.

**Title:** Outdoor cat house that drains, vents and survives the Florida sun (ASA, 6 kg)

[photo of the cat in the house] Bolt-together modules, a shingled roof with a standing seam, a raised floor with
124 drain holes, slanted louvres, and stainless hardware throughout. The roof lifts on a hinge to swap the
cushion, and a one-way escape flap stays shut against wind. Free files and assembly guide:
https://makerworld.com/en/models/3804032-cat-cottage-weatherproof-outdoor-cat-house-h2d
