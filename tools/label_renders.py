#!/usr/bin/env python3
# Labels the assembly-guide pictures: build.sh renders each one (a view module in cat_house.scad) into a scratch
# folder, with its OpenSCAD arguments in NAME.args and its console output in NAME.log; this adds the labels, leader
# lines, legends and insets and writes renders/NAME.png.
# Leader lines end on points of the model: the view module echoes them ("ANCHOR name x y z", world mm), and they are
# projected with the same camera OpenSCAD used, so they follow the model if its parameters change. Only the label
# boxes' places (pixels) are set here.
# Usage: python3 tools/label_renders.py RAW_DIR OUT_DIR [NAME ...]   (needs Pillow; without it, nothing is changed)
import math, os, re, sys

try:
    from PIL import Image, ImageDraw, ImageFont
except ImportError:
    print("label_renders: Pillow (python3 -m pip install pillow) is missing; the labelled pictures were not updated")
    sys.exit(0)

INK = (34, 34, 34)
HI = (224, 160, 48)
FONTS = ["DejaVuSans.ttf", "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", "/Library/Fonts/Arial.ttf",
         "/System/Library/Fonts/Supplemental/Arial.ttf", "C:/Windows/Fonts/arial.ttf"]
BOLD = ["DejaVuSans-Bold.ttf", "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", "/Library/Fonts/Arial Bold.ttf",
        "/System/Library/Fonts/Supplemental/Arial Bold.ttf", "C:/Windows/Fonts/arialbd.ttf"]


def font(size, bold=False):
    for f in (BOLD if bold else FONTS):
        try:
            return ImageFont.truetype(f, size)
        except OSError:
            pass
    return ImageFont.load_default(size)


# ---- camera: OpenSCAD's --camera=tx,ty,tz,rx,ry,rz,dist (22.5 degree field of view), perspective or ortho ----
class Camera:
    def __init__(self, args):
        self.size, self.cam, self.ortho = (800, 600), None, False
        for a in args:
            if a.startswith("--imgsize="):
                self.size = tuple(int(v) for v in a.split("=")[1].split(","))
            elif a.startswith("--camera="):
                self.cam = [float(v) for v in a.split("=")[1].split(",")]
            elif a == "--projection=ortho" or a == "--projection=o":
                self.ortho = True
        if self.cam is None or len(self.cam) != 7:
            raise SystemExit("label_renders: needs a 7-value --camera")

    def __call__(self, p):
        tx, ty, tz, rx, ry, rz, d = self.cam
        x, y, z = p[0] - tx, p[1] - ty, p[2] - tz
        def rot(a, u, v):
            c, s = math.cos(math.radians(a)), math.sin(math.radians(a))
            return c*u - s*v, s*u + c*v
        x, y = rot(-rz, x, y)          # the model turns by -rz about z, -ry about y, 90 - rx about x
        z, x = rot(-ry, z, x)
        y, z = rot(90 - rx, y, z)
        W, H = self.size
        h = d*math.tan(math.radians(11.25)) if self.ortho else (y + d)*math.tan(math.radians(11.25))
        return ((x/(h*W/H) + 1)/2*W, (1 - z/h)/2*H)


def load(raw, name):
    with open(os.path.join(raw, name + ".args")) as f:
        args = [l.strip() for l in f if l.strip()]
    anchors = {}
    log = os.path.join(raw, name + ".log")
    if os.path.exists(log):
        with open(log) as f:
            for m in re.finditer(r'ANCHOR (\S+) (\S+) (\S+) (\S+)"', f.read()):
                anchors[m.group(1)] = tuple(float(v) for v in m.group(2, 3, 4))
    return Image.open(os.path.join(raw, name + ".png")).convert("RGBA"), Camera(args), anchors


# ---- drawing ----
def text_box(d, xy, text, f, align="l", pad=7, fill=(255, 255, 255, 235), outline=INK, color=INK):
    """a label box; xy is the middle of its left edge (align l), right edge (r) or centre (c). Returns the box."""
    l, t, r, b = d.multiline_textbbox((0, 0), text, font=f, spacing=4)
    w, h = r - l + 2*pad, b - t + 2*pad
    x = xy[0] if align == "l" else xy[0] - w if align == "r" else xy[0] - w/2
    y = xy[1] - h/2
    box = (x, y, x + w, y + h)
    d.rounded_rectangle(box, radius=6, fill=fill, outline=outline, width=2)
    d.multiline_text((x + pad - l, y + pad - t), text, font=f, fill=color, spacing=4)
    return box


