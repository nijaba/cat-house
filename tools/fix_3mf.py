"""Make Bambu Studio keep this project's settings when it opens a project file exported by the command line.

The command line writes every setting into Metadata/project_settings.config, but leaves
"different_settings_to_system" empty. Bambu Studio reads that list to know which values differ from its
built-in profile, so it silently reloads the plain profile (no supports, 2 walls, ...). This script fills in
the list by comparing with the built-in profiles.

Supports are built into the parts (breakaway combs and lattices in cat_house.scad), so slicer supports stay off
globally. Only the hinge test coupon, the ridge caps and the on-legs landing box (its window heads) get slicer supports,
set on those parts; any per-object support switched on by an older version of this script is removed from the other
parts. It also sets the other per-part settings (PART_SETTINGS: 3 walls on the corners, solid prop rod parts, the
printed brackets' 6 walls and 40 % infill) and the filament colours: one colour per file, or per filament slot in the
three-colour build files (grey walls, white roof, green trim), where each plate prints with one slot.

It also blanks the Bambu account number Bambu Studio writes into a project it saves (DesignerUserId, ...).
Stops with an error, before writing, if a file is not laid out as expected.

Usage: python3 -I tools/fix_3mf.py release/*.3mf   (*_sliced.3mf files are skipped)
"""
import json, os, re, sys, zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))   # (python3 -I leaves the script's folder out)
sys.dont_write_bytecode = True   # no tools/__pycache__
from find_tools import bambu_profiles

# Bambu Studio's built-in profiles: $BAMBU_PROFILES, the macOS app, or the Linux flatpak
BBL = bambu_profiles()
SKIP = {'name', 'from', 'inherits', 'setting_id', 'instantiation', 'version', 'compatible_printers',
        'compatible_printers_condition', 'renamed_from', 'type', 'description', 'filament_id',
        'print_settings_id', 'filament_settings_id', 'printer_settings_id'}
# the on-legs landing box (2026-12-05, the owner's test in Bambu Studio): tree(auto) holds up its window heads
NEEDS_SUPPORT = {'hinge_cap.stl', 'ridge_pair.stl', 'ridge_front.stl', 'ridge_back.stl', 'tunnel_body.stl'}
SUPPORT_KEYS = ('enable_support', 'support_type', 'support_threshold_angle', 'support_on_build_plate_only',
                'support_critical_regions_only', 'max_bridge_length', 'support_style', 'bridge_no_support')
# settings Bambu's built-in profile may leave to the app's own defaults: always record them as ours
FORCE = ['brim_type', 'brim_width', 'enable_support', 'support_type', 'wall_loops', 'sparse_infill_density',
         'sparse_infill_pattern', 'top_shell_layers', 'bottom_shell_layers']
FORCE_FILAMENT = ['activate_air_filtration', 'during_print_exhaust_fan_speed', 'complete_print_exhaust_fan_speed']
# printer settings we change: the H2D's cooling filter (it has no "air filtration" of its own)
MACHINE_SET = {'cooling_filter_enabled': '1'}
# filament colours shown in Bambu Studio, by project file. GREEN is the owner's green ASA as saved from Bambu Studio
# (2026-12-06). The build files have three filament slots, grey walls, white roof and green trim, set by
# tools/merge_3mf.py plate by plate (the load-bearing mount parts, the landing ledge and the printed brackets print
# in the wall grey: STRUCTURAL.md asks for a light colour on them);
# the other files print with their first filament, and any other filament a file was saved with (the printer's AMS
# spools) keeps its own colour.
GREEN, GREY, WHITE = '#00A6A0', '#A7ABAD', '#FFFFFF'
THREE = [GREY, WHITE, GREEN]
COLOURS = [('_on_legs.', THREE), ('_on_legs_tunnel.', THREE), ('_mounted.', THREE), ('_mounted_tunnel.', THREE),
           ('_pane_jig', ['#000000'])]
