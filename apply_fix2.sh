#!/usr/bin/env bash
# Jalankan DARI DALAM folder x6853-recovery, SETELAH symcheck.py menulis ~/rec/a16_libs.txt:  bash apply_fix2.sh
# 1) manifest VINTF Trustonic: version 9.0 -> 1.0 (libvintf 12.1 tidak mengerti 9.0)
# 2) salin lib Android 16 hasil symcheck ke folder a16 (dipakai khusus gatekeeper & keymint lewat setenv)
set -euo pipefail
REC="${1:-$HOME/rec}"
R="device-tree/recovery/root"
M="$R/vendor/etc/vintf/manifest"
A="$R/vendor/lib64/a16"
[ -d "$M" ] || { echo "HILANG: $M (jalankan dari folder x6853-recovery)"; exit 1; }
[ -f "$REC/a16_libs.txt" ] || { echo "HILANG: $REC/a16_libs.txt (jalankan symcheck.py dulu)"; exit 1; }
n=0
for f in "$M"/*.xml; do
  if grep -q '<manifest version="9.0"' "$f"; then sed -i 's/<manifest version="9.0"/<manifest version="1.0"/' "$f"; n=$((n+1)); fi
done
echo "manifest diperbaiki: $n file"
grep -H '<manifest' "$M"/*.xml
mkdir -p "$A"
c=0
while IFS= read -r rel; do
  [ -z "$rel" ] && continue
  src="$REC/s16_r/$rel"
  [ -f "$src" ] || { echo "HILANG: $src"; exit 1; }
  cp -L "$src" "$A/$(basename "$rel")"; c=$((c+1))
done < "$REC/a16_libs.txt"
echo "lib a16: $c file"; ls -l "$A"
echo "SELESAI. Lanjut: git add -A && git commit -m 'vintf 1.0 + lib a16 (binder) untuk service Trustonic' && git push"
