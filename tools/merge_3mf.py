"""Assemble Bambu Studio project files from plates of other project files, keeping each object as it is: its mesh
(with any painted supports and its parts), its per-object settings and, unless told otherwise, its place on the
plate. Each plate's objects print with one filament slot. For when the plates of several files are gathered into
one; tools/set_objects.py rebuilds plates from the STLs instead, and loses any painting.

Usage: python3 -I tools/merge_3mf.py [--out DIR] tools/release_plates.json [output name ...]
  --out DIR writes the files into DIR instead (same file names), to look at or slice them first.
  The plan (JSON) lists the files to write: {"<output.3mf>": {"settings": <file>, "colours": [...], "plates": [...]}}
  - settings: the project file whose print, filament and printer settings the output takes (its first filament).
  - colours: one per filament slot; every slot gets the settings file's first filament in that colour. Leave it out
    to keep the settings file's filaments as they are.
  - plates: in order, each {"name": ..., "slot": <1-based filament slot>, "items": [...], "gcode": [<file>, <plate>]}
    "gcode" copies that plate's custom G-code (a pause, say) to this plate.
  - items: {"from": <file>, "plate": <n>, "object": "<name.stl>" | "<name.stl>#<k>" (the k-th of that name on the
    plate) | "*" (every object on the plate, the default), and optionally "move": [dx, dy] (mm) or "at": [x, y, a]
    (the object's bounding-box centre at x, y on the bed, turned a degrees anticlockwise from its STL, seen from
    above)}; or {"stl": "<name.stl>", "at": [x, y, a]} for a part with no plate yet (from stl/, no painting); or
    {"stl": "<name.stl>", "like": {"from":, "plate":, "object":}} to put it where that object is, turned the same.
    The same object may be listed more than once (copies).
  File paths are relative to the repository. A plate taken whole, with no "at" and no move over 3 mm, from a file
  whose filament had this slot's colour, keeps that file's thumbnail; other plates get theirs when Bambu Studio
  saves the file.
Reads every source before writing, so an output may be one of its own sources. Then run tools/fix_3mf.py,
tools/name_plates.py and tools/check_3mf.py on the outputs.
"""
import json, math, os, re, struct, sys, uuid, zipfile

sys.dont_write_bytecode = True
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
THUMBNAILS = ('Metadata/plate_{}.png', 'Metadata/plate_{}_small.png', 'Metadata/plate_no_light_{}.png',
               'Metadata/top_{}.png', 'Metadata/pick_{}.png')
HEAD = ('<?xml version="1.0" encoding="UTF-8"?>\n<model unit="millimeter" xml:lang="en-US" '
        'xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" '
        'xmlns:BambuStudio="http://schemas.bambulab.com/package/2021" '
        'xmlns:p="http://schemas.microsoft.com/3dmanufacturing/production/2015/06" requiredextensions="p">\n')
REL = 'http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel'


def fail(msg):
    raise SystemExit(msg + '; nothing written')


def cols_for(n):
    c = 1
    while c * c < n:
        c += 1
    return c


def apply(t, p):
    x, y, z = p
    return (t[0] * x + t[3] * y + t[6] * z + t[9], t[1] * x + t[4] * y + t[7] * z + t[10], t[2] * x + t[5] * y + t[8] * z + t[11])


def fmt(t):
    return ' '.join(f'{v:.9g}' for v in t)