def nearest_on_box(box, p):
    x0, y0, x1, y1 = box
    return (min(max(p[0], x0), x1), min(max(p[1], y0), y1))


def leader(d, box, p, color=INK):
    q = nearest_on_box(box, p)
    d.line([q, p], fill=color, width=3)
    d.ellipse((p[0] - 5, p[1] - 5, p[0] + 5, p[1] + 5), fill=color, outline=(255, 255, 255), width=1)


def draw_labels(img, proj, anchors, spec, f, offset=(0, 0), scale=1.0):
    """label boxes are placed in pixels of the final picture, from offset (an inset's corner)"""
    d = ImageDraw.Draw(img)
    def at(a):
        if isinstance(a, str):
            if a not in anchors:
                raise SystemExit("label_renders: no anchor " + a)
            p = proj(anchors[a])
        else:
            p = a
        return (offset[0] + p[0]*scale, offset[1] + p[1]*scale)
    for a, b in spec.get("lines", []):   # thin straight lines, e.g. a centre line
        d.line([at(a), at(b)], fill=INK, width=2)
    for a, b in spec.get("dashed", []):
        pa, pb = at(a), at(b)
        n = max(int(math.hypot(pb[0] - pa[0], pb[1] - pa[1])/14), 1)
        for i in range(0, n, 2):
            d.line([(pa[0] + (pb[0] - pa[0])*i/n, pa[1] + (pb[1] - pa[1])*i/n),
                    (pa[0] + (pb[0] - pa[0])*(i + 1)/n, pa[1] + (pb[1] - pa[1])*(i + 1)/n)], fill=INK, width=4)
    for c, a, b, r, text in spec.get("angles", []):   # an arc from ray c-a to ray c-b, r pixels out, and its text
        pc, pa, pb = at(c), at(a), at(b)
        aa = math.degrees(math.atan2(pa[1] - pc[1], pa[0] - pc[0]))
        ab = math.degrees(math.atan2(pb[1] - pc[1], pb[0] - pc[0]))
        if (ab - aa) % 360 > 180:
            aa, ab = ab, aa
        d.arc((pc[0] - r, pc[1] - r, pc[0] + r, pc[1] + r), aa, ab, fill=INK, width=3)
        m = math.radians(aa + ((ab - aa) % 360)/2)
        tf = font(20, True)
        tw = d.textlength(text, font=tf)
        d.text((pc[0] + (r + 22)*math.cos(m) - tw/2, pc[1] + (r + 22)*math.sin(m) - 12), text, font=tf, fill=INK)
    for lab in spec.get("labels", []):
        text, targets, pos = lab[0], lab[1], lab[2]
        align = lab[3] if len(lab) > 3 else "l"
        if isinstance(targets, str) or (targets and isinstance(targets[0], (int, float))):
            targets = [targets]
        pts = [at(t) for t in targets]
        pos = (offset[0] + pos[0], offset[1] + pos[1])
        box = text_box(d, pos, text, f, align)
        for p in pts:
            leader(d, box, p)
        text_box(d, pos, text, f, align)   # again, over its own leaders


def title(img, text, sub=None, at=(24, 18)):
    d = ImageDraw.Draw(img)
    d.text(at, text, font=font(30, True), fill=INK)
    if sub:
        d.multiline_text((at[0], at[1] + 40), sub, font=font(20), fill=(70, 70, 70), spacing=4)


def legend(img, items, xy):
    d = ImageDraw.Draw(img)
    f = font(20)
    x, y = xy
    for color, text in items:
        d.rounded_rectangle((x, y, x + 26, y + 26), radius=4, fill=color, outline=INK, width=1)
        d.text((x + 36, y + 2), text, font=f, fill=INK)
        y += 36


