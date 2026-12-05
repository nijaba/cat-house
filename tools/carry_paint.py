"""Carry painted supports from one Bambu Studio project to another, and paint the on-legs tunnel's undersides.

Bambu stores painted supports per triangle, so swapping in rebuilt meshes (tools/swap_meshes.py) loses them. This
copies the painting from the old project onto the new meshes by position: a new triangle is painted when its centre
lies on a painted triangle of the same part (same plane, within 0.05 mm). swap_meshes.py keeps unchanged geometry in
the same place on the plate, so everything a change did not touch keeps its painting.

It then paints the tunnel's undersides by rule (2026-12-04, the owner's painting completed), as support enforcers:
  - tunnel_body (the landing): every level underside of the joists, beams and floor;
  - tunnel_ramp: the full underside of every cleat and the undersides of both stringers;
and takes paint off faces that rest on the bed (nothing can stand under them).

Usage: python3 -I tools/carry_paint.py old.3mf new.3mf    (new.3mf is rewritten; run fix_3mf.py afterwards)
"""
import math, os, re, sys, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ENFORCE = '4'          # Bambu's code for a whole triangle painted as a support enforcer
# STL coordinates of the parts as exported (print orientation): world + offset
#   tunnel_body: translate([-tun_end, -tun_yo(), -(zb - leg_h)]) = (+90, +381.5, +73)
#   tunnel_ramp: translate([-(tun_land_x1 - 15), -tun_yo(), -(zb - leg_h)]) = (-75, +381.5, +73)
TUN_W = 158            # tunnel width, outer face to house face
STRINGER = 10          # stringer width
CLEATS = [15 + 45*k for k in range(5)]   # ramp cleats' near faces (STL x), 6 mm wide


def stl_centre(name):
    d = open(os.path.join(ROOT, 'stl', name), 'rb').read()
    v = [tuple(map(float, m)) for m in re.findall(rb'vertex\s+(\S+)\s+(\S+)\s+(\S+)', d)]
    return [(min(p[i] for p in v) + max(p[i] for p in v))/2 for i in range(3)]


def load(path):
    """{name: (zip member, vertices on the plate, triangles [(a, b, c, paint)], item translation)}"""
    z = zipfile.ZipFile(path)
    model = z.read('3D/3dmodel.model').decode()
    settings = z.read('Metadata/model_settings.config').decode()
    names = {m.group(1): m.group(2) for m in re.finditer(r'<object id="(\d+)">\s*<metadata key="name" value="([^"]+)"', settings)}
    comps = {m.group(1): (m.group(2), m.group(3)) for m in re.finditer(
        r'<object id="(\d+)"[^>]*>\s*<components>\s*<component p:path="([^"]+)" objectid="\d+"[^>]*transform="([^"]+)"', model)}
    out = {}
    for m in re.finditer(r'<item objectid="(\d+)"[^>]*transform="([^"]+)"', model):
        oid, tr = m.group(1), list(map(float, m.group(2).split()))
        member, ctr = comps[oid]
        ct = list(map(float, ctr.split()))
        t = [tr[9] + ct[9], tr[10] + ct[10], tr[11] + ct[11]]
        text = z.read(member.lstrip('/')).decode()
        V = [tuple(float(x) + t[i] for i, x in enumerate(v)) for v in re.findall(r'<vertex x="([^"]+)" y="([^"]+)" z="([^"]+)"', text)]
        T = [(int(a), int(b), int(c), p) for a, b, c, p in re.findall(r'<triangle v1="(\d+)" v2="(\d+)" v3="(\d+)"(?: paint_supports="(\w+)")?', text)]
        out[names[oid]] = (member.lstrip('/'), V, T, t)
    return out


def geom(P):
    u = [P[1][i] - P[0][i] for i in range(3)]; w = [P[2][i] - P[0][i] for i in range(3)]
    n = [u[1]*w[2] - u[2]*w[1], u[2]*w[0] - u[0]*w[2], u[0]*w[1] - u[1]*w[0]]
    L = math.sqrt(sum(x*x for x in n)) or 1e-12
    return [x/L for x in n], [sum(p[i] for p in P)/3 for i in range(3)]