class Source:
    def __init__(self, rel):
        path = os.path.join(ROOT, rel)
        if not os.path.isfile(path):
            fail(f'{rel}: no such file')
        with zipfile.ZipFile(path) as z:
            self.files = {n: z.read(n) for n in z.namelist()}
        self.rel = rel
        for need in ('Metadata/model_settings.config', 'Metadata/project_settings.config', '3D/3dmodel.model'):
            if need not in self.files:
                fail(f'{rel}: no {need}')
        self.cfg = json.loads(self.files['Metadata/project_settings.config'])
        self.bed = [max(float(p.split('x')[i]) for p in self.cfg['printable_area']) for i in range(2)]
        ms = self.files['Metadata/model_settings.config'].decode()
        top = self.files['3D/3dmodel.model'].decode()
        self.top = top
        self.objects = {}
        for m in re.finditer(r'  <object id="(\d+)">.*?\n  </object>\n', ms, re.S):
            name = re.search(r'<metadata key="name" value="([^"]+)"', m.group(0)).group(1)
            comps = re.search(r'<object id="%s"[^>]*>\s*<components>(.*?)</components>' % m.group(1), top, re.S)
            if not comps:
                fail(f'{rel}: object {m.group(1)} has no components in 3D/3dmodel.model')
            comps = [(p, s, list(map(float, t.split()))) for p, s, t in
                     re.findall(r'<component p:path="/?([^"]+)" objectid="(\d+)"[^>]*transform="([^"]+)"', comps.group(1))]
            item = re.search(r'<item objectid="%s"[^>]*transform="([^"]+)"' % m.group(1), top)
            if not item:
                fail(f'{rel}: object {m.group(1)} has no build item')
            self.objects[m.group(1)] = {'id': m.group(1), 'name': name, 'ms': m.group(0), 'comps': comps,
                                        'T': list(map(float, item.group(1).split()))}
        order = re.findall(r'<object id="(\d+)"[^>]*type="model">\s*<components>', top)
        self.ordinal = {oid: i + 1 for i, oid in enumerate(order)}
        self.plates = []
        for pb in re.findall(r'<plate>.*?</plate>', ms, re.S):
            pid = int(re.search(r'plater_id" value="(\d+)"', pb).group(1))
            self.plates.append((pid, re.findall(r'<metadata key="object_id" value="(\d+)"/>', pb)))
        self.plates.sort()
        self.cols = cols_for(len(self.plates))
        cg = self.files.get('Metadata/custom_gcode_per_layer.xml', b'').decode()
        self.gcode = {int(m.group(1)): m.group(2) for m in
                      re.finditer(r'<plate>\s*<plate_info id="(\d+)"/>\s*(.*?)</plate>', cg, re.S)}
        lr = self.files.get('Metadata/layer_config_ranges.xml', b'').decode()
        self.ranges = {int(m.group(1)): m.group(2) for m in re.finditer(r'<object id="(\d+)">(.*?)</object>', lr, re.S)}

    def origin(self, pid):
        i = pid - 1
        return (i % self.cols) * self.bed[0] * 1.2, -(i // self.cols) * self.bed[1] * 1.2

    def plate_objects(self, pid):
        for p, objs in self.plates:
            if p == pid:
                return objs
        fail(f'{self.rel}: no plate {pid}')

    def find(self, pid, spec):
        objs = self.plate_objects(pid)
        if spec in (None, '*'):
            return objs
        name, _, k = spec.partition('#')
        hits = [o for o in objs if self.objects[o]['name'] == name]
        k = int(k or 1)
        if len(hits) < k:
            fail(f'{self.rel} plate {pid}: no {spec}')
        return [hits[k - 1]]

    def local_points(self, oid):
        """the object's mesh points, its parts placed, before the build item's transform"""
        pts = []
        for path, sub, t in self.objects[oid]['comps']:
            body = re.search(r'<object id="%s"[^>]*>.*?</object>' % sub, self.files[path].decode(), re.S)
            v = [tuple(map(float, x)) for x in re.findall(r'<vertex x="([^"]+)" y="([^"]+)" z="([^"]+)"', body.group(0))]
            pts += [apply(t, p) for p in v]
        return pts

    def colour(self, oid):
        ex = re.search(r'<metadata key="extruder" value="(\d+)"', self.objects[oid]['ms'])
        cols = self.cfg.get('filament_colour') or ['']
        i = int(ex.group(1)) - 1 if ex else 0
        return cols[i].upper() if i < len(cols) else ''


def read_stl(path):
    data = open(path, 'rb').read()
    if data[:5] == b'solid' and b'facet' in data[:300]:
        v = [tuple(map(float, l.split()[1:4])) for l in data.decode().splitlines() if l.strip().startswith('vertex')]
        return [v[i:i + 3] for i in range(0, len(v), 3)]
    n = struct.unpack('<I', data[80:84])[0]
    return [[struct.unpack('<3f', data[84 + 50 * i + 12 + 12 * k:84 + 50 * i + 24 + 12 * k]) for k in range(3)] for i in range(n)]


def stl_object(name):
    """a part from stl/ as a one-part object: (mesh object xml with id SUB, model_settings block with ids TOP/SUB, points)"""
    path = next((p for p in (os.path.join(ROOT, 'stl', d, name) for d in ('', 'test', 'jig')) if os.path.exists(p)), None)
    if not path:
        fail(f'{name}: not in stl/')
    tris = read_stl(path)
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
    body = ('  <object id="SUB" p:UUID="UUIDV" type="model">\n   <mesh>\n    <vertices>'
            + ''.join(f'\n     <vertex x="{x:g}" y="{y:g}" z="{z:g}"/>' for x, y, z in verts)
            + '\n    </vertices>\n    <triangles>'
            + ''.join(f'\n     <triangle v1="{a}" v2="{b}" v3="{d}"/>' for a, b, d in faces)
            + '\n    </triangles>\n   </mesh>\n  </object>\n')
    cc = ' '.join(f'{v:.6g}' for v in c)
    ms = (f'  <object id="TOP">\n    <metadata key="name" value="{name}"/>\n    <metadata key="extruder" value="1"/>\n'
          f'    <metadata face_count="{len(faces)}"/>\n    <part id="SUB" subtype="normal_part">\n'
          f'      <metadata key="name" value="{name}"/>\n'
          f'      <metadata key="matrix" value="1 0 0 {c[0]:.6g} 0 1 0 {c[1]:.6g} 0 0 1 {c[2]:.6g} 0 0 0 1"/>\n'
          f'      <metadata key="source_file" value="{name}"/>\n      <metadata key="source_object_id" value="0"/>\n'
          f'      <metadata key="source_volume_id" value="0"/>\n'
          f'      <metadata key="source_offset_x" value="{c[0]:.6g}"/>\n      <metadata key="source_offset_y" value="{c[1]:.6g}"/>\n'
          f'      <metadata key="source_offset_z" value="{c[2]:.6g}"/>\n'
          f'      <mesh_stat face_count="{len(faces)}" edges_fixed="0" degenerate_facets="0" facets_removed="0" facets_reversed="0" backwards_edges="0"/>\n'
          f'    </part>\n  </object>\n')
    return body, ms, [v for v in verts], hi[2] - lo[2], cc


def placed(T, pts, x, y, a, ox, oy):
    """T turned to a degrees about z (it must turn about z only) with the points' bounding-box centre at x, y"""
    if any(abs(T[i]) > 1e-6 for i in (2, 5, 6, 7)) or abs(T[8] - 1) > 1e-6:
        return None
    r = math.radians(a)
    L = [math.cos(r), math.sin(r), 0, -math.sin(r), math.cos(r), 0, 0, 0, 1]
    w = [apply(L + [0, 0, 0], p) for p in pts]
    cx = (min(p[0] for p in w) + max(p[0] for p in w)) / 2
    cy = (min(p[1] for p in w) + max(p[1] for p in w)) / 2
    return L + [ox + x - cx, oy + y - cy, T[11]]


def config(settings, colours):
    cfg = json.loads(json.dumps(settings.cfg))
    if not colours:
        return cfg
    n = len(colours)
    have = len(cfg['filament_settings_id'])
    if have != 1:
        fail(f'{settings.rel}: the settings file must have one filament, it has {have}')
    # every per-filament setting: one value per filament (or per filament and nozzle variant), filament by filament
    fkeys = [k for k, v in cfg.items() if isinstance(v, list) and (k.startswith('filament_') or k in FILAMENT_KEYS)
             and k not in ('filament_nozzle_map', 'filament_volume_map')]   # (one value whatever the filaments, as Bambu Studio saves them)
    for k in fkeys:
        if k == 'filament_self_index':
            cfg[k] = [str(i + 1) for i in range(n) for _ in cfg[k]]
        else:
            cfg[k] = list(cfg[k]) * n
    for k in ('filament_colour', 'filament_multi_colour'):
        cfg[k] = list(colours)
    cfg['filament_map'] = ['1'] * n
    # flushing between slots (a plate never changes filament, so these only matter if someone mixes them)
    per = [['0' if i == j else ('590' if colours[j].upper() == '#FFFFFF' else '305') for j in range(n)] for i in range(n)]
    ext = max(1, len(cfg.get('flush_volumes_matrix', [])) // max(1, have))
    cfg['flush_volumes_matrix'] = [v for _ in range(ext) for row in per for v in row]
    if cfg.get('flush_volumes_vector'):
        cfg['flush_volumes_vector'] = [cfg['flush_volumes_vector'][0]] * (2 * n)
    return cfg


# filament settings whose names don't start with filament_ (Bambu Studio 2.9 profiles); checked against the
# built-in ASA profile by tools/fix_3mf.py's different_settings_to_system when the file is fixed
FILAMENT_KEYS = {
    'activate_air_filtration', 'additional_cooling_fan_speed', 'additional_fan_full_speed_layer', 'chamber_temperatures',
    'circle_compensation_speed', 'close_additional_fan_first_x_layers', 'close_fan_the_first_x_layers',
    'close_optional_fan_first_x_layers', 'complete_print_exhaust_fan_speed', 'cool_plate_temp', 'cool_plate_temp_initial_layer',
    'cooling_perimeter_transition_distance', 'cooling_slowdown_logic', 'counter_coef_1', 'counter_coef_2', 'counter_coef_3',
    'counter_limit_max', 'counter_limit_min', 'default_filament_colour', 'diameter_limit', 'during_print_exhaust_fan_speed',
    'effect_plate_temp', 'effect_plate_temp_initial_layer', 'enable_overhang_bridge_fan', 'enable_pressure_advance',
    'eng_plate_temp', 'eng_plate_temp_initial_layer', 'fan_cooling_layer_time', 'fan_max_speed', 'fan_min_speed',
    'fins_extrude_safe_temp', 'first_x_layer_fan_speed', 'first_x_layer_optional_fan_speed', 'first_x_layer_part_fan_speed',
    'full_fan_speed_layer', 'hole_coef_1', 'hole_coef_2', 'hole_coef_3', 'hole_limit_max', 'hole_limit_min', 'hot_plate_temp',
    'hot_plate_temp_initial_layer', 'impact_strength_z', 'ironing_fan_speed', 'long_retractions_when_ec',
    'min_temperature_when_ec', 'no_slow_down_for_cooling_on_outwalls', 'nozzle_temperature', 'nozzle_temperature_initial_layer',
    'nozzle_temperature_range_high', 'nozzle_temperature_range_low', 'optional_cooling_fan_speed',
    'optional_fan_full_speed_layer', 'overhang_fan_speed', 'overhang_fan_threshold', 'overhang_threshold_participating_cooling',
    'override_process_overhang_speed', 'pre_start_fan_time', 'pressure_advance', 'reduce_fan_stop_start_freq',
    'required_nozzle_HRC', 'retraction_distances_when_ec', 'slow_down_for_layer_cooling', 'slow_down_layer_time',
    'slow_down_min_speed', 'supertack_plate_temp', 'supertack_plate_temp_initial_layer', 'temperature_vitrification',
    'textured_plate_temp', 'textured_plate_temp_initial_layer', 'volumetric_speed_coefficients'}


def build(out_rel, plan, sources):
    S = lambda rel: sources[rel]
    settings = S(plan['settings'])
    colours = plan.get('colours')
    cfg = config(settings, colours)
    nslots = len(cfg['filament_settings_id'])
    plates = plan['plates']
    cols = cols_for(len(plates))
    bed = settings.bed
    new, files_out, thumbs, gcodes = [], {}, {}, []
    sub_id = 0
    for pi, plate in enumerate(plates, 1):
        slot = int(plate.get('slot', 1))
        if not 1 <= slot <= nslots:
            fail(f'{out_rel} plate {pi}: slot {slot}, but {nslots} filament(s)')
        ox, oy = (pi - 1) % cols * bed[0] * 1.2, -((pi - 1) // cols) * bed[1] * 1.2
        whole = []   # (source, source plate) when this plate is a whole source plate, for its thumbnail
        for item in plate['items']:
            if 'stl' in item:
                body, ms, pts, h, _ = stl_object(item['stl'])
                if 'like' in item:
                    ref = S(item['like']['from']); rp = item['like']['plate']
                    roid = ref.find(rp, item['like']['object'])[0]
                    rT = ref.objects[roid]['T']; rpts = [apply(rT, p) for p in ref.local_points(roid)]
                    rox, roy = ref.origin(rp)
                    at = ((min(p[0] for p in rpts) + max(p[0] for p in rpts)) / 2 - rox,
                          (min(p[1] for p in rpts) + max(p[1] for p in rpts)) / 2 - roy,
                          math.degrees(math.atan2(rT[1], rT[0])))
                else:
                    at = item['at']
                T = placed([1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, h / 2], pts, at[0], at[1], at[2] if len(at) > 2 else 0, ox, oy)
                new.append({'plate': pi, 'slot': slot, 'name': item['stl'], 'stl': (body, ms), 'T': T, 'ranges': None})
                whole = None
                continue
            src = S(item['from']); sp = item['plate']
            oids = src.find(sp, item.get('object', '*'))
            sox, soy = src.origin(sp)
            for oid in oids:
                o = src.objects[oid]
                T = list(o['T']); T[9] += ox - sox; T[10] += oy - soy
                if 'move' in item:
                    T[9] += item['move'][0]; T[10] += item['move'][1]
                if 'at' in item:
                    a = item['at']
                    T = placed(o['T'], src.local_points(oid), a[0], a[1], a[2] if len(a) > 2 else 0, ox, oy)
                    if T is None:
                        fail(f'{src.rel} plate {sp}: {o["name"]} is turned about x or y, so "at" cannot place it')
                new.append({'plate': pi, 'slot': slot, 'name': o['name'], 'src': src, 'oid': oid, 'T': T,
                            'ranges': src.ranges.get(src.ordinal.get(oid))})
            if whole is not None:
                small = 'at' not in item and max(map(abs, item.get('move', [0, 0]))) <= 3
                same_colour = all(src.colour(oid) == cfg['filament_colour'][slot - 1].upper() for oid in oids)
                if item.get('object', '*') == '*' and small and same_colour:
                    whole.append((src, sp))
                else:
                    whole = None
        if whole and len(whole) == 1:
            src, sp = whole[0]
            for pattern in THUMBNAILS:
                if pattern.format(sp) in src.files:
                    thumbs[pattern.format(pi)] = src.files[pattern.format(sp)]
        if 'gcode' in plate:
            gsrc = S(plate['gcode'][0])
            body = gsrc.gcode.get(int(plate['gcode'][1]))
            if body is None:
                fail(f'{gsrc.rel} plate {plate["gcode"][1]} has no custom G-code')
            gcodes.append(f'<plate>\n<plate_info id="{pi}"/>\n{body}</plate>\n')

    # objects: new ids, one mesh file each, painting and parts kept
    top_xml, items_xml, ms_objects, assemble, rels, plate_inst, ranges = [], [], [], [], [], {}, []
    for k, o in enumerate(new, 1):
        if 'stl' in o:
            body, ms = o['stl']
            sub_id += 1
            subs = {'SUB': sub_id}
            mesh = body.replace('id="SUB"', f'id="{sub_id}"').replace("UUIDV", str(uuid.uuid4()))
            comps = [(sub_id, [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0])]
            header = HEAD + ' <metadata name="BambuStudio:3mfVersion">1</metadata>\n'
        else:
            src, oid = o['src'], o['oid']
            so = src.objects[oid]
            subs, blocks, header = {}, [], None
            comps = []
            for path, sub, t in so['comps']:
                text = src.files[path].decode()
                header = header or text[:text.index('<resources>')]
                if sub not in subs:
                    sub_id += 1; subs[sub] = sub_id
                    block = re.search(r'  <object id="%s"[^>]*>.*?</object>\n' % sub, text, re.S).group(0)
                    block = re.sub(r'<object id="\d+" p:UUID="[^"]*"', f'<object id="{sub_id}" p:UUID="{uuid.uuid4()}"', block, count=1)
                    blocks.append(block)
                comps.append((subs[sub], t))
            mesh = ''.join(blocks)
            ms = so['ms']
        top_id = sub_id + 1000000 + k   # top-level ids after every part id
        files_out[f'3D/Objects/object_{k}.model'] = (header + ' <resources>\n' + mesh + ' </resources>\n</model>\n').encode()
        rels.append(f' <Relationship Target="/3D/Objects/object_{k}.model" Id="rel-{k}" Type="{REL}"/>\n')
        top_xml.append((top_id, k, comps))
        o['top'] = top_id
        # model_settings: new ids, the plate's filament slot
        ms = re.sub(r'<object id="\w+">', f'<object id="{top_id}">', ms, count=1)
        ms = re.sub(r'<part id="(\w+)"', lambda m: f'<part id="{subs[m.group(1)]}"', ms)
        ms = re.sub(r'<metadata key="extruder" value="\d+"/>', f'<metadata key="extruder" value="{o["slot"]}"/>', ms)
        if '<metadata key="extruder"' not in ms.split('<part')[0]:
            ms = re.sub(r'(<metadata key="name" value="[^"]+"/>)', r'\1' + f'\n    <metadata key="extruder" value="{o["slot"]}"/>', ms, count=1)
        ms_objects.append(ms)
        T = fmt(o['T'])
        items_xml.append(f'  <item objectid="{top_id}" p:UUID="{uuid.uuid4()}" transform="{T}" printable="1"/>\n')
        assemble.append(f'   <assemble_item object_id="{top_id}" instance_id="0" transform="{T}" offset="0 0 0" />\n')
        plate_inst.setdefault(o['plate'], []).append(top_id)
        if o['ranges']:
            ranges.append(f' <object id="{k}">{o["ranges"]}</object>\n')
    # renumber: Bambu Studio wants small ids; parts 1..sub_id, then objects
    remap = {o['top']: sub_id + i for i, o in enumerate(new, 1)}
    fix_ids = lambda s: re.sub(r'(<object id="|object_id" value="|<item objectid="|object_id=")(\d+)"',
                               lambda m: m.group(1) + str(remap.get(int(m.group(2)), m.group(2))) + '"', s)
    meta = ''.join(f' <metadata name="{k}">{v}</metadata>\n' for k, v in
                   re.findall(r' <metadata name="(?!Thumbnail)([^"]+)">([^<]*)</metadata>\n', settings.top))
    if 'Metadata/plate_1.png' in thumbs:
        meta += ' <metadata name="Thumbnail_Middle">/Metadata/plate_1.png</metadata>\n'
        if 'Metadata/plate_1_small.png' in thumbs:
            meta += ' <metadata name="Thumbnail_Small">/Metadata/plate_1_small.png</metadata>\n'
    top = HEAD + meta + ' <resources>\n' + ''.join(
        f'  <object id="{tid}" p:UUID="{uuid.uuid4()}" type="model">\n   <components>\n' + ''.join(
            f'    <component p:path="/3D/Objects/object_{k}.model" objectid="{s}" p:UUID="{uuid.uuid4()}" transform="{fmt(t)}"/>\n'
            for s, t in comps) + '   </components>\n  </object>\n' for tid, k, comps in top_xml) + ' </resources>\n' + \
        f' <build p:UUID="{uuid.uuid4()}">\n' + ''.join(items_xml) + ' </build>\n</model>\n'
    ident = iter(range(101, 10 ** 6, 11))
    ms_plates = ''.join(
        f'  <plate>\n    <metadata key="plater_id" value="{pi}"/>\n    <metadata key="plater_name" value="{plate["name"]}"/>\n'
        f'    <metadata key="locked" value="false"/>\n    <metadata key="filament_map_mode" value="Auto For Flush"/>\n'
        + ''.join(f'    <model_instance>\n      <metadata key="object_id" value="{tid}"/>\n      <metadata key="instance_id" value="0"/>\n'
                  f'      <metadata key="identify_id" value="{next(ident)}"/>\n    </model_instance>\n' for tid in plate_inst.get(pi, []))
        + '  </plate>\n' for pi, plate in enumerate(plates, 1))
    files_out['3D/3dmodel.model'] = fix_ids(top).encode()
    files_out['3D/_rels/3dmodel.model.rels'] = ('<?xml version="1.0" encoding="UTF-8"?>\n<Relationships xmlns='
                                                '"http://schemas.openxmlformats.org/package/2006/relationships">\n' + ''.join(rels) + '</Relationships>\n').encode()
    files_out['Metadata/model_settings.config'] = fix_ids('<?xml version="1.0" encoding="UTF-8"?>\n<config>\n' + ''.join(ms_objects) + ms_plates
                                                          + '  <assemble>\n' + ''.join(assemble) + '  </assemble>\n</config>\n').encode()
    cfg['wipe_tower_x'] = [cfg['wipe_tower_x'][0]] * len(plates) if cfg.get('wipe_tower_x') else cfg.get('wipe_tower_x')
    cfg['wipe_tower_y'] = [cfg['wipe_tower_y'][0]] * len(plates) if cfg.get('wipe_tower_y') else cfg.get('wipe_tower_y')
    files_out['Metadata/project_settings.config'] = json.dumps(cfg, indent=4).encode()
    if gcodes:
        files_out['Metadata/custom_gcode_per_layer.xml'] = ('<?xml version="1.0" encoding="utf-8"?>\n<custom_gcodes_per_layer>\n'
                                                            + ''.join(gcodes) + '</custom_gcodes_per_layer>\n').encode()
    if ranges:
        files_out['Metadata/layer_config_ranges.xml'] = ('<?xml version="1.0" encoding="utf-8"?>\n<objects>\n' + ''.join(ranges) + '</objects>\n').encode()
    files_out.update(thumbs)
    files_out['[Content_Types].xml'] = settings.files.get('[Content_Types].xml') or (
        '<?xml version="1.0" encoding="UTF-8"?>\n<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">\n'
        ' <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>\n'
        ' <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>\n'
        ' <Default Extension="png" ContentType="image/png"/>\n <Default Extension="gcode" ContentType="text/x.gcode"/>\n</Types>').encode()
    cover = ''
    if 'Metadata/plate_1.png' in thumbs:
        cover = (' <Relationship Target="/Metadata/plate_1.png" Id="rel-2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/thumbnail"/>\n'
                 ' <Relationship Target="/Metadata/plate_1.png" Id="rel-4" Type="http://schemas.bambulab.com/package/2021/cover-thumbnail-middle"/>\n')
        if 'Metadata/plate_1_small.png' in thumbs:
            cover += ' <Relationship Target="/Metadata/plate_1_small.png" Id="rel-5" Type="http://schemas.bambulab.com/package/2021/cover-thumbnail-small"/>\n'
    files_out['_rels/.rels'] = ('<?xml version="1.0" encoding="UTF-8"?>\n<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
                                ' <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="' + REL + '"/>\n' + cover + '</Relationships>\n').encode()
    have = sorted(int(re.search(r'\d+', n).group(0)) for n in thumbs if re.fullmatch(r'Metadata/plate_\d+\.png', n))
    return files_out, len(new), have


def main():
    args = sys.argv[1:]
    outdir = None
    if args[:1] == ['--out'] and len(args) > 1:
        outdir, args = os.path.abspath(args[1]), args[2:]
    if not args:
        raise SystemExit(__doc__)
    sys.argv = [sys.argv[0]] + args
    plan = json.load(open(sys.argv[1]))
    plan = {k: v for k, v in plan.items() if not k.startswith('_')}
    outs = sys.argv[2:] or list(plan)
    for o in outs:
        if o not in plan:
            fail(f'{o}: not in {sys.argv[1]}')
    rels = set()
    for o in outs:
        rels.add(plan[o]['settings'])
        for p in plan[o]['plates']:
            for it in p['items']:
                for r in (it.get('from'), (it.get('like') or {}).get('from')):
                    if r:
                        rels.add(r)
            if 'gcode' in p:
                rels.add(p['gcode'][0])
    sources = {r: Source(r) for r in sorted(rels)}
    built = {o: build(o, plan[o], sources) for o in outs}
    for o, (files, n, have) in built.items():
        path = os.path.join(outdir, os.path.basename(o)) if outdir else os.path.join(ROOT, o)
        order = ['[Content_Types].xml'] + sorted(k for k in files if k != '[Content_Types].xml')
        tmp = path + '.tmp'
        with zipfile.ZipFile(tmp, 'w', zipfile.ZIP_DEFLATED) as w:
            for name in order:
                w.writestr(name, files[name])
        os.replace(tmp, path)
        print(f'{o}: {len(plan[o]["plates"])} plates, {n} objects; thumbnails kept for plates {have or "none"}')


main()
