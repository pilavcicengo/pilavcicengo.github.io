#!/usr/bin/env bash
# tools/menu-sablon.html'den menu.pdf (A4) ve menu.png üretir.
# Kullanım (depo kökünden): bash tools/menu-olustur.sh
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/c/Program Files/Google/Chrome/Application/chrome.exe}"
SRC="file:///$(cygpath -m "$PWD/tools/menu-sablon.html" 2>/dev/null || echo "$PWD/tools/menu-sablon.html")"
OUT="$(cygpath -w "$PWD" 2>/dev/null || echo "$PWD")"
ORTAK=(--headless=new --disable-gpu --hide-scrollbars --run-all-compositor-stages-before-draw --virtual-time-budget=8000)
"$CHROME" "${ORTAK[@]}" --no-pdf-header-footer --print-to-pdf="$OUT/menu.pdf" "$SRC"
"$CHROME" "${ORTAK[@]}" --window-size=794,1123 --force-device-scale-factor=2 --screenshot="$OUT/menu.png" "$SRC"
ls -l menu.pdf menu.png