def inset(img, raw, name, spec, rect, f):
    """paste picture NAME (cropped to spec['crop'], pixels of its own render) into rect, with its labels"""
    sub, proj, anchors = load(raw, name)
    cx0, cy0, cx1, cy1 = spec.get("crop", (0, 0) + sub.size)
    sub = sub.crop((cx0, cy0, cx1, cy1))
    s = min((rect[2] - rect[0])/sub.width, (rect[3] - rect[1])/sub.height)
    sub = sub.resize((round(sub.width*s), round(sub.height*s)), Image.LANCZOS)
    ox, oy = rect[0], rect[1]
    img.alpha_composite(sub, (ox, oy))
    d = ImageDraw.Draw(img)
    d.rectangle((ox, oy, ox + sub.width, oy + sub.height), outline=INK, width=3)
    draw_labels(img, lambda p: (proj(p)[0] - cx0, proj(p)[1] - cy0), anchors, spec, f, (ox, oy), s)
    if spec.get("caption"):
        d.text((ox, oy - 30), spec["caption"], font=font(20, True), fill=INK)


# ---- the pictures ----
SPECS = {}
SPECS["glossary"] = dict(
    title="Part names", sub="Left and right as you stand outside, facing the door.",
    labels=[
        ("ridge caps (2)", ["ridge_back", "ridge_front"], (300, 140)),
        ("saddle", "saddle", (300, 205)),
        ("seam cap", "seam_cap", (40, 290)),
        ("lid (left slope):\nlifts to open", "lid", (40, 375)),
        ("latch", "latch", (40, 455)),
        ("gable", "gable", (40, 520)),
        ("door surround:\nhood", "hood", (40, 595)),
        ("door surround:\nstep", "step", (40, 700)),
        ("hinge knuckles", "knuckles", (1170, 190), "r"),
        ("fixed slope (right):\nscrewed down", "fixed", (1170, 290), "r"),
        ("standing seam\n(under its cap)", "seam_end", (1170, 440), "r"),
    ])
SPECS["glossary"]["insets"] = [("glossary_corbel", dict(
    caption="Inside, under the right eave", crop=(150, 150, 950, 700),
    labels=[("eave corbel", "corbel", (12, 205))]), (850, 640, 1190, 890))]


SPECS["door_bolts"] = dict(
    title="Door bolt circle, on legs (step 7)", sub="The front wall from outside, door surround (with its step) off.",
    lines=[("h180", "h0"), ("centre", "h300"), ("centre", "h320"), ("centre", "h240")],
    angles=[("centre", "h0", "h320", 70, "40°"), ("centre", "h0", "h300", 115, "60°"),
            ("centre", "h180", "h240", 115, "60°")],
    labels=[
        ("The surround's outline", "outline", (700, 130)),
        ("Its upper pair: under the surround's\nflange, sealed by its silicone", ["h40"], (700, 440)),
        ("The surround's bottom pair go in\nthe tunnel's lower holes, 40° down", ["h320"], (700, 590)),
        ("Not used: fill these two\nwith silicone first", ["h240", "h300"], (330, 790), "c"),
        ("latch hook (step 10)", "latch_hole", (40, 210)),
    ],
    legend=((700, 250), [(HI, "door surround: 6 × M4 × 25"), ((47, 111, 200), "tunnel's 4 holes, ±40°"),
                         ((200, 64, 47), "not used, fill")]))
SPECS["door_bolts_mount"] = dict(
    title="Door bolt circle, mounted (step 7)", sub="The front wall from outside, door surround (no step) off.",
    lines=[("h180", "h0"), ("centre", "h300"), ("centre", "h320"), ("centre", "h240")],
    angles=[("centre", "h0", "h320", 70, "40°"), ("centre", "h0", "h300", 115, "60°"),
            ("centre", "h180", "h240", 115, "60°")],
    labels=[
        ("The surround's outline", "outline", (700, 130)),
        ("Its upper pair: under the surround's\nflange, sealed by its silicone", ["h40"], (700, 440)),
        ("The surround's bottom pair go in\nthe tunnel's lower holes, 40° down", ["h320"], (700, 560)),
        ("The landing ledge's plate, 6 mm off\nthe wall: no bolt head fits behind it", "ledge", (700, 680)),
        ("Not used: fill these two\nwith silicone first", ["h240", "h300"], (330, 790), "c"),
        ("latch hook (step 10)", "latch_hole", (40, 210)),
    ],
    legend=((700, 250), [(HI, "door surround: 6 × M4 × 25"), ((47, 111, 200), "tunnel's 4 holes, ±40°"),
                         ((200, 64, 47), "not used, fill")]))


