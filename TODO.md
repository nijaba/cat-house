# To do

- [x] Prepare a MakerWorld release: requirements, venues and announcement texts are in
  [release/MAKERWORLD.md](release/MAKERWORLD.md), with print-profile 3MFs alongside
- [ ] Print and photograph the house (≥ 3 real photos), the one thing blocking publication
- [x] Licence: CC BY-NC-SA 4.0, full legal code in `LICENSE`
- [x] AIGC label on; repo public
- [x] Name the plates in the 3MFs (`tools/name_plates.py`)
- [ ] Publish and announce (see release/MAKERWORLD.md §6)
- [x] The front corners had no door-bolt holes at all (the door surround, inner ring and tunnel had theirs). All six
  are now in the corners; corners printed before need drilling with `door_drill_jig` (2026-12-04)
- [x] On-legs tunnel redesigned (2026-12-05, replacing the deck and ear design of the day before): landing box on a
  vaulted base printed upside down, ramp printed lying down, tree (auto) supports under the box's window heads
  only, four bolts of its own to the house. See [TUNNEL.md](TUNNEL.md)
- [ ] Print the new tunnel (box, base, ramp) and check: the box's tree supports come away cleanly from the window
  heads, the ramp's window combs snap out, the box fits over the base and the ramp's tongues, the base's vault
  skin is clean at 5 % infill (else 8 %)
- [ ] Drill the four tunnel holes in the printed front corners with `door_drill_jig`, and in the inner ring if it
  is already printed
- [ ] Proof-test the tunnel (10 kg at the mouth and on the roof, STRUCTURAL.md)
- [ ] Mounted tunnel still uses four of the door's six holes and its lintel comb; not revisited
- [x] Hinged roof slope with latches (turn buttons; spring-loaded hooks since 2026-12-09)
- [x] Hinge pin: a 265 mm rod per ridge cap with nuts at both ends fouled the caps (solid for 15.6 mm at each end).
  Now one M4 rod, 558–560 mm, through both caps, a washer and acorn nut at each roof end (2026-12-06)
- [ ] Buy and cut the hinge rod; check the 1 mm end float on the house
- [ ] Ridge at mid-span: nothing holds it up between the gables. Proof-test 10 kg on the ridge centre with the lid
  latched (STRUCTURAL.md §4b); if it sags, or if cats will sit on the roof, print and fit the optional ridge beam
  (`ridge_beam`, 2 × `ridge_beam_end`; designed 2026-12-06, not yet printed)
- [ ] Legs: the nut pocket is now 10 mm deep, for a nyloc (2026-12-06). Legs already printed: plain nut and
  threadlocker, or M6 × 75 trimmed
- [ ] Window panes: notch each house pane for its four clamp bolts before fitting it (README, Notching the house
  panes)
- [ ] Anchor the house on its legs: a paver or an earth anchor at each corner foot (STRUCTURAL.md §10), and do
  the sideways pull in the proof test
- [ ] At assembly, the seals added 2026-12-06: silicone or butyl on the wall-seam flanges, silicone round the top
  and sides of the hatch frame and the top half of the door surround, foam tape on the gable tops under the fixed
  slope (README Assembly, RAIN.md)
- [ ] Buy epoxy-coated magnets for the hatch and set them in epoxy; a cord and snap hook for the lid stay
- [ ] For a mounted build, print the mount parts, landing and printed brackets in a light colour (STRUCTURAL.md,
  Assumptions)
- [ ] Plate thumbnails are stale in `on_legs.3mf` and `mounted.3mf` (plate 1 still shows the ridge caps) and missing
  in `ridge_beam.3mf`: open and save each once in Bambu Studio, then re-run `fix_3mf.py` and `name_plates.py`
- [x] TPU mesh mat under the cushion: lets air and water through so the cushion stays dry, and keeps it off the floor
  (designed 2026-11-29: `tools/cushion_mat.scad`, `release/cat_cottage_H2D_cushion_mat.3mf`; not yet printed)
- [x] Bowtie keys could drop out of the floor: the pockets go straight through the slab. The key now has a stopper,
  2 mm wider above the slab, that rests on the slab's top, so it works with corners already printed (2026-11-29)
