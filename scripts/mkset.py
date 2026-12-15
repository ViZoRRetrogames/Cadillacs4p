#!/usr/bin/env python3
"""Crea el set de HBMAME dimovzr.zip a partir del dino.zip parcheado por build.sh.
Builds the HBMAME set dimovzr.zip from the dino.zip patched by build.sh.

Uso / usage: python3 scripts/mkset.py salida/dino.zip qsound.zip dimovzr.zip

- salida/dino.zip: el que genera scripts/build.sh (nombres de MAME)
- qsound.zip: tu set "qsound" de MAME, del que se toma dl-1425.bin
Comprueba las CRC con hbmame/dimovzr_driver.txt; si no coinciden, el driver
no reconocerá el set (o has cambiado el código: actualiza las CRC del driver).
"""
import sys, zipfile, zlib, re, os

MAP = {  # MAME (dino) -> HBMAME (dimovzr)
    'cde_23a.8f': 'c25vzr.p1', 'cde_22a.7f': 'c25vzr.p2', 'cde_21a.6f': 'c25vzr.p3',
    'cd-1m.3a': 'c25vzr.c01', 'cd-3m.5a': 'c25vzr.c03', 'cd-2m.4a': 'c25vzr.c05', 'cd-4m.6a': 'c25vzr.c07',
    'cd-5m.7a': 'c25.c17', 'cd-7m.9a': 'c25.c19', 'cd-6m.8a': 'c25.c21', 'cd-8m.10a': 'c25.c23',
    'cd_q.5k': 'c25.m1',
    'cd-q1.1k': 'c25.q1', 'cd-q2.2k': 'c25.q2', 'cd-q3.3k': 'c25.q3', 'cd-q4.4k': 'c25.q4',
    'dino.key': 'dino.key',
}

def main():
    src, qs, out = sys.argv[1:4]
    drv = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'hbmame', 'dimovzr_driver.txt')
    want = dict(re.findall(r'ROM_LOAD\w*\(\s*"([^"]+)"[^\n]*?CRC\(([0-9a-f]{8})\)', open(drv).read()))
    zin = zipfile.ZipFile(src)
    files = {}
    for name in zin.namelist():
        if name in MAP:
            files[MAP[name]] = zin.read(name)
    missing = sorted(set(MAP.values()) - set(files))
    if missing:
        sys.exit('Faltan en %s: %s' % (src, ', '.join(missing)))
    files['dl-1425.bin'] = zipfile.ZipFile(qs).read('dl-1425.bin')
    bad = 0
    for n, d in sorted(files.items()):
        crc = '%08x' % (zlib.crc32(d) & 0xffffffff)
        ok = (n not in want) or want[n] == crc
        if not ok:
            bad += 1
        print('%-12s %s %s' % (n, crc, 'OK' if ok else 'distinta (driver: %s)' % want[n]))
    with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
        for n, d in sorted(files.items()):
            z.writestr(n, d)
    print('Escrito', out, '' if not bad else '(%d CRC no coinciden con el driver)' % bad)

if __name__ == '__main__':
    main()