SPECS["roof_seam_section"] = dict(
    title="Standing seam, cut across at a bolt (step 8)",
    sub="Pulled apart to show the order; bottom right, bolted up.",
    labels=[
        ("front panel", "front_panel", (40, 640)),
        ("back panel", "back_panel", (1170, 430), "r"),
        ("the two upstands:\nthe standing seam", ["front_up", "back_up"], (40, 470)),
        ("silicone bead down\none face, eave to ridge", "bead", (40, 760)),
        ("seam cap: slides over\nthe rib from the eave", "cap", (40, 200)),
        ("M4 × 20 button head and\na washer, 3 per seam", ["bolt", "washer_head"], (40, 330)),
        ("washer and nyloc", "nut", (1170, 200), "r"),
    ])
SPECS["roof_seam_section"]["insets"] = [("roof_seam_closed", dict(
    caption="Bolted up", crop=(330, 140, 930, 640), labels=[]), (820, 590, 1180, 880))]


SPECS["fixed_slope_screws"] = dict(
    title="The fixed slope's 10 roofing screws (step 8)",
    sub="Seen square to the right slope: ridge at the top, eave at the bottom, front gable on the left.",
    dashed=[("tapefront0", "tapefront1"), ("tapeback0", "tapeback1")],
    labels=[
        ("3 into the\nfront gable\ntop", ["gfront0", "gfront1", "gfront2"], (20, 470)),
        ("3 into the\nback gable\ntop", ["gback0", "gback1", "gback2"], (1180, 470), "r"),
        ("2 into the eave corbels under each panel", ["efront0", "efront1", "eback0", "eback1"], (600, 860), "c"),
        ("foam tape under the\nslope, on the gable top", "tapefront2", (20, 650)),
        ("hinge knuckles", "knuckles", (20, 290)),
    ])


SPECS["hinge_exploded"] = dict(
    title="Ridge and hinge (step 9)", title_at=(24, 790),
    sub="Pulled apart along the ridge, seen from the lid side;\nthe front gable is at the bottom right.",
    labels=[
        ("hinge rod: one M4 rod, 558–560 mm,\nthrough every knuckle of both caps", "rod", (1180, 430), "r"),
        ("washer and acorn nut", ["washer_front", "nut_front"], (1180, 860), "r"),
        ("washer and acorn nut\n(back end)", ["washer_back", "nut_back"], (430, 40)),
        ("saddle over the joint:\n2 × M4 × 20, lid side", ["saddle", "bolt_front2"], (24, 230)),
        ("ridge caps: bolted to\nthe lid only, 4 × M4 × 16", ["bolt_front0", "bolt_front1"], (24, 480)),
        ("knuckles: white on the fixed\nslope, green on the ridge caps", ["knuckle_fixed", "knuckle_cap"], (700, 110)),
        ("lid (left slope)", "lid", (24, 640)),
        ("fixed slope (right)", "fixed", (1180, 250), "r"),
    ])


SPECS["latch"] = dict(
    title="Roof latch, front gable (step 10)", sub="From outside, lid shut and latched. The back gable's is its mirror image.",
    labels=[
        ("keeper: 2 roofing screws down\nthrough the lid into it", "keeper", (24, 200)),
        ("its pin, held in\nthe hook's pocket", "pin", (24, 330)),
        ("hook: turn it down to close,\nfirmly up to open", "hook", (1180, 210), "r"),
        ("M4 × 25 button head and a washer in the hook's cup;\nbehind the hook: washer, nyloc, EPDM sealing washer,\n"
         "the wall, then washer and nyloc inside", "bolt", (1180, 820), "r"),
        ("lid (left slope)", "lid", (520, 130)),
    ])
SPECS["latch"]["insets"] = [("latch_open", dict(caption="Open: turned up towards the ridge", crop=(300, 200, 900, 650),
                                                labels=[]), (24, 470, 404, 755))]


