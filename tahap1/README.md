# Tahap 1 — Distro Kaiju (Cubic, Ubuntu 22.04)

## Membangun ulang ISO
1. Buka Cubic, proyek baru, pilih ISO Ubuntu 22.04.5 Desktop amd64.
2. Project: Disk Name `Kaiju 1.0`, Filename `kaiju-1.0-amd64.iso`, Volume Label `Kaiju 1.0`.
3. Di terminal Cubic klik Copy, masukkan folder `tahap1/`, lalu jalankan:
   `bash tahap1/scripts/build-kaiju.sh`
4. Halaman snap: hapus Snap Store. Halaman Packages: biarkan. Pilih kompresi, lalu Generate.

## Hasil
| Item | Nilai |
|------|-------|
| Ukuran ISO | _4.5Gb_ |
| SHA256 | 73eab97e1d2b44e29931084f11541ecf1602f9067e71fe44a683f0329fcb182b |
| Tautan unduh | [ISO](https://drive.google.com/drive/folders/1AsPlTzvWo855nE58H5B-9OSquB0XcDYt?usp=drive_link) |
| Uji VirtualBox | live boot, install, boot dari disk |
