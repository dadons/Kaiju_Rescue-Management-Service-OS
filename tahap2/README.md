# Tahap 2 - Kaiju Rescue (Buildroot, QEMU ARM64)

Linux minimal dari Buildroot 2026.02 untuk QEMU ARM64, BusyBox init, paket rescue,
dan modul kernel top_mem (B1: /proc N proses dengan memori terbesar).
Token kelompok: Kelompok1-IK25B-001

## Build dari nol (bukan root)

    git clone https://github.com/dadons/Kaiju_Rescue-Management-Service-OS.git kaiju
    cd kaiju
    wget https://buildroot.org/downloads/buildroot-2026.02.tar.gz
    mkdir buildroot && tar xf buildroot-2026.02.tar.gz -C buildroot --strip-components=1
    cd buildroot
    make BR2_EXTERNAL=../tahap2 kaiju_defconfig
    make -j2
    cd .. && tahap2/run.sh

Login root (tanpa password) atau kaiju (password kaiju). Keluar QEMU: Ctrl+A lalu X.

## Pengujian

    cat /etc/issue; cat /tmp/kaiju-boot.log; test_top_mem
    rmmod top_mem; ls /proc/top_mem; modprobe top_mem; dmesg | grep top_mem

Hasil:

    Selamat datang di Kaiju Rescue - Kelompok1-IK25B-001
    Kaiju: layanan boot aktif - Kelompok1-IK25B-001
    [Kelompok1-IK25B-001] 5 proses dengan memori terbesar
    1. PID 109  sh               1812 KB
    2. PID 55   syslogd          1808 KB
    3. PID 106  crond            1724 KB
    4. PID 1    init             1576 KB
    5. PID 59   klogd            1568 KB
    LULUS: token Kelompok1-IK25B-001 muncul
    top_mem: dicabut
    ls: /proc/top_mem: No such file or directory
    top_mem: dimuat, token Kelompok1-IK25B-001

## Kernel yang dikurangi

Dimatikan lewat board/kaiju/linux-fragment.config: SOUND, DRM, USB, WIRELESS, CFG80211, BT
(QEMU tanpa layar, suara, USB, Wi-Fi, dan Bluetooth).

| Konfigurasi | Ukuran Image |
|---|---|
| Bawaan | 13236736 byte |
| Dikurangi | 12440064 byte |

## Hasil pengukuran

| Metrik | Nilai |
|---|---|
| Init | BusyBox init |
| Paket | strace, htop, smartmontools, tcpdump, top-mem |
| Ukuran rootfs.ext4 | 13M |
| RAM idle | 12 MB dari 489 MB |
| Port terbuka | 0 |
| Waktu boot | 6 detik |
