"""Check that the meshes in Bambu Studio project files are the current STLs: every object's name must have an STL
in stl/ (or stl/test/, stl/jig/) with the same bounding box, triangle count and volume. An object split into parts
in Bambu Studio (trim1's ridge caps) is compared as a whole.

Usage: python3 -I tools/check_3mf.py [file.3mf ...]   (default: every release/*.3mf; *_sliced.3mf files are skipped;
       exit 1 on any mismatch, a missing file, or no file checked)
Run tools/swap_meshes.py on a file that fails.
"""
import glob, os, re, struct, sys, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def read_stl(path):
    data = open(path, 'rb').read()
    if data[:5] == b'solid' and b'facet' in data[:300]:
        v = [tuple(map(float, l.split()[1:4])) for l in data.decode().splitlines() if l.strip().startswith('vertex')]
        return [v[i:i + 3] for i in range(0, len(v), 3)]
    n = struct.unpack('<I', data[80:84])[0]
    return [[struct.unpack('<3f', data[84 + 50 * i + 12 + 12 * k:84 + 50 * i + 24 + 12 * k]) for k in range(3)] for i in range(n)]


def stats(tris):
    """(size of the bounding box, triangle count, volume), not counting triangles with two corners closer than
    0.02 um: tools/swap_meshes.py and tools/set_objects.py round those into a line and drop them"""
    pts = [p for t in tris for p in t]
    size = [max(p[i] for p in pts) - min(p[i] for p in pts) for i in range(3)]
    near = lambda p, q: max(abs(p[i] - q[i]) for i in range(3)) < 2e-5
    tris = [t for t in tris if not (near(t[0], t[1]) or near(t[1], t[2]) or near(t[0], t[2]))]
    vol = sum(a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0]) + a[2] * (b[0] * c[1] - b[1] * c[0])
              for a, b, c in tris) / 6
    return size, len(tris), abs(vol)


def object_tris(files, top, oid):
    comps = re.search(r'<object id="%s"[^>]*>\s*<components>(.*?)</components>' % oid, top, re.S)
    if not comps:
        return None
    tris = []
    for path, sub, tr in re.findall(r'<component p:path="/?([^"]+)" objectid="(\d+)"[^>]*transform="([^"]+)"', comps.group(1)):
        t = list(map(float, tr.split()))
        body = re.search(r'<object id="%s"[^>]*>.*?</object>' % sub, files.get(path, b'').decode(), re.S)
        if not body:
            return None
        v = [tuple(map(float, x)) for x in re.findall(r'<vertex x="([^"]+)" y="([^"]+)" z="([^"]+)"', body.group(0))]
        v = [(t[0] * x + t[3] * y + t[6] * z + t[9], t[1] * x + t[4] * y + t[7] * z + t[10], t[2] * x + t[5] * y + t[8] * z + t[11])
             for x, y, z in v]
        tris += [[v[int(i)] for i in f] for f in re.findall(r'<triangle v1="(\d+)" v2="(\d+)" v3="(\d+)"', body.group(0))]
    return tris


def main():
    cache, bad = {}, 0
    paths = [p for p in sys.argv[1:] or sorted(glob.glob(os.path.join(ROOT, 'release', '*.3mf'))) if not p.endswith('_sliced.3mf')]
    missing = [p for p in paths if not os.path.isfile(p)]
    if missing:
        raise SystemExit(f'no such file: {", ".join(missing)}')
    if not paths:
        raise SystemExit('no .3mf file to check')
    for path in paths:
        with zipfile.ZipFile(path) as z:
            files = {n: z.read(n) for n in z.namelist()}
        ms = files['Metadata/model_settings.config'].decode()
        top = files['3D/3dmodel.model'].decode()
        seen = {}
        for m in re.finditer(r'<object id="(\d+)">(.*?)</object>', ms, re.S):
            name = re.search(r'key="name" value="([^"]+)"', m.group(2)).group(1)
            stl = next((p for p in (os.path.join(ROOT, 'stl', d, name) for d in ('', 'test', 'jig')) if os.path.exists(p)), None)
            tris = object_tris(files, top, m.group(1))
            problem = None
            if not stl:
                problem = 'no STL in stl/'
            elif tris is None:
                problem = 'its mesh is missing from the file'
            else:
                if stl not in cache:
                    cache[stl] = stats(read_stl(stl))
                (s1, n1, v1), (s2, n2, v2) = stats(tris), cache[stl]
                if any(abs(a - b) > 0.02 for a, b in zip(s1, s2)):
                    problem = f'bounding box {[round(a, 2) for a in s1]}, STL {[round(b, 2) for b in s2]}'
                elif n1 != n2:
                    problem = f'{n1} triangles, STL {n2}'
                elif abs(v1 - v2) > max(1.0, 1e-4 * v2):
                    problem = f'volume {v1:.0f} mm3, STL {v2:.0f} mm3'
            if problem:
                bad += 1
                print(f'{os.path.basename(path)}: {name}: {problem}')
            seen[name] = seen.get(name, 0) + 1
        print(f'{os.path.basename(path)}: {sum(seen.values())} objects checked')
    print(f'{len(paths)} file(s) checked, {bad} mismatch(es)')
    sys.exit(1 if bad else 0)


main()
