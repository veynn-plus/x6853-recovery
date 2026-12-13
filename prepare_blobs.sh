#!/usr/bin/env bash
# Menyalin blob XOS 16 dari ~/rec ke device-tree. Jalankan di PC, sekali saja.
# Pemakaian:  bash prepare_blobs.sh [folder_rec]     (default: ~/rec)
set -euo pipefail
SRC="${1:-$HOME/rec}"
HERE="$(cd "$(dirname "$0")" && pwd)"
T="$HERE/device-tree"
R="$T/recovery/root"

need() { [ -e "$1" ] || { echo "HILANG: $1"; exit 1; }; }

need "$SRC/stock16/dtb"
need "$SRC/vtee/bin/mcDriverDaemon"
need "$SRC/vtee/bin/hw/android.hardware.gatekeeper-service.trustonic"
need "$SRC/vtee/bin/hw/android.hardware.security.keymint@3.0-service.trustonic"
need "$SRC/extra/vendor/lib64/android.hardware.security.keymint-V4-ndk.so"

mkdir -p "$R/vendor/bin/hw" "$R/vendor/lib64" "$R/vendor/app/mcRegistry" \
         "$R/vendor/etc/vintf/manifest" "$R/lib/modules" "$T/prebuilt"

# dtb hanya agar build jalan (tidak ikut di-flash)
cp "$SRC/stock16/dtb" "$T/prebuilt/dtb.img"

# binary TEE XOS 16
cp "$SRC/vtee/bin/mcDriverDaemon" "$R/vendor/bin/"
cp "$SRC/vtee/bin/hw/android.hardware.gatekeeper-service.trustonic" \
   "$SRC/vtee/bin/hw/android.hardware.security.keymint@3.0-service.trustonic" "$R/vendor/bin/hw/"
chmod 755 "$R"/vendor/bin/mcDriverDaemon "$R"/vendor/bin/hw/*

# library
for f in android.hardware.gatekeeper-V1-ndk.so android.hardware.security.keymint-V3-ndk.so \
         android.hardware.security.rkp-V1-ndk.so android.hardware.security.secureclock-V1-ndk.so \
         android.hardware.security.sharedsecret-V1-ndk.so libMcClient.so libtneclient.so; do
  need "$SRC/vlibs/$f"; cp "$SRC/vlibs/$f" "$R/vendor/lib64/"
done
cp "$SRC/extra/vendor/lib64/android.hardware.security.keymint-V4-ndk.so" "$R/vendor/lib64/"

# vintf dari HP
cp "$SRC"/vtee/etc/vintf/manifest/*trustonic*.xml "$R/vendor/etc/vintf/manifest/"

# trustlet: semua KECUALI 0506* (54 MB, tidak dipakai tree XOS 15 yang dekripsinya jalan)
find "$SRC/vtee/app/mcRegistry" -type f ! -name '0506*' -exec cp {} "$R/vendor/app/mcRegistry/" \;

# modul touch
cp "$SRC"/extra/odm_dlkm/lib/modules/{adaptive-ts,focaltech_ft3683g,gt9916_common}.ko "$R/lib/modules/"

echo "== selesai. Total ukuran blob:"
du -sh "$R/vendor" "$R/lib"
