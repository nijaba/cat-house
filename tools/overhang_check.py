"""List the downward faces of an STL that are shallower than 45 degrees and not on the bed: what would print in
mid-air. Faces are grouped by height and position; a group whose smaller side is a bridge within the limit, or a
breakaway comb's own 0.3 mm gap, is expected. Also prints the size, the first-layer contact and the volume.

Usage: python3 -I tools/overhang_check.py stl/part.stl [...]
"""
import math, struct, sys

LIMIT = math.cos(math.radians(46))   # a face counts when its normal is within 44 degrees of straight down


def read_stl(path):
    data = open(path, 'rb').read()
    if data[:5] == b'solid' and b'facet' in data[:300]:
        v = [tuple(map(float, l.split()[1:4])) for l in data.decode().splitlines() if l.strip().startswith('vertex')]
        return [v[i:i + 3] for i in range(0, len(v), 3)]
    n = struct.unpack('<I', data[80:84])[0]
    return [[struct.unpack('<3f', data[84 + 50 * i + 12 + 12 * k:84 + 50 * i + 24 + 12 * k]) for k in range(3)] for i in range(n)]


def check(path):
    tris = read_stl(path)
    lo = [min(p[i] for t in tris for p in t) for i in range(3)]
    hi = [max(p[i] for t in tris for p in t) for i in range(3)]
    vol = contact = 0.0
    groups = {}
    for a, b, c in tris:
        u = [b[i] - a[i] for i in range(3)]; v = [c[i] - a[i] for i in range(3)]
        n = (u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0])
        area = math.sqrt(sum(x * x for x in n)) / 2
        vol += (a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0]) + a[2] * (b[0] * c[1] - b[1] * c[0])) / 6
        if area < 1e-9:
            continue
        nz = n[2] / (2 * area)
        zmin = min(a[2], b[2], c[2])
        if nz < -0.999 and zmin - lo[2] < 0.01:
            contact += area
        elif nz < -LIMIT:
            ang = round(math.degrees(math.acos(-nz)))          # 0 = flat ceiling
            key = (round(zmin - lo[2]), ang)
            g = groups.setdefault(key, [0.0, [1e9] * 3, [-1e9] * 3])
            g[0] += area
            for p in (a, b, c):
                for i in range(3):
                    g[1][i] = min(g[1][i], p[i] - lo[i]); g[2][i] = max(g[2][i], p[i] - lo[i])
    size = [hi[i] - lo[i] for i in range(3)]
    print(f'{path}: {size[0]:.1f} x {size[1]:.1f} x {size[2]:.1f} mm, {vol / 1000:.0f} cm3 solid, '
          f'first layer {contact:.0f} mm2 = {100 * contact / (size[0] * size[1]):.0f} % of the footprint')
    for (z, ang), (area, a, b) in sorted(groups.items()):
        if area >= 4:
            print(f'   z {z:4d}  {ang:2d} deg off flat  {area:7.1f} mm2   x {a[0]:.0f}-{b[0]:.0f}  y {a[1]:.0f}-{b[1]:.0f}  z {a[2]:.1f}-{b[2]:.1f}')


for p in sys.argv[1:]:
    check(p)
