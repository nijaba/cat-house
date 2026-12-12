# Cat Cottage: retrofits and design history

A house printed from the v1.0.0 files needs nothing on this page. It is for houses printed from earlier files,
and it keeps the record of the test prints and the changes they led to. The build guide is the
[README](README.md).

## Retrofits for houses printed before v1.0.0

### Parts that only serve retrofits

| STL | Qty | Size | Orientation and notes |
|---|---|---|---|
| `roof_drill_jig` | (1) | 170 × 66 × 16 | flat top down, pegs up; two jigs, one per fixed panel. Only to drill the third gable screw in on-legs fixed panels printed before 2026-12-07 (for a mounted build, export it with `mount="fence"`). See [Third gable screw](#third-gable-screw-panels-and-corners-printed-before-2026-12-07) |
| `door_drill_jig` | (1) | Ø204 × 10 | flat; only to drill the door's bolt holes in front corners printed before 2026-12-05. No project file: print `stl/door_drill_jig.stl` with the house's settings (4 walls, 5 mm brim). See [Door holes](#door-holes-front-corners-printed-before-2026-12-05) |

### Roof latches (houses built before 2026-12-09)

Until 2026-12-09 the lid was held by turn buttons. Lifting the lid turned them open. The hook latches replace
them on the same pivot hole and keeper screw holes. Print one `latch_hook` and one `latch_keeper` first and fit
them on the front gable as in the README's assembly step 10, before printing the mirrored pair for the back.
Then check them as that step's "Check the latches" says.

### Lid stop (seam caps printed before 2026-12-10)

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

### Prop rod on a built house

The prop rod (2026-12-11) holds the lid at 100°, below where it stops on a house built before 2026-12-10
(about 109.5°), so it works before and after the lid-stop fix. It replaces the stay and rack of 2026-12-09.
It needs one new hole, through the lid-side wall, and none through the roof. Fit it as in the README's assembly
step 11, before or after the roof goes on. Print the rod (and the socket, if you want it) first and check them
as that step says, then print the bracket and the clip.

- **Brackets printed before 2026-12-12** have no nut trap: put the pivot bolt in from the lower cheek the same
  way, and hold the nyloc (no washer under it) on the upper cheek with a 7 mm spanner or thin pliers while you
  turn the head.
- **Clips printed before 2026-12-12** have a 12 mm snap mouth, too stiff to push the 14 mm rod in and pull it
  out (it is 13.2 mm now). Ease an older clip by filing each lip down about 0.5 mm.
- **Sockets.** Until 2026-12-11 the socket's lip hung down from its root, its lowest edge in mid-air, and
  needed support; the rod's neck moved to its other face to fix it, so a rod and socket from before then are
  replaced together. **Sockets exported before 2026-12-12 are the mirror image** of the right one (their slot
  opens towards the back gable, away from where the rod swings in): print a new one. The socket is optional.

### Door holes (front corners printed before 2026-12-05)

The front corners have the door surround's six holes since 2026-12-04, and the on-legs tunnel's four since
2026-12-05. For corners printed before that, print `door_drill_jig` (from `stl/door_drill_jig.stl`, about 70 g and
1.5 h), push it into the door opening from outside (point up) and drill
through its guides, 4 mm then 4.5 mm. [TUNNEL.md](TUNNEL.md) has the details and what to reprint.

**Door surrounds printed before 2026-12-11** have their bottom pair of holes behind the step, where no bolt fits
(the two slots in the step's top). Fit the other four bolts. Then, from inside the house, drill 4.5 mm through
the wall's holes 40° below the horizontal (and the inner ring, if it has none there), on into the surround (it
is solid there), and bolt those two. Fill the two slots in the step, and from inside the wall holes behind
them, with silicone.

### Third gable screw (panels and corners printed before 2026-12-07)

Panels and corners printed before 2026-12-07 have only 2 gable screws per panel: drill the third with the
fixed slope in place, on the same line as the other two and 81 mm further up the slope from the upper one
(measured along the roof). Easiest with `roof_drill_jig`: with the slope screwed down, take out a panel's two
gable screws, set the jig on the shingles with its two pegs in their holes and the guide hole up towards the
ridge, and hold it down. Drill 3.4 mm square to the roof through the guide, with tape on the bit 44 mm from
its tip: that is about 22 mm into the gable top below. Lift the jig off, open the hole through the panel
only to 4.8 mm (tape 9 mm from the tip), and put the two screws back. (The two jigs are mirror images: the one
that seats flat is the right one.) Without the jig, mark and drill the same holes by hand. There is no flat
pad there, so put a dab of silicone under the EPDM washer.

### Legs printed before 2026-12-06

They have a 6 mm nut pocket under the foot instead of the 10 mm hex pocket. Use a plain M6 nut with
threadlocker (a nyloc wouldn't reach its nylon), or M6 × 75 with a nyloc, trimmed 3 mm.

### Escape-hatch flap printed before 2026-12-07

It sits right on the foam tape and won't close over it: reprint the flap. The frame is unchanged.

### Ridge beam on older parts

- **Corners printed before 2026-12-07** have no hole at 255 mm in the gable seam flanges: leave that end-plate
  bolt out. A drill won't fit between the rafters there, and the four tab bolts hold the beam upright instead.
- **Fixed panels printed before 2026-12-07** have no flat round seats where the tab bolts come through: put a
  dab of silicone under the sealing washer there.
- **Beams printed before 2026-12-07** have short tabs 44 mm out, under the lid's ridge caps: reprint the beam.

## Design history

### Test prints

**First test print (2026-11-25, 0.6 mm nozzle):** print quality was good, and three things changed:

| Check | Result | Change |
|---|---|---|
| Seam cap | 0.8 mm of side-to-side play: too loose | `seam_cap_cl` 0.4 → 0.15 mm per side |
| Hinge | Wouldn't mesh: the fixed slope's gable screw nearest the ridge put its pad under the ridge caps' knuckles. The full roof had the same clash. | That screw is gone (the fixed slope then kept 8; a third gable screw per panel, 70 mm from the ridge line and clear of the caps and the lid's swing, was added on 2026-12-07, for 10). Also, the stop ears were landing at about 109°, before the lid's 111° balance point, so `hinge_stop` 126 → 134: the lid now rests open at about 117°. |
| Floor key | Flush, but sliding with 0.8 mm of play. Made 0.35 mm wider per side, it then held the halves 1 mm apart: the dovetail's 16° sides turn each 0.1 mm of width into about 0.5 mm along the seam. | The key is now at its drawn size, halfway between the two (the pockets are unchanged). To check one, print `stl/bowtie_key.stl` on its own, upside down as exported (about 15 minutes). Since 2026-11-29 the key also has a stopper above the slab, so it cannot fall through the pocket. |

Second test print: the seam cap and hinge passed. Third: the key at its drawn size fits flush, with the halves
closed and no play. **All joints pass.** To reprint just the changed pieces, load
`stl/test/seam_cap_slice.stl`, `stl/test/hinge_panel.stl`, `stl/test/hinge_cap.stl` (tree supports and an
8 mm brim on it) and `stl/bowtie_key.stl` on one plate. That's about 80 g and 2 h, using the first print's seam
edges and floor pockets.

**Breakaway test (2026-11-26, 0.6 mm nozzle):** the comb came off clean. No change needed.

**0.4 mm nozzle (2026-11-26):** the on-legs house with its tunnel sliced at about 5.7 kg and 180 h with 4 walls
everywhere, against 6.7 kg and 120 h with the 0.6 mm nozzle (as sliced then).

### Changes to parts

- **Ridge-cap brim.** 10 mm wasn't enough when the ridge caps were printed on 2026-12-05; it is 30 mm now.
- **On-legs tunnel.** Redesigned 2026-12-05; [TUNNEL.md](TUNNEL.md) has the reasons and the options that were
  compared. Both tunnel roofs were unchanged by the redesign.
- **Tunnel ramp.** The first ramp (2026-12-07, 306 mm long) came off the plate hot with a 60 mm layer split at
  one end. It glued back with acetone and ASA slurry. Its window-head combs had only ribs, and covered the wall
  but not the trim, so its heads came out stringy; since 2026-12-07 the combs have a solid top across the head's
  full depth, trim included.
- **Window retainers.** Since 2026-12-06 their nut pockets are turned so a flat faces the opening; older
  retainers work just as well.
- **Roof lid.** Until 2026-12-09 the lid had storm-screw holes and was held by turn buttons; the hinge and the
  two hook latches hold it now. A stay and rack (2026-12-09) held it open until the prop rod replaced them on
  2026-12-11.
- **Lid stop.** The seam caps and upstands as first built touch the lid's ridge caps from 109.5°. The sweep
  that would have caught it is `tools/lid_sweep.sh`; `tools/lid_sweep.sh -D seam_cap_end=31 -D seam_chamfer=0`
  runs it on the caps and upstands as first built.
- **Prop rod and socket.** Without the socket, the rod's head resting against the lid's underside held well
  enough in use (2026-12-12), so the socket became optional.
- **Mesh mat.** Until 2026-12-08 the mat printed on a 0.8 mm hot end at 0.56 mm layers, 1.6 h a tile, with 7 %
  infill at the finger tips; tiles printed that way fit and work the same.
- **Mounted door bolts (2026-12-12).** Before any were printed, the mounted door surround and the mounted tunnel
  moved to the on-legs bolt holes. The surround's bottom pair had been 60° below the horizontal, where the landing
  ledge's plate leaves no room for a bolt head. Of the mounted tunnel's four bolts, only one passed through its
  body: two were notches in its bottom edge and one fell just outside its closed end. Both now use the holes 40°
  below the horizontal, and the tunnel the two 40° above as well (4 × M4 × 30, as on legs), its doorway a
  teardrop like the on-legs box so they clear it.
