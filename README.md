# TWRP X6853 (XOS 16) - tree v0, BELUM PERNAH DIBUILD

Tree ini turunan dari tree rama982 (cabang fox_12.1-tranos15) yang disesuaikan untuk
Infinix Note 40 X6853 XOS 16: stack TEE (Trustonic) XOS 16, driver touch, UFS.

Langkah:
1. bash prepare_blobs.sh ~/rec      (menyalin blob dari HP/PC ke device-tree)
2. Buat repo GitHub PRIVAT, push isi folder ini
3. Tab Actions -> "Build TWRP X6853" -> Run workflow (sekitar 1,5-4 jam)
4. Unduh artifact x6853-twrp-output, kirim ke Claude untuk disambung ke vendor_boot_b stock

Belum ada yang di-flash. Jangan flash apa pun dari hasil build ini langsung;
hasilnya dulu disambung ke vendor_boot_b stock lewat pipeline yang sudah diverifikasi.
