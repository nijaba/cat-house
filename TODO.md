# To do

- [x] Prepare a MakerWorld release: requirements, venues and announcement texts are in
  [release/MAKERWORLD.md](release/MAKERWORLD.md), with print-profile 3MFs alongside
- [ ] Print and photograph the house (≥ 3 real photos), the one thing blocking publication
- [x] Licence: CC BY-NC-SA 4.0
- [x] AIGC label on; repo public
- [x] Name the plates in the 3MFs (`tools/name_plates.py`)
- [ ] Publish and announce (see release/MAKERWORLD.md §6)
- [ ] Tunnel landing (deck): the four floor drains are cut from the bed up, so the outer two pierce the feet of the two
  posts at the ramp end. Start them just under the floor (`tunnel_landing_world`, the `drain_d` cylinders at
  `x1 - 14`), then re-export `tunnel_body` and swap it into `cat_cottage_H2D_tunnel_body.3mf`. Harmless in the
  first print (2026-12-04).
- [x] Hinged roof slope with turn-button latches
- [x] TPU mesh mat under the cushion: lets air and water through so the cushion stays dry, and keeps it off the floor
  (designed 2026-11-29: `tools/cushion_mat.scad`, `release/cat_cottage_H2D_cushion_mat.3mf`; not yet printed)
- [x] Bowtie keys could drop out of the floor: the pockets go straight through the slab. The key now has a stopper,
  2 mm wider above the slab, that rests on the slab's top, so it works with corners already printed (2026-11-29)
