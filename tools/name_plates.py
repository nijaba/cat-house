"""Name the plates in the release project files, so Bambu Studio and MakerWorld show what each plate holds.

Usage: python3 -I tools/name_plates.py   (rewrites the names in release/*.3mf; run it again after re-exporting)
Checks every file against the table first and writes nothing if any of them doesn't match.
"""
import glob, os, re, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NAMES = {
    'on_legs': ['Test coupons', 'Breakaway test', 'Corner FL (print first and check)', 'Corner BL', 'Corner FR',
                'Corner BR', 'Roof FR', 'Roof BR', 'Roof FL', 'Roof BL', 'Ridge caps',
                '4 legs, centre leg, 2 seam caps, saddle, latch hooks, 1 window retainer',
                'Inner door ring, 3 window retainers, 4 floor keys', 'Hatch frame + latch keepers', 'Hatch flap',
                'Prop rod, bracket, clip + socket', 'Door surround (skip with the tunnel)',
                'Ridge beam + 2 end plates (optional)'],
    'on_legs_tunnel': ['Tunnel landing box', 'Tunnel ramp', 'Tunnel base (upside down)', 'Tunnel roof, door section',
                       'Tunnel roof, ramp'],
    'mounted': ['Test coupons', 'Breakaway test', 'Corner FL (print first and check; skip with the wall tunnel)',
                'Corner BL', 'Corner FR (mount)', 'Corner BR (mount)', 'Roof FR (mount)', 'Roof BR (mount)',
                'Roof FL', 'Roof BL', 'Ridge caps',
                'Seam cap, seam cap (mount), saddle, latch hooks, 2 window retainers',
                'Inner door ring + 4 floor keys', 'Hatch frame + latch keepers', 'Hatch flap',
                'Prop rod, bracket, clip + socket', 'Door surround (mount) (skip with a tunnel)',
                'Landing ledge (skip with the wall tunnel)', 'House cleat + standoff',
                'Post cleat (fence, post or wall; skip for a tree)', 'Tree plate (tree only)',
                'Support bracket 1 (optional)', 'Support bracket 2 (optional)',
                'Ridge beam + 2 end plates (optional)'],
    'mounted_tunnel': ['Tunnel body (post or tree)', 'Tunnel roof (post or tree)',
                       'Corner FL, wall layout (instead of mounted plate 3)',
                       'Landing ledge, wall layout (instead of mounted plate 18)', 'Tunnel body, wall layout',
                       'Tunnel roof, wall layout'],
    'pane_jig': ['Pane cutting guides'],
    'cushion_mat': ['Cushion mat tile, back right', 'Cushion mat tile mirrored, back left',
                    'Cushion mat tile, front left', 'Cushion mat tile mirrored, front right'],
    'magnet_boot': ['1 magnet boot, fit test (pause at layer 11 for the magnets)',
                    '4 magnet boots (pause at layer 11 for the magnets)'],
}


def esc(s):
    return s.replace('&', '&amp;').replace('"', '&quot;').replace('<', '&lt;')


def renamed(key, names):
    """(path, zip entries, new contents) with the plates named, or an error message"""
    path = os.path.join(ROOT, 'release', f'cat_cottage_H2D_{key}.3mf')
    if not os.path.exists(path):
        return f'{path}: no such file'
    with zipfile.ZipFile(path) as z:
        infos = z.infolist(); data = {i.filename: z.read(i.filename) for i in infos}
    if 'Metadata/model_settings.config' not in data:
        return f'{path}: no Metadata/model_settings.config'
    ms = data['Metadata/model_settings.config'].decode()
    plates = re.findall(r'<plate>.*?</plate>', ms, re.S)
    if len(plates) != len(names):
        return f'{path}: {len(plates)} plates but {len(names)} names in tools/name_plates.py'
    ids = []
    for block in plates:
        pid = re.search(r'plater_id" value="(\d+)"', block)
        if not pid:
            return f'{path}: a plate without plater_id'
        pid = int(pid.group(1)); ids.append(pid)
        if not 1 <= pid <= len(names):
            return f'{path}: plate {pid} but {len(names)} names'
        new, k = re.subn(r'(plater_name" value=")[^"]*(")', lambda m: m.group(1) + esc(names[pid - 1]) + m.group(2), block)
        if k != 1:
            return f'{path}: plate {pid} has {k} plater_name entries, expected 1'
        ms = ms.replace(block, new)
    if sorted(ids) != list(range(1, len(names) + 1)):
        return f'{path}: plate ids {sorted(ids)}'
    data['Metadata/model_settings.config'] = ms.encode()
    return path, infos, data


def main():
    done, errors = [], []
    for key, names in NAMES.items():
        r = renamed(key, names)
        if isinstance(r, str):
            errors.append(r)
        else:
            done.append((len(names),) + r)
    known = {os.path.join(ROOT, 'release', f'cat_cottage_H2D_{k}.3mf') for k in NAMES}
    errors += [f'{p}: not in tools/name_plates.py' for p in sorted(glob.glob(os.path.join(ROOT, 'release', '*.3mf')))
               if p not in known and not p.endswith('_sliced.3mf')]
    if errors:
        raise SystemExit('\n'.join(errors) + '\nnothing written')
    for count, path, infos, data in done:
        tmp = path + '.tmp'
        with zipfile.ZipFile(tmp, 'w', zipfile.ZIP_DEFLATED) as w:
            for i in infos:
                w.writestr(i, data[i.filename])
        os.replace(tmp, path)
        print(f'{os.path.basename(path)}: {count} plates named')


main()