SPECS["leg_section"] = dict(
    title="Corner leg, cut through its bolt (step 4)", sub="The front-left leg; the other three are the same.",
    labels=[
        ("M6 × 70 countersunk, dropped\nin from inside: the head\nsits flush in the floor", "head", (24, 200)),
        ("floor", "floor", (1180, 330), "r"),
        ("leg", "leg", (24, 470)),
        ("nyloc nut in the hex\npocket under the foot", "nut", (1180, 760), "r"),
    ])


SPECS["window_exploded"] = dict(
    title="Glazed window, from inside (step 5)", sub="Pulled apart along its four bolts.",
    labels=[
        ("1. pane, pressed into its pocket on\na thin bead of silicone; notched\nwhere the bolts pass", ["pane", "notch"], (1180, 800), "r"),
        ("2. retainer, nut\npockets facing you", "retainer", (24, 160)),
        ("3. an M3 nut in\neach pocket", "nut", (24, 470)),
        ("4 × M3 × 12 from outside,\nheads in the window frame", ["bolt2", "bolt3"], (1180, 200), "r"),
    ])


SPECS["ridge_beam_section"] = dict(
    title="Ridge beam (optional, step 8)",
    sub="Back gable, from the front. Left of the dashed line: cut through the end plate's\n"
        "bolt to the beam; right of it: cut through a tab bolt.",
    dashed=[("step", "step_top")],
    labels=[
        ("seam flanges\n(gable seam)", "flange", (24, 670)),
        ("end plate, flat\non the flange", "plate", (540, 600)),
        ("M4 × 25 + nyloc at 245 mm;\nM4 × 20 + plain nut and\nthreadlocker at 255",
         ["bolt255", "bolt245"], (540, 790)),
        ("beam: its top flange passes\nover the plate's top edge", "beam", (24, 360)),
        ("plate to beam:\n4 × M4 × 20", "lap", (520, 160)),
        ("M4 × 25 down through a bonded sealing\nwasher, the panel and the tab;\nwasher and nyloc under the tab",
         ["washer", "tabbolt"], (1180, 200), "r"),
        ("fixed slope (right),\non its foam tape", "fixed", (1180, 650), "r"),
        ("lid", "lid", (24, 160)),
    ])


SPECS["prop_fit_wall"] = dict(
    title="Prop rod: where it goes (step 11)", sub="The lid-side wall from inside, the rod stowed.",
    labels=[
        ("front", "front", (60, 140)),
        ("back", "back", (1340, 140), "r"),
        ("bracket: under the back\neave corbel, bolted\nthrough the wall", "bracket", (1340, 900), "r"),
        ("clip: on the front window's\ntop retainer bolt", "clip", (60, 920)),
    ])


SPECS["magnet_boot_section"] = dict(
    title="Magnet boot on a leg's foot, cut in half",
    sub="TPU, pulled over the foot with no glue, for a house standing on a steel table.",
    labels=[
        ("leg's foot", "foot", (1180, 200), "r"),
        ("sleeve: squeezes the foot's cone;\nthree slits let it over the rim", "sleeve", (24, 200)),
        ("wall round the\nfoot's rim", "wall", (1180, 330), "r"),
        ("12 magnets (10 × 2 mm), sealed in\nthe floor during a print pause", "magnet", (24, 760)),
        ("one layer of TPU under them", "skin", (1180, 760), "r"),
        ("vent hole", "vent", (600, 690), "c"),
    ])


def make(raw, out, name):
    spec = SPECS[name]
    img, proj, anchors = load(raw, name)
    f = font(22)
    draw_labels(img, proj, anchors, spec, f)
    for sub, sspec, rect in spec.get("insets", []):
        inset(img, raw, sub, sspec, rect, f)
    if spec.get("legend"):
        legend(img, spec["legend"][1], spec["legend"][0])
    if spec.get("title"):
        title(img, spec["title"], spec.get("sub"), spec.get("title_at", (24, 18)))
    img.convert("RGB").save(os.path.join(out, name + ".png"))
    print("ok   renders/" + name + ".png")


if __name__ == "__main__":
    if len(sys.argv) < 3:
        raise SystemExit(__doc__ or "usage: label_renders.py RAW_DIR OUT_DIR [NAME ...]")
    raw, out = sys.argv[1], sys.argv[2]
    for name in sys.argv[3:] or [n for n in SPECS if os.path.exists(os.path.join(raw, n + ".args"))]:
        make(raw, out, name)
