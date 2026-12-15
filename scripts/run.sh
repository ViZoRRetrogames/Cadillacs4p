#!/bin/bash
# Arnés de pruebas con MAME + Lua / test harness. Uso: scripts/run.sh script.lua [rompath]
cd "$(dirname "$0")/.."
RP=${2:-roms}
mkdir -p snap
timeout 600 mame dino -rompath "$RP" -debug -debugger none -video none -sound none -nothrottle -skip_gameinfo \
  -snapshot_directory snap -cfg_directory cfg -nvram_directory nvram -autoboot_script "$1" > mame.out 2>&1
