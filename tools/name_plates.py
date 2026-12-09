"""Name the plates in the release project files, so Bambu Studio and MakerWorld show what each plate holds.

Usage: python3 -I tools/name_plates.py   (rewrites the names in release/*.3mf; run it again after re-exporting)
Checks every file against the table first and writes nothing if any of them doesn't match.
"""
import glob, os, re, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NAMES = {
    'on_legs': ['Corner FL + small parts', 'Corner BL + 3 legs + seam caps', 'Corner FR',
                'Corner BR + window retainers', 'Door surround + centre leg', 'Hatch frame + window retainers',
                'Roof FR', 'Roof BR', 'Roof BL', 'Roof FL', 'Inner door ring', 'Hatch flap + floor keys', 'Ridge caps'],
    'mounted': ['Corner FL + fence standoff', 'Corner BL + fence house cleat',
                'Corner FR (mount) + fence post cleat', 'Corner BR (mount) + window retainers',
                'Tree plate (tree mount only)', 'Door surround (mount)', 'Hatch frame + landing ledge',
                'Roof BL', 'Roof FL', 'Roof FR (mount)', 'Roof BR (mount)', 'Inner door ring',
                'Hatch flap + floor keys', 'Ridge caps'],
    'on_legs_walls': ['Corner FL', 'Corner BL', 'Corner FR', 'Corner BR'],
    'on_legs_tunnel_roof': ['Roof FR', 'Roof BR', 'Roof FL', 'Roof BL', 'Tunnel roof (door section)',
                            'Tunnel roof (ramp)'],
    'tunnel_body': ['Tunnel landing box', 'Tunnel ramp', 'Tunnel base (upside down)', 'Door drill guide'],
    'entrance_tunnel': ['Tunnel body', 'Tunnel roof'],
    'trim1_ridge_caps': ['Ridge caps'],
    'ridge_beam': ['Ridge beam + 2 end plates'],
    'holdopen': ['Lid hold-open: rail, stay, rack', 'Rack for a mounted house (instead of plate 1\'s)'],
    'trim2_supported': ['Hatch frame + latch keepers', 'Hatch flap'],
    'trim3_small': ['Legs, seam caps, saddle + small parts', 'Inner door ring, window retainers + floor keys'],
    'printed_brackets': ['Support bracket 1', 'Support bracket 2'],
    'pane_jig': ['Pane cutting guides'],
    'cushion_mat': ['Cushion mat tile, back right + front left (print 2)', 'Cushion mat tile mirrored, back left + front right (print 2)'],
    'test_coupons': ['Test coupons'],
    'test_coupons_retest': ['Test coupons (retest)'],
    'test_key': ['Floor key test'],
    'test_breakaway': ['Breakaway support test'],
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
