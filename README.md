# Kaiju Rescue & Management Service OS

Proyek Sistem Operasi - Kelompok 1 (topik: distro diagnostik/rescue)
Dosen: Jeffry, S.Kom., M.T. - Token kelompok: Kelompok1-IK25B-001

| Tahap | Isi | Panduan |
|---|---|---|
| 1 | Distro Kaiju: Ubuntu 22.04.5 + Cubic, XFCE + LightDM, 18 alat rescue | tahap1/README.md |
| 2 | Buildroot 2026.02, QEMU ARM64, BusyBox init, modul /proc/top_mem | tahap2/README.md |

## Struktur

    tahap1/  packages.txt, assets/ (wallpaper, logo), scripts/00-09 + build-kaiju.sh
    tahap2/  external tree KAIJU: configs/, board/kaiju/, package/top-mem/, run.sh

## Anggota

| No | Nama | NIM | Tahap 1 | Tahap 2 |
|---|---|---|---|---|
| 1 | Reva Nurul Syahlita Kamal Miftah | 251011088 | 00-persiapan.sh | external tree |
| 2 | Siti Nurzas Lina | 251011142 | 01-hapus-paket.sh | linux-fragment.config |
| 3 | Farel Dava Prasetya | 251011111 | packages.txt, 02-pasang-paket.sh | paket top-mem |
| 4 | Rieva Tri Putra Adi Rangga | 251011112 | 03-desktop.sh | users.txt |
| 5 | Andi Munajat | 251011137 | 04-wallpaper.sh | S99kaiju |
| 6 | Dirham Dwi Yulianto Fereira | 251011081 | 05-logo-boot.sh | README, laporan |
| 7 | Vidia Fatimah | 251011056 | 06-logo-menu.sh, 09-verifikasi.sh | kaiju_defconfig |
| 8 | Achmad Jayadi | 251011003 | 07-konfigurasi-bawaan.sh | test_top_mem.c |
| 9 | A Astri Cindy Manchetti | 251011101 | 08-first-login.sh | run.sh, pengukuran |
| 10 | Muhammad Idris | 251011091 | build-kaiju.sh, build ISO | top_mem.c |

Penggunaan alat bantu AI dideklarasikan di laporan.