def on_triangle(q, P, n):
    d = sum((q[i] - P[0][i])*n[i] for i in range(3))
    if abs(d) > 0.05:
        return False
    # barycentric test in the triangle's plane, with a small tolerance
    v0 = [P[1][i] - P[0][i] for i in range(3)]; v1 = [P[2][i] - P[0][i] for i in range(3)]; v2 = [q[i] - P[0][i] for i in range(3)]
    dot = lambda a, b: sum(a[i]*b[i] for i in range(3))
    d00, d01, d11, d20, d21 = dot(v0, v0), dot(v0, v1), dot(v1, v1), dot(v2, v0), dot(v2, v1)
    den = d00*d11 - d01*d01
    if den == 0:
        return False
    b1 = (d11*d20 - d01*d21)/den; b2 = (d00*d21 - d01*d20)/den
    tol = 0.05/math.sqrt(max(d00, d11))
    return b1 >= -tol and b2 >= -tol and b1 + b2 <= 1 + tol


def ramp_under(x):
    """underside of the ramp's floor at STL x (STL z): walk(x) - 6, from cat_house.scad's tun_walk_z"""
    xw = x + 75
    zs = 46 - 180*math.tan(math.radians(1.5))
    return max(zs - (xw - 90)*math.tan(math.radians(30)) - 6, -73) + 73


def rule(name, c, n):
    """paint by rule; c is the centre in the part's STL coordinates. None: leave as carried."""
    if c[2] < 0.5:
        return False                                   # on the bed
    if name == 'tunnel_body.stl':
        if n[2] < -0.95 and 80 < c[2] < 116:           # level undersides of joists, beams (z 88-93) and floor (108-113)
            return True
    if name == 'tunnel_ramp.stl':
        if n[2] < -0.95 and any(x - 0.5 < c[0] < x + 6.5 for x in CLEATS) and STRINGER < c[1] < TUN_W - STRINGER:
            return True                                # cleats' undersides
        if -0.9 < n[2] < -0.8 and (c[1] < STRINGER or c[1] > TUN_W - STRINGER) and c[2] < ramp_under(c[0]) - 15:
            return True                                # stringers' 30 degree undersides, below the floor
    return None


def main(src, dst):
    old, new = load(src), load(dst)
    zin = zipfile.ZipFile(dst)
    items = [(i, zin.read(i.filename)) for i in zin.infolist()]
    zin.close()
    edits = {}
    for name, (member, V, T, t) in new.items():
        painted = []
        if name in old:
            _, oV, oT, _ = old[name]
            painted = [([oV[a], oV[b], oV[c]],) for a, b, c, p in oT if p == ENFORCE]
            painted = [(P, geom(P)[0]) for (P,) in painted]
        sc = stl_centre(name) if name.startswith('tunnel_') else None
        mesh_c = [(min(v[i] for v in V) + max(v[i] for v in V))/2 for i in range(3)]
        flags, carried, ruled = [], 0, 0
        for a, b, c, p in T:
            P = [V[a], V[b], V[c]]
            n, cen = geom(P)
            hit = any(abs(sum(n[i]*pn[i] for i in range(3))) > 0.99 and on_triangle(cen, pp, pn) for pp, pn in painted
                      if min(q[0] for q in pp) - 1 < cen[0] < max(q[0] for q in pp) + 1)
            carried += hit
            if sc:
                local = [cen[i] - mesh_c[i] + sc[i] for i in range(3)]
                r = rule(name, local, n)
                if r is not None:
                    ruled += r and not hit
                    hit = r
            flags.append(hit)
        edits[member] = flags
        print(f"{name}: {sum(flags)} of {len(T)} triangles painted ({carried} carried over, {ruled} added by rule)")
    with zipfile.ZipFile(dst + '.tmp', 'w', zipfile.ZIP_DEFLATED) as w:
        for info, data in items:
            if info.filename in edits:
                flags = iter(edits[info.filename])
                def tri(m):
                    attrs = re.sub(r' paint_supports="\w+"', '', m.group(1))
                    return f'<triangle{attrs}{" paint_supports=\"" + ENFORCE + "\"" if next(flags) else ""}/>'
                data = re.sub(r'<triangle( [^/]*)/>', tri, data.decode()).encode()
            w.writestr(info, data)
    os.replace(dst + '.tmp', dst)


if __name__ == '__main__':
    main(*sys.argv[1:3])
