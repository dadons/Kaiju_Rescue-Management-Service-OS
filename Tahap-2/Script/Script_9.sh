#!/bin/bash
# Vidia Fatimah
# Tugas: A3 - Pemilihan dan pemasangan paket rescue
# Paket: strace, htop, smartmontools, tcpdump
set -e
BR="${BR:-$HOME/kaiju/buildroot}"
cd "$BR"

# Aktifkan keempat paket (setara mencentang di make menuconfig > Target packages)
./utils/config --file .config --enable BR2_PACKAGE_STRACE
./utils/config --file .config --enable BR2_PACKAGE_HTOP
./utils/config --file .config --enable BR2_PACKAGE_SMARTMONTOOLS
./utils/config --file .config --enable BR2_PACKAGE_TCPDUMP
make olddefconfig

# Bukti untuk laporan: keempat paket harus bernilai =y
grep -E "^BR2_PACKAGE_(STRACE|HTOP|SMARTMONTOOLS|TCPDUMP)=y" .config

make

echo "Uji di QEMU (root):"
echo "  strace ls ; htop ; tcpdump -i eth0 ; smartctl -a /dev/vda"
echo "  ls /etc/init.d | grep smsd    # harus ada S50smsd"
