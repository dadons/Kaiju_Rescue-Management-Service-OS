# Kaiju Rescue & Management Service OS

Sistem operasi Linux bertema toolkit diagnostik dan pemulihan sistem (disk, data, dan jaringan), untuk teknisi, administrator sistem, dan mahasiswa yang mempelajari pemeliharaan Linux.

| | |
|---|---|
| **Mata kuliah** | Sistem Operasi |
| **Dosen** | Jeffry, S.Kom., M.T. |
| **Kelompok** | Kelompok 1 (Kaiju), 10 anggota |
| **Token** | `Kelompok1-IK25B-001` |

Proyek ini terdiri dari dua tahap:

| Tahap | Hasil | Panduan |
|---|---|---|
| 1 | Distro desktop berbasis Ubuntu 22.04.5, dibangun dengan Cubic | [tahap1/README.md](tahap1/README.md) |
| 2 | Linux minimal ARM64 dengan Buildroot dan modul kernel `top_mem` | [tahap2/README.md](tahap2/README.md) |

## Daftar Isi

- [Struktur Repositori](#struktur-repositori)
- [Tahap 1: Distro Kaiju](#tahap-1-distro-kaiju)
- [Tahap 2: Linux Minimal dengan Buildroot](#tahap-2-linux-minimal-dengan-buildroot)
- [Kendala dan Solusi](#kendala-dan-solusi)
- [Anggota dan Pembagian Tugas](#anggota-dan-pembagian-tugas)
- [Lisensi](#lisensi)

## Struktur Repositori

```text
.
├── README.md
├── tahap1/
│   ├── README.md
│   ├── packages.txt                    # daftar paket yang dipasang
│   ├── assets/                         # wallpaper.png dan logo.png
│   └── scripts/
│       ├── build-kaiju.sh              # menjalankan skrip 00-09 berurutan
│       ├── 00-persiapan.sh             # repo apt dan identitas distro
│       ├── 01-hapus-paket.sh
│       ├── 02-pasang-paket.sh
│       ├── 03-desktop.sh               # XFCE dan LightDM
│       ├── 04-wallpaper.sh             # desktop dan layar login
│       ├── 05-logo-boot.sh             # Plymouth
│       ├── 06-logo-menu.sh             # menu Whisker
│       ├── 07-konfigurasi-bawaan.sh    # bahasa, zona waktu, pengguna live
│       ├── 08-first-login.sh
│       └── 09-verifikasi.sh            # update-initramfs dan pengecekan
└── tahap2/                             # external tree Buildroot: KAIJU
    ├── README.md
    ├── external.desc, external.mk, Config.in
    ├── run.sh                          # menjalankan sistem di QEMU
    ├── configs/kaiju_defconfig
    ├── board/kaiju/
    │   ├── linux-fragment.config       # fitur kernel yang dimatikan
    │   ├── users.txt                   # pengguna non-root
    │   └── overlay/etc/init.d/S99kaiju # layanan boot
    └── package/top-mem/
        ├── Config.in, top-mem.mk
        └── src/                        # top_mem.c, test_top_mem.c, Makefile
```

---

## Tahap 1: Distro Kaiju

### Fitur

| Fitur | Keterangan |
|---|---|
| Distro induk | Ubuntu 22.04.5 Desktop (jammy), amd64 |
| Alat pembangun | [Cubic](https://github.com/PJ-Singh-001/Cubic) |
| Desktop | XFCE dengan LightDM |
| Branding | Nama distro, wallpaper desktop dan login, logo boot, logo menu Whisker |
| Bahasa | Bahasa Indonesia (`id_ID.UTF-8`) |
| Zona waktu | Asia/Makassar |
| First login | Membuat laporan disk dan RAM di `~/Kaiju/laporan-awal.txt` |

### Paket yang dipasang

| Kategori | Paket |
|---|---|
| Disk dan penyimpanan | `smartmontools`, `hdparm`, `nvme-cli`, `gparted`, `ncdu` |
| Pemulihan data | `testdisk`, `gddrescue`, `fsarchiver` |
| Filesystem dan volume | `ntfs-3g`, `mdadm`, `lvm2`, `cryptsetup` |
| Diagnostik sistem | `htop`, `strace`, `lsof`, `memtester` |
| Jaringan | `tcpdump`, `nmap` |

Selain 18 alat di atas, komponen desktop dan pendukungnya tercantum di [packages.txt](tahap1/packages.txt).

### Paket yang dihapus

`libreoffice*`, `thunderbird*`, `rhythmbox*`, `totem*`, `shotwell*`, `transmission*`, `cheese*`, `remmina*`, `yelp*`, `aisleriot`, `gnome-mahjongg`, `gnome-mines`, `gnome-sudoku`, `deja-dup`, `simple-scan`

Alasannya: tidak relevan dengan tema diagnostik dan pemulihan, serta menghemat ukuran ISO.

### Membangun ulang ISO

Prasyarat: Ubuntu dengan Cubic terpasang, ISO Ubuntu 22.04.5 Desktop amd64, dan koneksi internet.

1. Clone repositori:

   ```bash
   git clone https://github.com/dadons/Kaiju_Rescue-Management-Service-OS.git
   ```

2. Buka Cubic, buat proyek baru, lalu pilih ISO Ubuntu.
3. Isi halaman Project:

   | Kolom | Isi |
   |---|---|
   | Custom Disk Name | `Kaiju 1.0` |
   | Filename | `kaiju-1.0-amd64.iso` |
   | Volume Label | `Kaiju 1.0` |

4. Di terminal Cubic, salin folder `tahap1/` dengan tombol **Copy**, lalu jalankan:

   ```bash
   bash tahap1/scripts/build-kaiju.sh
   ```

5. Di halaman snap, hapus Snap Store. Biarkan halaman Packages apa adanya.
6. Pilih kernel dan kompresi, lalu klik **Generate**.

### Hasil ISO

| Item | Nilai |
|---|---|
| Berkas | `kaiju-1.0-amd64.iso` |
| Ukuran | 4,5 GB |
| SHA256 | `73eab97e1d2b44e29931084f11541ecf1602f9067e71fe44a683f0329fcb182b` |
| Unduhan | [Google Drive](https://drive.google.com/drive/folders/1AsPlTzvWo855nE58H5B-9OSquB0XcDYt?usp=drive_link) |

Periksa keutuhan berkas dengan `sha256sum kaiju-1.0-amd64.iso`.

### Pengujian di VirtualBox

ISO berhasil boot sebagai live system, diinstal sampai selesai, dan boot dari disk.

| Parameter | Nilai |
|---|---|
| RAM / CPU | 4096 MB / 2 prosesor |
| Disk virtual | 25 GB (VDI) |
| Memori video | 128 MB (VMSVGA) |
| Jaringan | NAT |

---

## Tahap 2: Linux Minimal dengan Buildroot

Tema Tahap 1 dilanjutkan dalam bentuk paling ringan, tanpa desktop. Seluruh kustomisasi disimpan di external tree `KAIJU`, sehingga pohon Buildroot tidak diubah.

### Fitur

| Fitur | Keterangan |
|---|---|
| Alat pembangun | [Buildroot](https://buildroot.org/) 2026.02 |
| Target | QEMU `virt`, ARM64 |
| Kernel | Linux 6.18.7 |
| Root filesystem | BusyBox (ext4) dengan BusyBox init |
| Paket rescue | `smartmontools`, `htop`, `strace`, `tcpdump` |
| Hostname | `kaiju` |
| Banner login | `Selamat datang di Kaiju Rescue - Kelompok1-IK25B-001` |
| Layanan boot | `S99kaiju`: menulis `/tmp/kaiju-boot.log` dan memuat `top_mem` |
| Modul kernel | `top_mem`: menampilkan proses dengan memori terbesar di `/proc/top_mem` |
| Program uji | `test_top_mem` |

### Membangun dan menjalankan

Jalankan sebagai pengguna biasa, bukan root. Sediakan ruang disk lebih dari 24 GB.

```bash
sudo apt install build-essential git wget flex bison libncurses-dev qemu-system-arm

git clone https://github.com/dadons/Kaiju_Rescue-Management-Service-OS.git kaiju
cd kaiju
wget https://buildroot.org/downloads/buildroot-2026.02.tar.gz
mkdir buildroot && tar xf buildroot-2026.02.tar.gz -C buildroot --strip-components=1

cd buildroot
make BR2_EXTERNAL=../tahap2 kaiju_defconfig
make

cd .. && tahap2/run.sh
```

Hasil build ada di `buildroot/output/images/`. Keluar dari QEMU dengan `Ctrl+A` lalu `X`.

| Pengguna | Password |
|---|---|
| `root` | tanpa password |
| `kaiju` | `kaiju` |

> Kredensial ini hanya untuk pengujian di QEMU.

### Menguji modul `top_mem`

Jalankan sebagai root di dalam QEMU:

```bash
cat /tmp/kaiju-boot.log   # token dari layanan S99kaiju
test_top_mem              # harus menampilkan LULUS
rmmod top_mem
ls /proc/top_mem          # No such file or directory
modprobe top_mem
dmesg | grep top_mem
```

Contoh keluaran `test_top_mem`:

```text
[Kelompok1-IK25B-001] 5 proses dengan memori terbesar
1. PID 109  sh               1812 KB
2. PID 55   syslogd          1808 KB
3. PID 106  crond            1724 KB
4. PID 1    init             1576 KB
5. PID 59   klogd            1568 KB
LULUS: token Kelompok1-IK25B-001 muncul
```

Jumlah proses dapat diubah saat modul dimuat, misalnya `modprobe top_mem topn=10`. Pengguna `kaiju` tidak diizinkan menjalankan `rmmod top_mem` (`Operation not permitted`).

### Pengurangan kernel

Fitur berikut dimatikan lewat [linux-fragment.config](tahap2/board/kaiju/linux-fragment.config) karena tidak dipakai di QEMU tanpa layar:

| Opsi kernel | Fitur |
|---|---|
| `CONFIG_DRM` | Grafis |
| `CONFIG_SOUND` | Suara |
| `CONFIG_USB_SUPPORT` | USB |
| `CONFIG_WIRELESS`, `CONFIG_CFG80211` | Wi-Fi |
| `CONFIG_BT` | Bluetooth |

| Konfigurasi | Ukuran `Image` |
|---|---|
| Bawaan | 13.236.736 byte |
| Setelah dikurangi | 12.440.064 byte |
| **Selisih** | **796.672 byte (6,0% lebih kecil)** |

### Hasil pengukuran

| Metrik | Nilai |
|---|---|
| Ukuran rootfs | 13 MB |
| RAM saat idle | 12 MB dari 489 MB |
| Port terbuka | 0 |
| Waktu boot | 6 detik |

---

## Kendala dan Solusi

| Tahap | Kendala | Solusi |
|---|---|---|
| 1 | LightDM tidak aktif saat boot | Aktifkan lewat symlink `display-manager.service` |
| 2 | `smartmontools` tidak ikut terpasang | Aktifkan dukungan C++ pada toolchain (`BR2_TOOLCHAIN_BUILDROOT_CXX=y`) |
| 2 | `Config.in: no such file` | Samakan huruf besar/kecil nama berkas: `Config.in` |
| 2 | `missing separator` pada `top-mem.mk` | Gunakan tab, bukan spasi, di awal baris perintah |
| 2 | `No space left on device` | Perbesar disk virtual dan partisi |
| 2 | Galat `mkusers` | Pisahkan kolom GID dan password di `users.txt` |
| 2 | `make linux-menuconfig` gagal | Perbesar terminal, pasang `flex` dan `bison` |

## Anggota dan Pembagian Tugas

| No | Nama | NIM | Tahap 1 | Tahap 2 |
|---|---|---|---|---|
| 1 | Reva Nurul Syahlita Kamal Miftah | 251011088 | `00-persiapan.sh` | External tree |
| 2 | Siti Nurzas Lina | 251011142 | `01-hapus-paket.sh` | `linux-fragment.config` |
| 3 | Farel Dava Prasetya | 251011111 | `packages.txt`, `02-pasang-paket.sh` | Paket `top-mem` |
| 4 | Rieva Tri Putra Adi Rangga | 251011112 | `03-desktop.sh` | `users.txt` |
| 5 | Andi Munajat | 251011137 | `04-wallpaper.sh` | `S99kaiju` |
| 6 | Dirham Dwi Yulianto Fereira | 251011081 | `05-logo-boot.sh` | README, laporan |
| 7 | Vidia Fatimah | 251011056 | `06-logo-menu.sh`, `09-verifikasi.sh` | `kaiju_defconfig` |
| 8 | Achmad Jayadi | 251011003 | `07-konfigurasi-bawaan.sh` | `test_top_mem.c` |
| 9 | A Astri Cindy Manchetti | 251011101 | `08-first-login.sh` | `run.sh`, pengukuran |
| 10 | Muhammad Idris | 251011091 | `build-kaiju.sh`, build ISO | `top_mem.c` |

<a href="https://github.com/dadons/Kaiju_Rescue-Management-Service-OS/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=dadons/Kaiju_Rescue-Management-Service-OS" />
</a>

## Lisensi

Proyek ini dibuat untuk pembelajaran mata kuliah Sistem Operasi. Paket-paket yang disertakan mengikuti lisensi masing-masing.
