#!/usr/bin/env bash
# tools/logo/logo-sablon.html'den şeffaf arka planlı logo PNG'leri üretir.
# Kullanım (depo kökünden): bash tools/logo/logo-olustur.sh
set -euo pipefail
cd "$(dirname "$0")/../.."
CHROME="${CHROME:-/c/Program Files/Google/Chrome/Application/chrome.exe}"
SRC="file:///$(cygpath -m "$PWD/tools/logo/logo-sablon.html" 2>/dev/null || echo "$PWD/tools/logo/logo-sablon.html")"
OUT="$(cygpath -w "$PWD/assets/logo" 2>/dev/null || echo "$PWD/assets/logo")"
mkdir -p assets/logo
for boy in 1024 512 180; do
  olcek=$(awk "BEGIN{print $boy/1024}")
  "$CHROME" --headless=new --hide-scrollbars --virtual-time-budget=8000 --default-background-color=00000000 \
    --window-size=1024,1024 --force-device-scale-factor="$olcek" \
    --screenshot="$OUT/pilavci-cengo-logo-$boy.png" "$SRC" 2>/dev/null
done
ls -l assets/logo
