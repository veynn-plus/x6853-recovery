DEVICE_PATH := device/infinix/X6853

# Turunan dari mt6789-common
include device/transsion/mt6789-common/BoardConfigCommon.mk

TARGET_OTA_ASSERT_DEVICE := X6853,Infinix-X6853

TW_DEVICE_VERSION := X6853_XOS16_v0

# Layar (diukur dari HP: lcd-backlight, max 5119)
override TW_DEFAULT_BRIGHTNESS := 2047
override TW_MAX_BRIGHTNESS := 5119
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness

# Modul kernel dimuat oleh init + rc (lihat init.recovery.mt6789.rc),
# bukan oleh TWRP. Kalau touch/layar bermasalah, coba ubah ke true.
override TW_LOAD_VENDOR_BOOT_MODULES := false

# Catatan tes dekripsi:
#  - common memakai PLATFORM_SECURITY_PATCH := 2099-12-31 (hack).
#  - Kalau PIN gagal, coba ganti ke nilai asli HP: 2026-10-05
#    (ubah di sini dengan 'override' lalu build ulang).
