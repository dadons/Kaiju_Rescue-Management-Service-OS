#!/bin/sh
# Jalankan Kaiju di QEMU ARM64. Keluar: Ctrl+A lalu X
IMG=${1:-$(cd "$(dirname "$0")/.." && pwd)/buildroot/output/images}
exec qemu-system-aarch64 -M virt -cpu cortex-a53 -m 512 -nographic \
  -kernel "$IMG/Image" -append "rootwait root=/dev/vda console=ttyAMA0" \
  -drive file="$IMG/rootfs.ext4",if=none,format=raw,id=hd0 -device virtio-blk-device,drive=hd0 \
  -netdev user,id=eth0 -device virtio-net-device,netdev=eth0
