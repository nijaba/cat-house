"""Rebuild a Bambu Studio project file's objects and plates from STLs in stl/, keeping its print settings.
For when parts change shape or number, which tools/swap_meshes.py can't follow. Each plate gets the parts named
for it, side by side and centred, standing on the bed as exported. Old thumbnails and slice data are dropped
(Bambu Studio redraws them), and any painting is lost.

Usage: python3 -I tools/set_objects.py release/<file>.3mf "Plate name=part.stl[,part.stl...]" ...
  part.stl@X:Y puts that part's bounding-box centre at X, Y on its plate (mm from the bed's front-left corner)
  instead of in the row, for parts that only fit side by side some other way (check the plate in Bambu Studio);
  part.stl@X:Y:A also turns it A degrees (anticlockwise, seen from above) about that centre.
Then run tools/fix_3mf.py on the file.
"""
import json, math, os, re, struct, sys, uuid, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GAP = 12                    # between parts on a plate
NOZZLE_SHIFT = 12.5
HEAD = ('<?xml version="1.0" encoding="UTF-8"?>\n<model unit="millimeter" xml:lang="en-US" '
        'xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" '
        'xmlns:BambuStudio="http://schemas.bambulab.com/package/2021" '
        'xmlns:p="http://schemas.microsoft.com/3dmanufacturing/production/2015/06" requiredextensions="p">\n')


def read_stl(path):
    data = open(path, 'rb').read()
    if data[:5] == b'solid' and b'facet' in data[:300]:
        v = [tuple(map(float, l.split()[1:4])) for l in data.decode().splitlines() if l.strip().startswith('vertex')]
        return [v[i:i + 3] for i in range(0, len(v), 3)]
    n = struct.unpack('<I', data[80:84])[0]
    return [[struct.unpack('<3f', data[84 + 50 * i + 12 + 12 * k:84 + 50 * i + 24 + 12 * k]) for k in range(3)] for i in range(n)]


def mesh(tris):
    """the mesh centred on its bounding box, as Bambu Studio stores it: (xml, faces, size, centre)"""
    pts = [p for t in tris for p in t]
    lo = [min(p[i] for p in pts) for i in range(3)]; hi = [max(p[i] for p in pts) for i in range(3)]
    c = [(lo[i] + hi[i]) / 2 for i in range(3)]
    idx, verts, faces = {}, [], []
    for t in tris:
        f = []
        for p in t:
            k = tuple(round(p[i] - c[i], 5) for i in range(3))
            if k not in idx:
                idx[k] = len(verts); verts.append(k)
            f.append(idx[k])
        if len(set(f)) == 3:
            faces.append(f)
    v = ''.join(f'\n     <vertex x="{x:g}" y="{y:g}" z="{z:g}"/>' for x, y, z in verts)
    t = ''.join(f'\n     <triangle v1="{a}" v2="{b}" v3="{c2}"/>' for a, b, c2 in faces)
    return f'<vertices>{v}\n    </vertices>\n    <triangles>{t}\n    </triangles>', len(faces), [hi[i] - lo[i] for i in range(3)], c


