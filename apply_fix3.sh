#!/usr/bin/env bash
# Jalankan DARI DALAM folder x6853-recovery:  bash apply_fix3.sh
# Ganti versi OS/patch level palsu (99.87.36 / 2099-12-31) dengan nilai ASLI HP:
# Android 16, security patch 2026-11-05 (dibaca dari getprop HP pada 15 Des 2026).
set -euo pipefail
F="device-tree/BoardConfig.mk"
[ -f "$F" ] || { echo "HILANG: $F (jalankan dari folder x6853-recovery)"; exit 1; }
if grep -q 'PLATFORM_SECURITY_PATCH := 2026-11-05' "$F"; then echo "sudah pernah diterapkan, skip"; exit 0; fi
cat >> "$F" <<'EOT'

# Nilai ASLI HP (getprop 15 Des 2026): release 16, security_patch 2026-11-05.
# Menimpa hack common (99.87.36 / 2099-12-31) supaya KeyMint tidak diberi nilai "dari masa depan".
PLATFORM_VERSION := 16
PLATFORM_VERSION_LAST_STABLE := 16
PLATFORM_SECURITY_PATCH := 2026-11-05
VENDOR_SECURITY_PATCH := 2026-11-05
BOOT_SECURITY_PATCH := 2026-11-05
EOT
echo "== hasil (akhir BoardConfig.mk):"; tail -9 "$F"
echo "SELESAI. Lanjut: git add -A && git commit -m 'versi OS dan patch level asli HP' && git push"
