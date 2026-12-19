#!/bin/bash
# Build ulang Kaiju sekaligus di terminal Cubic:  bash tahap1/scripts/build-kaiju.sh
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
cp "$HERE/../packages.txt" "$HERE/../assets/wallpaper.png" "$HERE/../assets/logo.png" /root/
for s in 00-persiapan 01-hapus-paket 02-pasang-paket 03-desktop 04-wallpaper \
         05-logo-boot 06-logo-menu 07-konfigurasi-bawaan 08-first-login 09-verifikasi; do
  echo ">>> $s"
  bash "$HERE/$s.sh"
done