def build(path, plates):
    z = zipfile.ZipFile(path)
    items = {i.filename: z.read(i.filename) for i in z.infolist()}
    z.close()
    cfg = json.loads(items['Metadata/project_settings.config'])
    bed = [max(float(p.split('x')[i]) for p in cfg['printable_area']) for i in range(2)]
    cols = 1
    while cols * cols < len(plates):
        cols += 1
    old_top = items['3D/3dmodel.model'].decode()
    # how the old plates mapped filaments to the printer's nozzles (the H2D has two): the same for the new ones
    maps = ''.join(re.findall(r'    <metadata key="filament_(?:map_mode|maps|volume_maps)" value="[^"]*"/>\n',
                              re.search(r'<plate>.*?</plate>', items['Metadata/model_settings.config'].decode(), re.S).group(0)))
    meta = ''.join(re.findall(r' <metadata name="(?!Thumbnail)[^"]+">[^<]*</metadata>\n', old_top))
    keep = {n: d for n, d in items.items() if not re.match(r'3D/|Metadata/(plate_|top_|pick_|model_settings|cut_information|slice_info|filament_sequence)', n)}
    objects, rels, build_items, ms_objects, ms_plates, assemble, n = [], [], [], [], [], [], 0
    for pi, (pname, parts) in enumerate(plates):
        ox, oy = (pi % cols) * bed[0] * 1.2, -(pi // cols) * bed[1] * 1.2
        at = [tuple(map(float, s.split('@', 1)[1].split(':'))) if '@' in s else None for s in parts]
        at = [a + (0.0,) if a and len(a) == 2 else a for a in at]
        meshes = [(s.split('@', 1)[0],) + mesh(read_stl(os.path.join(ROOT, 'stl', s.split('@', 1)[0]))) for s in parts]
        row = [m for m, a in zip(meshes, at) if a is None]
        total = sum(m[3][0] for m in row) + GAP * (len(row) - 1)
        if row and (total > bed[0] - 12 or max(m[3][1] for m in row) > bed[1] - 12):
            raise SystemExit(f'{pname}: the parts need {total:.0f} x {max(m[3][1] for m in row):.0f} mm, more than the bed')
        def turned(name, centre, a):   # the part's extent from its centre, turned a degrees: [-x, +x, -y, +y]
            c, s = math.cos(math.radians(a)), math.sin(math.radians(a))
            pts = [(p[0] - centre[0], p[1] - centre[1]) for t in read_stl(os.path.join(ROOT, 'stl', name)) for p in t]
            xs = [c * x - s * y for x, y in pts]; ys = [s * x + c * y for x, y in pts]
            return [min(xs), max(xs), min(ys), max(ys)]
        for m, a in zip(meshes, at):
            e = turned(m[0], m[4], a[2]) if a else None
            if a and not (6 <= a[0] + e[0] and a[0] + e[1] <= bed[0] - 6 and 6 <= a[1] + e[2] and a[1] + e[3] <= bed[1] - 6):
                raise SystemExit(f'{pname}: {m[0]} at {a[0]:g}:{a[1]:g} is not 6 mm inside the bed')
        # the H2D's bed is 350 wide but each nozzle reaches only 325 of it: these projects print with the right-hand
        # one (filament_maps 2), which can't reach the left 25 mm, so wide parts are centred in what it reaches
        x = ox + (bed[0] - total) / 2 + (NOZZLE_SHIFT if total > bed[0] - 4 * NOZZLE_SHIFT else 0)
        inst = []
        for (stl, body, faces, size, centre), a in zip(meshes, at):
            n += 1
            part_id, obj_id = 2 * n - 1, 2 * n
            objects.append((f'3D/Objects/object_{n}.model', HEAD + ' <metadata name="BambuStudio:3mfVersion">1</metadata>\n <resources>\n'
                            f'  <object id="{part_id}" p:UUID="{n:08x}-81cb-4c03-9d28-80fed5dfa1dc" type="model">\n   <mesh>\n    {body}\n   </mesh>\n  </object>\n </resources>\n</model>\n'))
            rels.append(f' <Relationship Target="/3D/Objects/object_{n}.model" Id="rel-{n}" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n')
            if a:
                pos = (ox + a[0], oy + a[1], size[2] / 2)
            else:
                pos = (x + size[0] / 2, oy + bed[1] / 2, size[2] / 2)
                x += size[0] + GAP
            r = math.radians(a[2]) if a else 0
            rot = ' '.join(f'{v:.9g}' for v in (math.cos(r), math.sin(r), 0, -math.sin(r), math.cos(r), 0, 0, 0, 1))
            build_items.append((obj_id, part_id, n, pos, rot))
            off = ' '.join(f'{v:.6g}' for v in centre)
            ms_objects.append(f'  <object id="{obj_id}">\n    <metadata key="name" value="{stl}"/>\n    <metadata key="extruder" value="1"/>\n'
                              f'    <metadata face_count="{faces}"/>\n    <part id="{part_id}" subtype="normal_part">\n'
                              f'      <metadata key="name" value="{stl}"/>\n'
                              f'      <metadata key="matrix" value="1 0 0 {centre[0]:.6g} 0 1 0 {centre[1]:.6g} 0 0 1 {centre[2]:.6g} 0 0 0 1"/>\n'
                              f'      <metadata key="source_file" value="{stl}"/>\n      <metadata key="source_object_id" value="0"/>\n'
                              f'      <metadata key="source_volume_id" value="0"/>\n'
                              f'      <metadata key="source_offset_x" value="{centre[0]:.6g}"/>\n      <metadata key="source_offset_y" value="{centre[1]:.6g}"/>\n'
                              f'      <metadata key="source_offset_z" value="{centre[2]:.6g}"/>\n'
                              f'      <mesh_stat face_count="{faces}" edges_fixed="0" degenerate_facets="0" facets_removed="0" facets_reversed="0" backwards_edges="0"/>\n'
                              f'    </part>\n  </object>\n')
            inst.append(f'    <model_instance>\n      <metadata key="object_id" value="{obj_id}"/>\n      <metadata key="instance_id" value="0"/>\n'
                        f'      <metadata key="identify_id" value="{90 + 11 * n}"/>\n    </model_instance>\n')
            assemble.append(f'   <assemble_item object_id="{obj_id}" instance_id="0" transform="{rot} {pos[0]:.6g} {pos[1]:.6g} {pos[2]:.6g}" offset="0 0 0" />\n')
            print(f'  plate {pi + 1} "{pname}": {stl}  {size[0]:.0f} x {size[1]:.0f} x {size[2]:.0f} mm, {faces} triangles')
        ms_plates.append(f'  <plate>\n    <metadata key="plater_id" value="{pi + 1}"/>\n    <metadata key="plater_name" value="{pname}"/>\n'
                         f'    <metadata key="locked" value="false"/>\n{maps}{"".join(inst)}  </plate>\n')
    top = HEAD + meta + ' <resources>\n' + ''.join(
        f'  <object id="{o}" p:UUID="{k:08x}-61cb-4c03-9d28-80fed5dfa1dc" type="model">\n   <components>\n'
        f'    <component p:path="/3D/Objects/object_{k}.model" objectid="{p}" p:UUID="{k:04x}0000-b206-40ff-9872-83e8017abed1" transform="1 0 0 0 1 0 0 0 1 0 0 0"/>\n'
        f'   </components>\n  </object>\n' for o, p, k, _, _ in build_items) + ' </resources>\n' + \
        f' <build p:UUID="{uuid.uuid4()}">\n' + ''.join(
        f'  <item objectid="{o}" p:UUID="{o:08x}-b1ec-4553-aec9-835e5b724bb4" transform="{rot} {pos[0]:.6g} {pos[1]:.6g} {pos[2]:.6g}" printable="1"/>\n'
        for o, _, _, pos, rot in build_items) + ' </build>\n</model>\n'
    keep['3D/3dmodel.model'] = top.encode()
    keep['3D/_rels/3dmodel.model.rels'] = ('<?xml version="1.0" encoding="UTF-8"?>\n<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
                                           + ''.join(rels) + '</Relationships>\n').encode()
    for name, text in objects:
        keep[name] = text.encode()
    keep['Metadata/model_settings.config'] = ('<?xml version="1.0" encoding="UTF-8"?>\n<config>\n' + ''.join(ms_objects) + ''.join(ms_plates)
                                              + '  <assemble>\n' + ''.join(assemble) + '  </assemble>\n</config>\n').encode()
    # the package's own relationships and content types: drop the thumbnails that are gone
    for name in ('_rels/.rels', '[Content_Types].xml'):
        if name in keep:
            keep[name] = re.sub(r'\s*<Relationship [^>]*Metadata/plate[^>]*/>', '', keep[name].decode()).encode()
    order = ['[Content_Types].xml'] + sorted(k for k in keep if k != '[Content_Types].xml')
    tmp = path + '.tmp'
    with zipfile.ZipFile(tmp, 'w', zipfile.ZIP_DEFLATED) as w:
        for name in order:
            w.writestr(name, keep[name])
    os.replace(tmp, path)


path, specs = sys.argv[1], sys.argv[2:]
print(os.path.basename(path))
build(path, [(s.split('=', 1)[0], s.split('=', 1)[1].split(',')) for s in specs])
