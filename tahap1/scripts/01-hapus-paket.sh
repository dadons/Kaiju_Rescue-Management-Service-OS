#!/bin/bash
set -e
# Alasan: kantor, email, musik, video, foto, webcam, torrent, remote desktop,
# bantuan, backup GNOME, pemindai, dan game tidak relevan dengan tema rescue
# snap-store dihapus lewat halaman snap Cubic (tidak dipakai di XFCE)
export DEBIAN_FRONTEND=noninteractive
apt-get purge -y 'libreoffice*' 'thunderbird*' 'rhythmbox*' 'totem*' 'shotwell*' \
  'transmission*' 'cheese*' 'remmina*' 'yelp*' aisleriot gnome-mahjongg \
  gnome-mines gnome-sudoku deja-dup simple-scan || true