# Brim rule (ASA): every part gets the project's 5 mm outer brim against warping. A part taller than 100 mm whose
# first layer covers less than 40 % of its footprint gets 8 mm, and less than 15 % gets 10 mm, set on the part
# itself. Measured 2026-11-26: ridge caps 272 mm tall on 8 %; 10 mm wasn't enough for them, 30 mm held (trim1,
# 2026-12-05), whether printed as the pair or one by one. The on-legs tunnel's parts (2026-12-05 redesign) keep
# the 5 mm: the landing box sits on 91 % of its footprint, the ramp on 75 % and the base, upside down, on 78 %.
# The fixed roof panels, 312 mm long on the bed, and the pane guides' 310 mm strips keep 3 and 4 mm so the brim stays
# 1 mm inside the 320 mm bed (2026-12-12; the slicer had been cutting their 5 mm brim off at the bed's edge).
BRIM = {'ridge_front.stl': 30, 'ridge_back.stl': 30, 'ridge_pair.stl': 30, 'hinge_cap.stl': 8, 'leg.stl': 6,
        'roof_fr.stl': 3, 'roof_br.stl': 3, 'pane_jig_strip97.stl': 4, 'pane_jig_strip88.stl': 4}
# Other settings set on the parts themselves, by part name: the corner modules print with 3 walls (STRUCTURAL.md;
# it keeps the grey within 3 spools), the prop rod's parts solid, the printed brackets with 6 walls, 6 top and bottom
# layers and 40 % infill (STRUCTURAL.md, 2b). Everything else takes the project's 4 walls and 15 % infill.
CORNER = [('wall_loops', '3')]
SOLID = [('sparse_infill_density', '100%')]
PART_SETTINGS = {'corner_fl.stl': CORNER, 'corner_bl.stl': CORNER, 'corner_fr.stl': CORNER, 'corner_br.stl': CORNER,
                 'corner_fr_mount.stl': CORNER, 'corner_br_mount.stl': CORNER, 'corner_fl_away.stl': CORNER,
                 'prop_rod.stl': SOLID, 'prop_socket.stl': SOLID, 'prop_bracket.stl': SOLID, 'prop_clip.stl': SOLID,
                 'support_bracket.stl': [('wall_loops', '6'), ('top_shell_layers', '6'), ('bottom_shell_layers', '6'),
                                         ('sparse_infill_density', '40%')]}
# Sparser infill where the walls carry the load and the infill only holds up the top skin: the on-legs tunnel's base
# (four pillars and two vaults, printed upside down).
INFILL = {'tunnel_base.stl': 5}
OBJECT_SUPPORT = [('enable_support', '1'), ('support_type', 'tree(auto)'), ('support_threshold_angle', '30'),
                  ('support_on_build_plate_only', '0')]
# the ridge caps (2026-12-05, the owner's settings when printing trim1): painted organic trees in critical regions
# only, on top of the built-in knuckle lattices, and a 30 mm brim (BRIM). The painting lives in the part's mesh (Bambu
# Studio's paint_supports), which tools/swap_meshes.py and tools/set_objects.py can't carry over: a part listed here
# whose mesh has no painting left gets OBJECT_SUPPORT, tree(auto), instead, so it isn't left with no supports at all.
# (The on-legs tunnel had Bambu's trees too, from 2026-12-04 until its redesign the next day; now only the landing box
# gets tree(auto), for its window heads.)
PAINTED_SUPPORT = {'ridge_pair.stl': [('enable_support', '1'), ('support_type', 'tree(manual)'), ('support_style', 'tree_organic'),
                                      ('support_on_build_plate_only', '1'), ('support_critical_regions_only', '1'),
                                      ('bridge_no_support', '1')]}
# metadata Bambu Studio fills in from the logged-in account: blanked in 3D/3dmodel.model
ACCOUNT_META = r'DesignerUserId|[A-Za-z]*User(?:Id|Name)|[A-Za-z_]*user_(?:id|name)'

_idx = {}


def index(kind):
    if kind not in _idx:
        out = {}
        for f in os.listdir(os.path.join(BBL, kind)):
            if f.endswith('.json'):
                try:
                    d = json.load(open(os.path.join(BBL, kind, f)))
                except ValueError:
                    continue
                out[d.get('name', f[:-5])] = os.path.join(BBL, kind, f)
        _idx[kind] = out
    return _idx[kind]


def flatten(kind, name):
    d = json.load(open(index(kind)[name]))
    base = flatten(kind, d['inherits']) if d.get('inherits') else {}
    base.update({k: v for k, v in d.items() if k != 'inherits'})
    return base


