"""Where OpenSCAD and Bambu Studio's built-in profiles are on this machine, for build.sh, tools/rain_test.sh,
tools/fix_3mf.py and tools/flatten_profiles.py.

Order: the environment override ($OPENSCAD, $BAMBU_PROFILES), the macOS app, (OpenSCAD only) `openscad` on the
PATH, then the Linux flatpak.

Usage from a shell: python3 -I tools/find_tools.py openscad [dir ...]
  prints the OpenSCAD command, one argument per line (the flatpak gets read-write access to the repository and
  to each dir given, and X11 for PNG renders); exits 1 with a one-line message if there is none.
"""
import os, shutil, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FLATPAK_ROOTS = [os.path.expanduser('~/.local/share/flatpak/app'), '/var/lib/flatpak/app']
OPENSCAD_MAC = ['/Applications/OpenSCAD-2021.01.app/Contents/MacOS/OpenSCAD', '/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD']
OPENSCAD_FLATPAK = 'org.openscad.OpenSCAD'
BAMBU_MAC = '/Applications/BambuStudio.app/Contents/Resources/profiles/BBL'
BAMBU_FLATPAK = 'com.bambulab.BambuStudio'


def _flatpak(app):
    return bool(shutil.which('flatpak')) and any(os.path.isdir(os.path.join(r, app)) for r in FLATPAK_ROOTS)


def bambu_profiles():
    """Bambu Studio's BBL profile folder, or SystemExit with how to set $BAMBU_PROFILES"""
    env = os.environ.get('BAMBU_PROFILES', '')
    if env:
        if os.path.isdir(env):
            return env
        raise SystemExit(f'BAMBU_PROFILES={env} is not a folder')
    for p in [BAMBU_MAC] + [os.path.join(r, BAMBU_FLATPAK, 'current/active/files/share/BambuStudio/profiles/BBL') for r in FLATPAK_ROOTS]:
        if os.path.isdir(p):
            return p
    raise SystemExit("Bambu Studio's profiles not found: set BAMBU_PROFILES to its profiles/BBL folder")


def openscad(dirs=()):
    """the OpenSCAD command as a list of arguments, or SystemExit with how to set $OPENSCAD"""
    env = os.environ.get('OPENSCAD', '')
    if env:
        return [env]
    for p in OPENSCAD_MAC:
        if os.access(p, os.X_OK):
            return [p]
    if shutil.which('openscad'):
        return ['openscad']
    if _flatpak(OPENSCAD_FLATPAK):
        # the sandbox sees only the folders it is given; PNG renders need X11 (OpenSCAD's offscreen GL fails on Wayland)
        fs = [f'--filesystem={os.path.abspath(d)}' for d in [ROOT, *dirs]]
        return ['flatpak', 'run', '--nosocket=wayland', '--nosocket=fallback-x11', '--socket=x11', *fs, OPENSCAD_FLATPAK]
    raise SystemExit('OpenSCAD not found: set OPENSCAD to the OpenSCAD program')


if __name__ == '__main__':
    if sys.argv[1:2] != ['openscad']:
        raise SystemExit(__doc__.split('\n\n')[-1].strip())
    print('\n'.join(openscad(sys.argv[2:])))
