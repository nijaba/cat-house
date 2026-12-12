# MakerWorld release plan: Cat Cottage

Status (v1.0.1, 2026-12-12): published on MakerWorld on 2026-12-12 as
https://makerworld.com/en/models/3804032-cat-cottage-weatherproof-outdoor-cat-house-h2d (model name cut to the
form's 50 characters: "Cat Cottage – Weatherproof Outdoor Cat House (H2D)"). Live profiles: 1 (on legs) and 7 (magnet boots);
6 (mesh mat) is in review. Profiles 2–5 (both tunnels, mounted, pane guides) wait for photos of a print (the
profile form requires at least one); until then their 3MFs are raw files of the model, each with a note, and an
"Other builds" paragraph in the description points to them (edit submitted 2026-12-12). v1.0.1 is tagged and released on GitHub
(https://github.com/nijaba/cat-house/releases/tag/v1.0.1, with the 7 project files of section 2 and the PDF
assembly guide). The house is built on its legs, with the door surround and the ridge beam, and in use; the
entrance tunnel is not fitted.

## 1. What MakerWorld requires, and where we stand

Sources: the [Model Upload Guidelines](https://wiki.bambulab.com/en/makerworld/tutorials/model-upload-guidelines),
the [Print Profile Upload Guidelines](https://wiki.bambulab.com/en/makerworld/tutorials/print-profile-upload),
[How to Upload Models](https://wiki.bambulab.com/en/makerworld/tutorials/how-to-upload-models), and the
[Community Guidelines](https://makerworld.com/en/community-guidelines) (updated 27 April 2026), all read
on 2026-11-20.

| Requirement | Rule | Status |
|---|---|---|
| Real photos | "at least three real printed images from different angles" that match the files. The cover should be a real photo; a render may be the cover only if it "closely match[es] the actual model". Blurry, cropped, unfinished or unassembled prints don't count. | ✅ Eight photos of the built house in `photos/` (section 7). Photos still to be taken: see section 7. |
| Print profile photos | Each print profile needs at least one photo of a print made with that profile. | ⏳ One photo per published profile (section 7). A profile with no print to photograph can't be published: attach its 3MF as a raw file or drop it (section 2). |
| Upload type | "Original", since it isn't a remix. | ✅ |
| Files | Raw model files (STL, SCAD and STEP are all accepted) plus a Bambu Studio 3MF as the print profile. Don't split one model across several uploads or profiles; variants go on separate plates. | ✅ The STLs, `cat_house.scad`, and the profiles listed in section 2. |
| Cloud slicing check | Each profile is re-sliced in the cloud: 5 min per plate, 15 min per file. It must use Bambu printer and filament presets only, and parts must stay clear of the plate edges and avoidance zones. | ✅ Local slicing with the stock Bambu ASA / H2D presets takes about 20–60 s per plate. Re-check the edge clearance in Bambu Studio after naming the plates. |
| Printer compatibility | The upload page lists the printers to check. | ⚠️ The corner modules are 320 mm tall, so only the H2 series fits (H2D and H2S). Untick the X1, P1, A1 and P2S. Every project file is for the H2D, the magnet boot's included. |
| Title, description, category, tags | Required, and they must match the files. Profile titles must not say "fast", "best", "perfect", "guaranteed" or "official". | ✅ Drafted in section 3. |
| Licence | Choose one: Standard Digital File License, CC BY, CC BY-SA, CC BY-NC, CC BY-NC-SA, CC BY-ND, CC BY-NC-ND or CC0. (CC0 additionally needs a photo of your own print.) | ✅ **CC BY-NC-SA 4.0** (decided 2026-11-20). |
| AI-generated content | MakerWorld asks creators to label models that are "mostly or entirely AI-generated" as AIGC; mislabelled models can lose visibility or be removed. AI-generated images are not allowed as model photos. | ✅ **Tick the AIGC label** (decided 2026-11-20) and keep the one-line note at the end of the description. The OpenSCAD renders are not AI images, but keep them in the gallery after the real photos, not as the cover. |
| Bill of materials | Optional. A BOM field lists filaments and non-printed parts. | ✅ Written in `release/BOM.md` and entered in the BOM field (2026-12-12, approved and live the same day). |
| Off-platform links | The guidelines forbid using the account to "redirect users off-platform". | ✅ The repo is public: https://github.com/nijaba/cat-house. Keep the page self-contained, with one plain "Source" link at the end of the description. |
| Customize button (Parametric Model Maker) | Uploading the `.scad` adds a **Customize** button. It runs OpenSCAD with the Customizer parameters on Bambu's servers. | ✅ Tested 2026-12-12: the parameter groups load, and a corner module (`corner_fl`) and a roof panel (`roof_fl`) each render in about 3–4 s and show on the plate. The default `assembly` also renders (about 560 × 553 × 396 mm), but it is bigger than the bed, so the viewer shows only a red out-of-bounds tint: pick one printable part to see it. A "Customize:" paragraph after "Sized for" in the description says so (edit submitted 2026-12-12, in review). |
| Exclusive programme | Needs 100 cumulative prints across your models first. | ➖ Not eligible yet; leaves us free to post elsewhere too. |

## 2. Files to upload

- **Raw files:** `cat_house.scad`, the README as the printing guide, and the STLs. `git ls-files` lists 74;
  upload 70:
  - 63 in `stl/`: the house, mount and tunnel parts, the cushion mat tiles, the ridge beam, its end plates and
    spacer, the four prop rod parts (`prop_rod`, `prop_socket`, `prop_bracket`, `prop_clip`), and the mirrored
    latch hooks and keepers. Of these:
    - retrofit-only, for houses printed before v1.0.0: `roof_drill_jig`, `door_drill_jig`;
    - `ridge_front` and `ridge_back`, the ridge caps one by one: spares for reprinting one cap. The part to
      print is `ridge_pair`, both caps as one object, which carries the painted tree supports and the 30 mm
      brim in the project files;
    - optional and untested: `screw_cap_m4_base`, `screw_cap_m4_cap`, `screw_cap_roofing_base`,
      `screw_cap_roofing_cap` (no project file);
    - optional: `magnet_boot`, with its own project file; built and in use.
    Upload the screw caps and the magnet boot (useful options). Leave out the two jigs and the two single ridge
    caps: a new builder never needs them, and they stay in the repo.
  - 8 test pieces in `stl/test/` and the 3 pane-cutting guides in `stl/jig/`.
- **Assembly:** the steps come from the README's Assembly section. A PDF assembly guide may be attached as
  well, once it matches the README (section 6).

Print profiles, all on the H2D with a 0.6 mm nozzle and 0.30 mm layers. Plate counts are checked against
`release/*.3mf`. The four ASA profiles carry three filaments, grey walls, white roof and green trim; every
plate prints with one of them, so mapping all three to one spool prints the house in one colour, and an H2S
prints them too. Bambu ASA, the textured PEI plate, 4 walls (3 on the corner modules), 15 % gyroid and a 5 mm
brim (other widths where the README's brim rule names them):

1. **"On legs":** `release/cat_cottage_H2D_on_legs.3mf`, 18 plates: the test coupons and the breakaway test
   (1–2), the four corner modules (3–6), the four roof panels (7–10), the ridge caps (11, painted tree
   supports, 30 mm brim), the small parts (12–15), the prop rod set (16, solid), the door surround (17, skipped
   with the tunnel) and the ridge beam (18, optional). The main profile.
2. **"Entrance tunnel on legs (optional)":** `release/cat_cottage_H2D_on_legs_tunnel.3mf`, 5 plates: landing
   box (tree (auto) supports under its window heads, set on the part), ramp, base upside down at 5 % infill,
   and the two tunnel roofs. Print it with profile 1, skipping its plate 17.
3. **"Fence, post, wall or tree mount":** `release/cat_cottage_H2D_mounted.3mf`, 24 plates: the tests, the
   `_mount` corners and roof panels, the shared parts as in profile 1, the step-less door surround (17), the
   landing ledge (18), the cleats (19–20), the tree plate (21, tree only), the printed brackets (22–23,
   optional, 6 walls and 40 % gyroid) and the ridge beam (24, optional). The description says which plates
   each mount skips.
4. **"Entrance tunnel, mounted (optional)":** `release/cat_cottage_H2D_mounted_tunnel.3mf`, 6 plates: tunnel
   body and roof for a post or tree (1–2); for a wall, the `_away` corner, landing ledge, tunnel body and roof
   (3–6), which replace plates 3 and 18 of profile 3.
5. **"Pane cutting guides (optional)":** `release/cat_cottage_H2D_pane_jig.3mf`, 1 plate, in ASA-CF, which
   needs a hardened nozzle; about 0.11 kg and 2.4 h.
6. **"TPU mesh mat under the cushion (optional)":** `release/cat_cottage_H2D_cushion_mat.3mf`, 4 plates, one
   tile each (the tile and its mirror image, twice). **Bambu TPU 95A HF** from the external spool: 0.42 mm
   layers, 1 wall, no top or bottom layers, gyroid graded from 20 % to 10 %. About 1.8 h and 85 g per tile.
   Say so in the profile description, since it does not use ASA.
7. **"Magnet boots (optional)":** `release/cat_cottage_H2D_magnet_boot.3mf`, 2 plates: one boot to check the
   fit, then four. **Bambu TPU 95A**, 0.30 mm layers, a pause before layer 11 on both plates to drop in the
   magnets. About 27 g and 1 h 45 min a boot.

Profiles 2–7 are allowed as separate profiles because each is a variant with different parts. The screw caps
(untested, no project file) go up as raw STLs only.

- **Plate names** are set in every release 3MF by `tools/name_plates.py` (for example "Corner FL (print first
  and check)" in `on_legs`, "Tree plate (tree only)" in `mounted`); run it again after re-exporting a project
  file. Open each 3MF once in Bambu Studio and slice to confirm before uploading.

## 3. Listing text (draft)

**Model name:** Cat Cottage – Weatherproof Outdoor Cat House (parametric, H2D)

**Category:** Household → Pets, or the closest pet category on the upload form.

**Tags:** cat house, outdoor cat house, cat shelter, pet house, feral cat shelter, weatherproof, ASA,
H2D, large format, OpenSCAD, parametric, customizable, cottage, tree mount, fence mount

**Description:**

> A cosy cottage for an outdoor cat that holds up to sun, heat and storms. It has lap siding,
> board-and-batten gables, shuttered windows, a fish-scale shingle roof, and a round entrance with a
> rain hood.
>
> **Sized for** a cat of about 5 kg and a standard **40 × 40 cm (16 in) cushion or round pet bed**.
> The interior is 43 × 43 cm. The OpenSCAD source has parameters for other cushion sizes.
>
> **Customize:** the Customize button renders one part at a time. Under **part**, pick a printable piece
> (a corner module, a roof panel…) before you click Generate: the default, the whole assembled house, is
> bigger than the build plate, so the preview shows only a red tint.
>
> **Weatherproof by design.** Deep roof overhangs, the hood and a raised sill keep rain off the
> entrance. Shingles, a standing seam and battens cover every joint. Every ledge has a sloped top, so
> nothing holds water. The floor has drainage ribs and 124 drain holes and sits 6 cm up on legs. Slanted
> louvres in the gable and under the eaves let hot air out.
>
> **Build it your way.** Stand it on its legs, or hang it on a fence, wall or tree. The mount goes on
> the long side wall and a landing ledge leads to the door. It hangs on a French cleat with lock
> screws on a fence, or on a strapped tree plate; two steel shelf brackets carry it from below.
> Checked by hand for a 20 kg load.
>
> **Supports are built in** as breakaway combs that snap out; only the ridge caps (and the on-legs tunnel's
> landing box) use the slicer's tree supports, already set in the profiles. Prints on a Bambu Lab **H2D or
> H2S**: the corner modules are 320 mm tall, so it needs an H2-series build volume. There are 4 corner modules
> that bolt together, 4 roof panels, the ridge caps, the door surround, the escape hatch, the legs and the lid's
> prop rod. Optional: an entrance tunnel for the house on legs (a landing box on a vaulted base and a ramp, with
> four glazed windows), a ridge beam for a roof cats sit on, and a TPU mesh mat under the cushion.
>
> **Material:** ASA is strongly recommended for outdoor use; PLA softens in summer sun. Light colours
> keep it cooler.
>
> **Filament** (0.6 mm nozzle, test prints and prop rod included): 5.7 kg on legs, 5.9 kg on a fence, 6.6 kg
> on a tree, so buy 7–8 × 1 kg spools in one colour. On legs with the entrance tunnel: 6.9 kg, 8 spools in one
> colour or 9 in three (grey walls, white roof, green trim: every profile is set up for both).
>
> **Opening roof:** one slope lifts on a ridge hinge, rests on a fold-away prop rod at 100°, and is held
> shut by two hook latches, so you can swap the cushion without tools. A rib under the ridge cap and foam
> under the lid keep it watertight. Glazed windows (four on legs, two when mounted) show whether the cat
> is home.
>
> A one-way escape flap in the back wall lets the cat out but stays shut against wind.
>
> **Print time:** about 107 h on legs with the 0.6 mm nozzle, about 130 h with the entrance tunnel. A 0.4 mm
> nozzle takes about 40 % longer.
>
> **Prop rod:** a plate of each build profile (115 g, about 3 h 50 min). Its socket is optional.
>
> **Optional mesh mat:** four TPU tiles fill the floor under the cushion and keep it off the wet. They
> print in TPU 95A HF on the same 0.6 mm nozzle (about 1.8 h each); the rest of the house is ASA.
>
> **Hardware:** stainless M3/M4/M5/M6 bolts and #8 roofing screws with EPDM washers (full list in the
> BOM).
>
> **Assembly:** (paste the steps from the README's Assembly section, or point to the attached PDF assembly
> guide if it is kept)
>
> *Designed in OpenSCAD with the help of an AI assistant (Claude); every part was test-sliced, and the
> photos show my own print.*
>
> Source (OpenSCAD, build script, guide): https://github.com/nijaba/cat-house
>
> **Licence:** CC BY-NC-SA 4.0. Print it, share it and remix it with credit; no commercial use, and remixes
> keep the same licence.
>
> **Contributions welcome:** report how your print fitted, share a make, or send a fix or a new option
> through the GitHub repo (issues and pull requests).

**Print profile titles:**
1. `H2D 0.6 · ASA · On legs · 18 plates`
2. `H2D 0.6 · ASA · Entrance tunnel on legs · 5 plates`
3. `H2D 0.6 · ASA · Fence, post, wall or tree mount · 24 plates`
4. `H2D 0.6 · ASA · Entrance tunnel, mounted · 6 plates`
5. `H2D 0.6 · ASA-CF · Pane cutting guides · 1 plate`
6. `H2D 0.6 · TPU 95A HF · Mesh mat under the cushion · 4 plates`
7. `H2D 0.6 · TPU 95A · Magnet boots · 2 plates`

## 4. Where to announce, in order

1. **MakerWorld itself.** Tick **"Community Post"** when publishing, which syncs an announcement to the
   community feed. Also check [makerworld.com/contests](https://makerworld.com/contests) for a running
   pets, home or outdoor contest and enter it if one fits.
2. **Bambu Lab forum** ([forum.bambulab.com](https://forum.bambulab.com)), in the MakerWorld or showcase
   category. H2D owners hang out there, and they are the only people who can print it as-is.
3. **Reddit**, spread over a few days and each post with real photos:
   - r/BambuLab: the H2D angle
   - r/functionalprint: it requires photos of the part in use, so it needs a cat-in-house photo
   - r/3Dprinting: use the "Show-off" flair and follow its self-promotion ratio rules
   - r/openscad: the parametric, plain-OpenSCAD angle
   - Read each subreddit's rules before posting; some ban links in the post body and want them in a
     comment.
4. **Community-cat / TNR groups** on Facebook and Nextdoor, and local Florida groups. These are people
   who build shelters for outdoor cats. Lead with the cat and the weatherproofing, not the printer.
5. **Short video** (Instagram Reels, TikTok or YouTube Shorts): a time-lapse of a corner module printing,
   the assembly, and the cat moving in. Use the same text with the MakerWorld link in the bio or caption.

Post on MakerWorld first and wait until the listing is live. Then share the link, and answer comments
for the first two days, because early engagement drives MakerWorld's ranking.

## 5. Announcement texts (drafts)

**Bambu forum / r/BambuLab**

> **Title:** I designed a weatherproof outdoor cat cottage for the H2D: 6 kg of ASA, supports built in
> (posted on the forum as `release/announce_bambu_forum.md`)
>
> Our outdoor cat needed a proper house for Florida weather, so I designed one to use the H2D's full
> build height. It has 4 corner modules (320 mm tall) that bolt together, a fish-scale shingle roof in
> 4 panels, and a round door with a rain hood. The floor has drainage ribs and sits on legs, and louvres
> vent the heat.
>
> It's fully parametric in OpenSCAD. It's sized for a 40 cm cushion, and one parameter changes that.
> You can stand it on legs or mount it on a fence, wall or tree, with
> a landing ledge to the door. The roof lifts on a hinge to swap the cushion, there is a one-way escape
> flap, and an optional tunnel keeps driven rain out.
>
> Print profiles for the H2D are included (18–24 plates, Bambu ASA, about 110 h). Free on MakerWorld:
> [link]
>
> The source is on GitHub (https://github.com/nijaba/cat-house, CC BY-NC-SA 4.0), and fit reports, fixes and
> new options are welcome there. Happy to answer questions about the design, ASA on the H2D, or holding up in
> a hurricane season.

**r/functionalprint**

> **Title:** Outdoor cat house that drains, vents and survives the Florida sun (ASA, 6 kg)
>
> [photo of the cat in the house] Bolt-together modules, shingled roof with a standing seam, raised
> floor with 124 drain holes, slanted louvres. Stainless hardware throughout. Hangs on a fence with a
> French cleat or straps to a tree. The roof lifts on a hinge to swap the cushion, there is a one-way escape
> flap, and an optional tunnel keeps driven rain out. Files and assembly guide: [link]

**r/openscad**

> **Title:** A parametric cat cottage in plain OpenSCAD (no libraries) that splits itself into
> bed-sized parts
>
> Change the cushion size and it re-sizes the house, then checks that every part still fits a
> 325 × 320 × 325 mm bed (`assert`s on each part). It flattens the roof panels and ridge caps into
> print orientation and exports everything with one script. The textures are all CSG: V-groove lap
> siding, fish-scale shingles, louvres. Code and STLs: https://github.com/nijaba/cat-house (CC BY-NC-SA 4.0);
> issues and pull requests welcome.

**Facebook / TNR groups**

> Made a 3D-printed outdoor cat house built for Florida weather. It's raised off the ground, the floor
> drains, rain stays out of the door, and it's vented for summer heat. It fits a standard 40 cm cat
> bed and can hang on a fence or tree, with a ledge up to the door. The roof lifts on a hinge to swap the
> cushion, there is a one-way escape flap, and an optional tunnel keeps driven rain out. The design is free if you or
> someone you know has a large 3D printer: [link]

**Short-video caption**

> Printed a cottage for our outdoor cat 🐈 6 kg of ASA, 110 hours, supports built in. Free files on
> MakerWorld. #3Dprinting #BambuLab #H2D #cathouse #catsofinstagram

## 6. Remaining to-do before publishing

- [x] Print and assemble the house (on legs, with the door surround and the ridge beam; in use; tunnel not fitted)
- [x] Take the house photos (section 7); a cat photo and the unprinted profiles' photos are still missing
- [x] Profiles: publish all of them as profiles (owner's decision, 2026-12-12), profile 1 (on legs, door
      surround) stays the main one. Profiles 2, 3 and 4 (tunnel on legs, mounted, mounted tunnel) have no
      print yet, nor do plates 22–23 of profile 3 (printed brackets): MakerWorld asks for a photo of a print made
      with each profile, so check on the upload form whether it accepts them without one
- [x] Project files: 19 merged into 7, one per build and tunnel plus the three optional ones, three filaments
      in each ASA file (2026-12-12, `tools/merge_3mf.py`); the tunnel roofs are plates 4–5 of `on_legs_tunnel`
- [x] Plate thumbnails: drawn with OpenSCAD for every plate of the 7 files, in the current colours (2026-12-12)
- [x] Write the BOM text per build, with totals per size (`release/BOM.md`, 2026-12-12); entered in the MakerWorld BOM field and approved the same day: Bambu ASA grey 3, white 2, green 2 and TPU 95A HF black 1 as filaments, the rest as 31 "other parts" rows with on-legs counts and the other builds in the notes
- [x] Magnet boots and screw caps: upload as raw STLs; the retrofit-only jigs (`roof_drill_jig`,
      `door_drill_jig`) are left out
- [x] README clean-up (retrofits moved out, prop rod as its own assembly step)
- [x] Assembly: the description points to the PDF guide, attached under Documentation
- [x] PDF assembly guide attached (the v1.0.1 release asset)
- [x] Test the Customize button after upload (2026-12-12): works for single parts; the default `assembly` is larger than the bed and shows as a red tint
- [x] Commit and push; v1.0.1 released on GitHub with the 7 project files and the PDF assembly guide
      (2026-12-12)
- [x] Description: prop rod, glazed windows, tunnel, ridge beam, mat (2026-12-12)
- [x] Profile titles: numbered 1–7 (2026-12-12)
- [x] STL count: 63 in `stl/` (2026-12-12)
- [x] Licence: CC BY-NC-SA 4.0
- [x] AIGC label: on
- [x] Name the plates in the 3MFs (`tools/name_plates.py`, 2026-11-29)
- [x] GitHub repo public and linked in the description; v1.0.0 released (2026-12-12)
- [x] Publish on MakerWorld with Community Post on (2026-12-12); profiles 1, 6 and 7 added
- [ ] Profiles 2–5: their 3MFs are raw files for now; make each a profile once a print of it can be photographed
- [ ] AIGC label: the upload form has no such field (2026-12-12); the description's last line discloses the AI help
- [x] Announcements done 2026-12-12 (section 4): Bambu forum posted 2026-12-12 in Share your prints
      (https://forum.bambulab.com/t/weatherproof-outdoor-cat-cottage-for-the-h2d-6-kg-of-asa-supports-built-in/264295;
      text in `release/announce_bambu_forum.md`, title cut to the forum's 80 characters); Reddit done 2026-12-12: r/BambuLab, r/3Dprinting and r/openscad (drafts for the others in `release/announce_reddit.md`; r/functionalprint waits for a cat photo); Facebook: Gulfport, Florida and MakerWorld Unofficial Group (`release/announce_fb_makerworld.md`) posted 2026-12-12; TNR text in `release/announce_tnr.md`. Left for later: r/functionalprint once there's a cat photo, and the video

## 7. Photos

Taken 2026-12-12, in `photos/` (2000 × 1500, metadata stripped). The house is on legs with the door surround,
ridge beam, prop rod, TPU mat and magnet boots (yellow) fitted.

| Photo | Shows | Use |
|---|---|---|
| `photos/door_side.jpg` | Door gable three-quarter: round door, hood and step, windows, seam cap | ✅ Cover |
| `photos/door_side_sun.jpg` | Door gable and long side in sun: shingles, ridge caps, seam cap | ✅ Gallery; roof close enough for the roof shot |
| `photos/hatch_side.jpg` | Hatch gable three-quarter: escape hatch, latch, legs | ✅ Gallery |
| `photos/hatch_side_roof.jpg` | Hatch gable from above: hinge knuckles, roofing screws, windows | ✅ Gallery |
| `photos/lid_open_prop_rod.jpg` | Lid open on the prop rod: ridge beam, seal tape, cushion over the mat | ✅ Gallery; prop rod and ridge beam profiles |
| `photos/escape_hatch_open.jpg` | Escape hatch flap lifted | ✅ Gallery |
| `photos/latch_closeup.jpg` | Hook latch closed under the lid, hatch hood | ✅ Gallery |
| `photos/inside_windows.jpg` | Inside: windows, vents, eave corbels | ✅ Gallery |

Still missing:
- ⏳ A cat in or at the house (needed for r/functionalprint; "ideally" for MakerWorld).
- ⏳ Profile photos with no print yet: entrance tunnel on legs, pane cutting guides, mounted house, printed
  brackets, mounted tunnel. The TPU mat only shows as red mesh under the cushion; a photo of the mat alone
  would serve its profile better.

Renders may follow the photos in the gallery, never as the cover.