def diff_keys(project, system):
    keys = []
    for k, v in system.items():
        if k in SKIP or k not in project:
            continue
        pv = project[k]
        if isinstance(v, list) and not isinstance(pv, list):
            pv = [pv]
        if isinstance(pv, list) and isinstance(v, list) and len(pv) != len(v) and len(set(map(str, v))) == 1:
            v = [v[0]] * len(pv)   # system lists one value per extruder; the project may carry more
        if str(pv) != str(v):
            keys.append(k)
    return ';'.join(sorted(keys))


def painted_objects(files):
    """ids of the objects (as in model_settings.config) that have painted supports in their mesh"""
    top = files['3D/3dmodel.model'].decode()
    out = set()
    for m in re.finditer(r'<object id="(\d+)"[^>]*>\s*<components>(.*?)</components>', top, re.S):
        for path, sub in re.findall(r'<component p:path="/?([^"]+)" objectid="(\d+)"', m.group(2)):
            mesh = re.search(r'<object id="%s"[^>]*>.*?</object>' % sub, files.get(path, b'').decode(), re.S)
            if mesh and 'paint_supports="' in mesh.group(0):
                out.add(m.group(1))
    return out


def fix(path):
    def fail(what):
        raise SystemExit(f'{path}: {what}; nothing written')
    z = zipfile.ZipFile(path)
    items = [(i, z.read(i.filename)) for i in z.infolist()]
    z.close()
    files = {i.filename: d for i, d in items}
    for need in ('Metadata/model_settings.config', 'Metadata/project_settings.config', '3D/3dmodel.model'):
        if need not in files:
            fail(f'no {need}')
    out = []
    names = set(re.findall(r'<metadata key="name" value="([^"]+\.stl)"/>', files['Metadata/model_settings.config'].decode()))
    if not names:
        fail('no object named *.stl in Metadata/model_settings.config')
    painted = painted_objects(files)
    for info, data in items:
        if info.filename == 'Metadata/project_settings.config':
            cfg = json.loads(data)
            cfg['enable_support'] = '0'   # supports are built into the parts; the few slicer ones are set per part
            # the command line records the extruders' nozzle as 0.4 whatever the profile; Bambu Studio sees the
            # mismatch with the printer and reloads its default settings (2 walls, 3 shells, grid...), so match it
            if cfg.get('nozzle_diameter'):
                cfg['extruder_nozzle_diameter'] = list(cfg['nozzle_diameter'])
            # Bambu Studio 2.9.2 (2026-12) records each extruder's nozzle as "<volume type>#<count>"; its command line
            # stops with "No valid nozzle found" on a file exported before that leaves the list empty
            if not cfg.get('extruder_nozzle_stats') and cfg.get('nozzle_volume_type'):
                cfg['extruder_nozzle_stats'] = [f'{v}#1' for v in cfg['nozzle_volume_type']]
            if cfg['print_settings_id'] not in index('process'):   # an older export renamed the profile
                cfg['print_settings_id'] = cfg['print_settings_id'].rsplit(' ', 1)[0]
            for kind, key in (('process', 'print_settings_id'), ('machine', 'printer_settings_id')):
                if cfg.get(key) not in index(kind):
                    fail(f'{key} "{cfg.get(key)}" is not one of Bambu Studio\'s {kind} profiles in {BBL}')
            p = diff_keys(cfg, flatten('process', cfg['print_settings_id']))
            p = ';'.join(sorted(set(filter(None, p.split(';'))) | {k for k in FORCE if k in cfg}))
            fils = cfg.get('filament_settings_id') or []
            f = [diff_keys(cfg, flatten('filament', n)) if n in index('filament') else '' for n in fils]
            f = [';'.join(sorted(set(filter(None, x.split(';'))) | {k for k in FORCE_FILAMENT if k in cfg})) for x in f]
            for key, colours in COLOURS:
                if key in os.path.basename(path):
                    if len(colours) > 1 and len(fils) != len(colours):
                        fail(f'{len(fils)} filaments, but {len(colours)} colours in COLOURS')
                    for k in ('filament_colour', 'filament_multi_colour'):
                        if cfg.get(k):
                            cfg[k] = list(colours) + list(cfg[k][len(colours):])
            for k, v in MACHINE_SET.items():
                if k in cfg:
                    cfg[k] = v
            m = diff_keys(cfg, flatten('machine', cfg['printer_settings_id']))
            cfg['different_settings_to_system'] = [p] + f + [m]
            data = json.dumps(cfg, indent=4).encode()
            print(f"{os.path.basename(path)}: process differs in {len(p.split(';')) if p else 0} settings"
                  f" ({'supports on' if cfg.get('enable_support') == '1' else 'supports off'} globally)")
        elif info.filename == 'Metadata/model_settings.config':
            text = data.decode()

            def add(m):
                block = m.group(0)
                name = re.search(r'<metadata key="name" value="([^"]+)"', block)
                if not name:
                    fail(f'object {m.group(1)} has no name in Metadata/model_settings.config')
                name = name.group(1)
                kv = []
                # drop any slicer supports set before, then set them again on the parts that need them
                block = re.sub(r'\n\s*<metadata key="(%s)" value="[^"]*"/>' % '|'.join(SUPPORT_KEYS), '', block)
                if name in NEEDS_SUPPORT:
                    if name in PAINTED_SUPPORT and m.group(1) in painted:
                        kv += PAINTED_SUPPORT[name]
                    else:
                        if name in PAINTED_SUPPORT:
                            print(f'    {name}: no painted supports in its mesh, so tree(auto)')
                        kv += OBJECT_SUPPORT
                if name in BRIM:   # (replacing any brim an older version of this script set)
                    block = re.sub(r'\n\s*<metadata key="(brim_type|brim_width)" value="[^"]*"/>', '', block)
                    kv += [('brim_type', 'outer_only'), ('brim_width', str(BRIM[name]))]
                if name in INFILL:
                    block = re.sub(r'\n\s*<metadata key="sparse_infill_density" value="[^"]*"/>', '', block)
                    kv += [('sparse_infill_density', f'{INFILL[name]}%')]
                for k, v in PART_SETTINGS.get(name, []):
                    block = re.sub(r'\n\s*<metadata key="%s" value="[^"]*"/>' % k, '', block)
                    kv.append((k, v))
                if not kv:
                    return block
                extra = ''.join(f'\n    <metadata key="{k}" value="{v}"/>' for k, v in kv)
                return re.sub(r'(<metadata key="name" value="[^"]+"/>)', r'\1' + extra, block, count=1)

            text, n = re.subn(r'<object id="(\d+)">.*?</object>', add, text, flags=re.S)
            if not n:
                fail('no <object id="..."> in Metadata/model_settings.config')
            # each plate prints with one filament slot (a plate never changes filament part-way through)
            ext = {m.group(1): re.search(r'<metadata key="extruder" value="(\d+)"', m.group(0)).group(1)
                   for m in re.finditer(r'<object id="(\d+)">.*?</object>', text, re.S) if 'key="extruder"' in m.group(0)}
            for pb in re.findall(r'<plate>.*?</plate>', text, re.S):
                slots = {ext.get(o, '1') for o in re.findall(r'<metadata key="object_id" value="(\d+)"/>', pb)}
                if len(slots) > 1:
                    pid = re.search(r'plater_id" value="(\d+)"', pb).group(1)
                    fail(f'plate {pid} uses filaments {sorted(slots)}')
            hits = len(re.findall(r'<metadata key="enable_support" value="1"/>', text))
            brims = len(re.findall(r'<metadata key="brim_width" value="\d+"/>', text))
            if hits or brims:
                print(f"    per-object: supports on {hits}, wider brim {brims}")
            data = text.encode()
        elif info.filename == '3D/3dmodel.model':
            text, n = re.subn(r'(<metadata name="(?:%s)">)[^<]+(</metadata>)' % ACCOUNT_META, r'\1\2', data.decode())
            if n:
                print(f'{os.path.basename(path)}: blanked {n} account field(s) in 3D/3dmodel.model')
            data = text.encode()
        out.append((info, data))
    tmp = path + '.tmp'
    with zipfile.ZipFile(tmp, 'w', zipfile.ZIP_DEFLATED) as w:
        for info, data in out:
            w.writestr(info, data)
    os.replace(tmp, path)


for p in sys.argv[1:]:
    if p.endswith('_sliced.3mf'):   # a sliced copy (git-ignored), not a project file
        continue
    fix(p)
