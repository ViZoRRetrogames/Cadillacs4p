#!/bin/bash
# Uso / Usage: scripts/build.sh <carpeta_salida> [test]
#
# Necesita / Needs:
#   - roms/dino.zip: tu volcado del set World "dino" (930201) de MAME / your own dump
#     (otra ruta con ROMZIP=/ruta/dino.zip)
#   - binutils-m68k-linux-gnu y python3 con Pillow
#
# Variables opcionales / optional: VERSION (texto "VER x.y" del título), GFXMODS, TXTPAL
set -e
cd "$(dirname "$0")/.."
ROMZIP=${ROMZIP:-roms/dino.zip}
export VERSION=${VERSION:-0.14}
export TXTPAL=${TXTPAL:-28}
GFXMODS=${GFXMODS:-"tag4 vlogo tag4s"}
O=${1:?"uso: scripts/build.sh <carpeta_salida> [test]"}
[ -f "$ROMZIP" ] || { echo "No encuentro $ROMZIP (pon ahí tu dino.zip original)"; exit 1; }

# 1) Imagen lineal del programa 68000 desde tus ROM / linear 68k program image from your ROMs
T=$(mktemp -d)
unzip -q -o "$ROMZIP" cde_23a.8f cde_22a.7f cde_21a.6f -d "$T"
python3 scripts/build.py "$T" prog.bin
rm -rf "$T"

# 2) Código generado / generated code (patch/p4.s)
python3 scripts/gen_sel.py

# 3) Ensamblar y aplicar los parches / assemble and apply patches
cat patch/p1.s patch/p2.s patch/p3.s patch/p4.s patch/p5.s patch/p6.s patch/p7a.s patch/p7b.s patch/p7c.s \
    patch/p8.s patch/p9.s patch/p10.s patch/p11.s patch/p12.s patch/p13.s > patch/all.s
if [ "$2" == "test" ]; then export TESTP4=1; fi
python3 scripts/patcher.py prog.bin patch/all.s "$O" "$ROMZIP" > "$O.log"
grep -i error "$O.log" || true

# 4) Gráficos nuevos ("4", etiquetas 4P, logo ViZoR) / new graphics
python3 scripts/gfxpatch.py "$O/dino.zip" $GFXMODS
echo "Listo / done: $O/dino.zip (nombres MAME). Para HBMAME: python3 scripts/mkset.py $O/dino.zip <qsound.zip> dimovzr.zip"
