"""Name the plates in the release project files, so Bambu Studio and MakerWorld show what each plate holds.

Usage: python3 -I tools/name_plates.py   (rewrites the names in release/*.3mf; run it again after re-exporting)
"""
import os, re, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NAMES = {
    'on_legs': ['Corner FL + ridge caps + small parts', 'Corner BL + 3 legs + seam caps', 'Corner FR',
                'Corner BR + window retainers', 'Door surround + centre leg', 'Hatch frame + window retainers',
                'Roof FR', 'Roof BR', 'Roof BL', 'Roof FL', 'Inner door ring', 'Hatch flap + floor keys'],
    'mounted': ['Corner FL + ridge caps + fence standoff', 'Corner BL + fence house cleat',
                'Corner FR (mount) + fence post cleat', 'Corner BR (mount) + window retainers',
                'Tree plate (tree mount only)', 'Door surround (mount)', 'Hatch frame + landing ledge',
                'Roof BL', 'Roof FL', 'Roof FR (mount)', 'Roof BR (mount)', 'Inner door ring',
                'Hatch flap + floor keys'],
    'on_legs_walls': ['Corner FL', 'Corner BL', 'Corner FR', 'Corner BR'],
    'on_legs_tunnel_roof': ['Roof FR', 'Roof BR', 'Roof FL', 'Roof BL', 'Tunnel roof (door section)',
                            'Tunnel roof (ramp)'],
    'tunnel_body': ['Tunnel landing', 'Tunnel ramp'],
    'entrance_tunnel': ['Tunnel body', 'Tunnel roof'],
    'trim1_ridge_caps': ['Ridge caps'],
    'trim2_supported': ['Hatch frame + latch keepers', 'Hatch flap'],
    'trim3_small': ['Legs, seam caps, saddle + small parts', 'Inner door ring + window retainers',
                    'Floor keys + window retainer'],
    'printed_brackets': ['Support bracket 1', 'Support bracket 2'],
    'pane_jig': ['Pane cutting guides'],
    'cushion_mat': ['Cushion mat tile (print 4)'],
    'test_coupons': ['Test coupons'],
    'test_coupons_retest': ['Test coupons (retest)'],
    'test_key': ['Floor key test'],
    'test_breakaway': ['Breakaway support test'],
}


def esc(s):
    return s.replace('&', '&amp;').replace('"', '&quot;').replace('<', '&lt;')


def main():
    for key, names in NAMES.items():
        path = os.path.join(ROOT, 'release', f'cat_cottage_H2D_{key}.3mf')
        with zipfile.ZipFile(path) as z:
            infos = z.infolist(); data = {i.filename: z.read(i.filename) for i in infos}
        ms = data['Metadata/model_settings.config'].decode()
        plates = re.findall(r'<plate>.*?</plate>', ms, re.S)
        if len(plates) != len(names):
            raise SystemExit(f'{key}: {len(plates)} plates but {len(names)} names')
        for block in plates:
            pid = int(re.search(r'plater_id" value="(\d+)"', block).group(1))
            new = re.sub(r'(plater_name" value=")[^"]*(")', lambda m: m.group(1) + esc(names[pid - 1]) + m.group(2), block)
            ms = ms.replace(block, new)
        data['Metadata/model_settings.config'] = ms.encode()
        tmp = path + '.tmp'
        with zipfile.ZipFile(tmp, 'w', zipfile.ZIP_DEFLATED) as w:
            for i in infos:
                w.writestr(i, data[i.filename])
        os.replace(tmp, path)
        print(f'{os.path.basename(path)}: {len(names)} plates named')


main()
