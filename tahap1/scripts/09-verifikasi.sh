#!/bin/bash
set -e
update-initramfs -u -k all
apt-get clean
rm -rf /var/lib/apt/lists/*
for p in $(sed 's/#.*//' /root/packages.txt | xargs); do
  dpkg -s "$p" &>/dev/null && echo "[ADA]   $p" || echo "[BELUM] $p"
done
grep PRETTY_NAME /etc/os-release
cat /etc/timezone /etc/default/locale
ls -lh /usr/share/backgrounds/wallpaper.png /usr/share/pixmaps/kaiju-logo.png /etc/casper.conf
