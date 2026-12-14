#!/usr/bin/env bash
# Jalankan DARI DALAM folder x6853-recovery:  bash apply_fix.sh
# Menaruh libc++ stock XOS 16 di folder terpisah + setenv untuk gatekeeper & keymint Trustonic.
set -euo pipefail
SRC="${1:-$HOME/rec}/s16_r/system/lib64/libc++.so"
RC="device-tree/recovery/root/init.recovery.mt6789.rc"
[ -f "$SRC" ] || { echo "HILANG: $SRC"; exit 1; }
[ -f "$RC" ]  || { echo "HILANG: $RC (jalankan dari folder x6853-recovery)"; exit 1; }
if grep -q 'a16' "$RC"; then echo "sudah pernah diterapkan, skip"; exit 0; fi
mkdir -p device-tree/recovery/root/vendor/lib64/a16
cp "$SRC" device-tree/recovery/root/vendor/lib64/a16/libc++.so
ENVLINE='    setenv LD_LIBRARY_PATH /vendor/lib64/a16:/system/lib64:/vendor/lib64:/vendor/lib64/hw'
sed -i "/^service vendor.gatekeeper-aidl /a\\$ENVLINE" "$RC"
sed -i "/^service vendor.keymint-trustonic /a\\$ENVLINE" "$RC"
echo "== hasil di rc:"; grep -n -A2 '^service vendor.gatekeeper-aidl\|^service vendor.keymint-trustonic' "$RC"
ls -l device-tree/recovery/root/vendor/lib64/a16/
echo "SELESAI. Lanjut: git add -A && git commit -m 'libc++ a16 untuk service Trustonic' && git push"
