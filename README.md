#  Kaiju Rescue & Management Service OS

Distro Linux kustom berbasis **Ubuntu 22.04** dengan desktop **XFCE** dan **LightDM**, bertema toolkit diagnostik dan pemulihan sistem (disk, data, dan jaringan).

> Proyek kelompok mata kuliah **Sistem Operasi (SO)**
> Dosen: **jeffry, S.Kom., M.T** · Kelompok Kaiju (10 anggota) · **Tahap 1 (minggu 1–2)**

---

##  Tentang Proyek

Kaiju disiapkan sebagai toolkit untuk:

- memeriksa kesehatan disk,
- memulihkan data,
- memantau sistem, dan
- menganalisis jaringan.

Pengguna sasarannya adalah teknisi, administrator sistem, dan mahasiswa yang mempelajari pemeliharaan sistem Linux.

Seluruh perubahan dilakukan lewat **skrip shell** dan **satu berkas daftar paket**, sehingga ISO dapat dibangun ulang dengan hasil yang konsisten.

##  Fitur Utama

| Fitur | Keterangan |
|-------|------------|
| Distro induk | Ubuntu 22.04 Desktop (jammy), amd64 |
| Alat pembangun | [Cubic](https://github.com/PJ-Singh-001/Cubic) (Custom Ubuntu ISO Creator) |
| Desktop | XFCE (ringan) dengan LightDM sebagai layar login |
| Branding | Wallpaper desktop & login, logo boot (Plymouth), logo menu Whisker |
| Paket dihapus | 13 entri paket yang tidak relevan |
| Paket dipasang | 24 entri (18 alat toolkit + 6 komponen desktop) |
| Bahasa | Bahasa Indonesia (`LANG=id_ID.UTF-8`) |
| Zona waktu | `Asia/Makassar` |
| First login | Skrip otomatis yang membuat laporan awal disk dan RAM |

##  Alat yang Disertakan

| Kategori | Paket |
|----------|-------|
| Disk dan penyimpanan | `smartmontools`, `hdparm`, `nvme-cli`, `gparted`, `ncdu` |
| Pemulihan data | `testdisk`, `gddrescue`, `fsarchiver` |
| Filesystem dan volume | `ntfs-3g`, `mdadm`, `lvm2`, `cryptsetup` |
| Diagnostik sistem | `htop`, `strace`, `lsof`, `memtester` |
| Jaringan | `tcpdump`, `nmap` |
| Desktop dan dukungan | `xfce4`, `xfce4-goodies`, `lightdm`, `lightdm-gtk-greeter`, `zenity`, `language-pack-id` |

##  Paket yang Dihapus

`libreoffice*`, `thunderbird*`, `rhythmbox*`, `transmission-*`, `remmina*`, `aisleriot`, `gnome-mahjongg`, `gnome-mines`, `gnome-sudoku`, `cheese*`, `shotwell*`, `totem*`, `simple-scan`

Alasannya: tidak relevan dengan tema toolkit pemulihan dan diagnostik, serta menghemat ukuran ISO.

##  Struktur Repositori

```
Kaiju_Rescue-Management-Service-OS/
├── README.md
└── Tahap-1/
    ├── packages.txt                  # daftar paket yang dipasang
    ├── assets/
    │   ├── wallpaper.png             # wallpaper desktop dan layar login
    │   └── logo.png                  # logo boot dan menu Whisker
    └── Script/
        ├── 01-persiapan-paket.sh     # hook zsys, repo universe, hapus & pasang paket
        ├── 02-desktop.sh             # XFCE dan LightDM sebagai login utama
        ├── 03-branding.sh            # wallpaper, logo boot, logo menu
        ├── 04-konfigurasi-bawaan.sh  # bahasa, zona waktu, pengguna awal, first login
        └── 05-verifikasi.sh          # pengecekan hasil dan update-initramfs
```

> Sesuaikan struktur di atas dengan isi folder sebenarnya di repositori.

##  Cara Membangun Ulang ISO

### Prasyarat

- Komputer/VM dengan Ubuntu dan [Cubic](https://github.com/PJ-Singh-001/Cubic) terpasang
- ISO **Ubuntu 22.04 Desktop (amd64)** asli
- Koneksi internet (untuk `apt` di dalam chroot Cubic)

### Langkah-langkah

1. **Clone repositori**
   ```bash
   git clone https://github.com/dadons/Kaiju_Rescue-Management-Service-OS.git
   cd Kaiju_Rescue-Management-Service-OS
   ```

2. **Buka Cubic**, pilih folder proyek baru, lalu pilih ISO Ubuntu 22.04 Desktop asli.

3. **Isi halaman Project:**
   - Custom Disk Name: `Kaiju 1.0`
   - Filename: `kaiju-1.0-amd64.iso`
   - Volume Label: `Kaiju 1.0`

4. **Salin folder `Tahap-1/` ke terminal Cubic** (tombol *Copy*), lalu salin aset ke `/root`:
   ```bash
   cp Tahap-1/assets/wallpaper.png /root/wallpaper.png
   cp Tahap-1/assets/logo.png /root/logo.png
   ```

5. **Jalankan skrip secara berurutan** di terminal Cubic:
   ```bash
   cd Tahap-1/Script
   chmod +x *.sh
   ./01-persiapan-paket.sh
   ./02-desktop.sh
   ./03-branding.sh
   ./04-konfigurasi-bawaan.sh
   ./05-verifikasi.sh
   ```
   `05-verifikasi.sh` menjalankan `update-initramfs -u -k all` satu kali di akhir agar logo boot ikut masuk ke image.

6. Klik **Next** sampai halaman *Packages*, biarkan centang bawaan Cubic.

7. Pilih kernel dan kompresi, lalu klik **Generate**. ISO tersimpan di folder proyek Cubic.

### Verifikasi hasil

```bash
ls -lh kaiju-1.0-amd64.iso
sha256sum kaiju-1.0-amd64.iso
```

## Informasi ISO

| Item | Nilai |
|------|-------|
| Nama berkas | `kaiju-1.0-amd64.iso` |
| Ukuran | _isi dari `ls -lh`_ |
| Kompresi | _gzip / xz_ |
| Tanggal build | 20 November 2026 |
| SHA256 | _isi hasil `sha256sum`_ |

##  Pengujian di Mesin Virtual

ISO diuji di **VirtualBox** sampai berhasil boot live system, diinstal sampai selesai, dan boot dari disk.

| Parameter | Nilai |
|-----------|-------|
| Nama VM | KJL |
| RAM | 4096 MB |
| CPU | 2 prosesor |
| Disk virtual | 25 GB (`KJL.vdi`, format VDI) |
| Memori video | 128 MB (VMSVGA) |
| Jaringan | NAT |
| Akselerasi | Nested Paging, KVM Paravirtualization |


##  Anggota Kelompok

| No | Nama | NIM | Paket Kerja |
|----|------|-----|-------------|
| 1 | Reva Nurul Syahlita Kamal Miftah | 251011088 | Pemilihan distro induk dan alat pembangun |
| 2 | Siti Nurzas Lina | 251011142 | Penghapusan paket dan pencatatan alasan |
| 3 | Farel Dava Prasetya | 251011111 | Pemilihan dan pemasangan paket toolkit |
| 4 | Rieva Tri Putra Adi Rangga | 251011112 | Desktop XFCE dan LightDM |
| 5 | Andi Munajat | 251011137 | Wallpaper desktop dan layar login |
| 6 | Dirham Dwi Yulianto Fereira | 251011081 | Logo layar boot (Plymouth) |
| 7 | Vidia Fatimah | 251011056 | Logo menu Whisker dan verifikasi hasil |
| 8 | Achmad Jayadi | 251011003 | Konfigurasi bahasa, zona waktu, dan pengguna awal |
| 9 | A Astri Cindy Manchetti | 251011101 | Skrip first login |
| 10 | Muhammad Idris | 251011091 | Build ISO, pengujian VM, dan pengelolaan repositori |

<a href="https://github.com/dadons/Kaiju_Rescue-Management-Service-OS/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=dadons/Kaiju_Rescue-Management-Service-OS" />
</a>

##  Status Tahap 1

- ✅ Pilih distro induk (Ubuntu) dan alat pembangun (Cubic)
- ✅ Hapus paket tidak perlu dan pasang minimal 10 paket relevan
- ✅ Desktop ringan, wallpaper, logo, dan nama distro (branding)
- ✅ Konfigurasi bawaan: bahasa, zona waktu, pengguna awal, skrip first login
- ✅ Hasilkan ISO dan uji di VM (instalasi dan boot dari disk)
- ✅ Simpan konfigurasi dan skrip di repositori


Tentang Tahap 2
Komponen	Nilai
Alat pembangun	Buildroot 2026.02 (external tree bernama KAIJU)
Kernel	Linux 6.18.7 (aarch64)
Target	QEMU virt, ARM64 (qemu-system-aarch64)
Root filesystem	BusyBox (ext4)
Init	BusyBox init (systemd tidak dipakai)
Hostname	kaiju-rescue
Pengguna non-root	kaiju (password awal kaiju)
Token kelompok	Kelompok1-IK25B-001
Host build	Ubuntu pada VirtualBox (bukan root)

Seluruh kustomisasi disimpan di luar pohon Buildroot lewat mekanisme external tree, sehingga folder buildroot/ tidak diubah dan tidak ikut masuk repositori (buildroot/ ada di .gitignore).

Fitur Utama
Fitur	Keterangan
Defconfig kelompok	configs/kaiju_defconfig, dibuat dari qemu_aarch64_virt_defconfig
Kernel dikurangi	DRM/Frame buffer, USB, dan Network File Systems dimatikan; Image turun 5,0 %
Paket rescue	strace, htop, smartmontools (layanan S50smsd), tcpdump
Banner login	Selamat datang di Kaiju Rescue - Kelompok1-IK25B-001
Layanan boot	S99kaiju menulis /tmp/kaiju-boot.log dan memuat modul top_mem
Modul kernel	top_mem membuat /proc/top_mem, dibangun sebagai paket Buildroot
Program uji	test_top_mem.sh memeriksa /proc/top_mem dan token
Skrip jalan	run.sh menjalankan sistem di QEMU dengan satu perintah
Paket yang Disertakan
Paket	Fungsi di sistem rescue
strace	Melacak system call program yang bermasalah
htop	Memantau proses dan pemakaian memori
smartmontools	Memeriksa kesehatan disk (SMART)
tcpdump	Menangkap dan menganalisis paket jaringan
top-mem	Modul kernel kelompok (/proc/top_mem)

Keempat paket rescue sejalan dengan toolkit Tahap 1, tetapi tanpa desktop.

Konfigurasi Kernel

Fitur yang dimatikan lewat make linux-menuconfig:

Fitur	Alasan
CONFIG_DRM, CONFIG_FB	QEMU dijalankan tanpa layar (-nographic), konsol lewat serial
CONFIG_USB_SUPPORT	Tidak ada perangkat USB pada target QEMU
CONFIG_NETWORK_FILESYSTEMS	Tidak ada mount jaringan, rootfs berupa ext4 lokal

Fitur yang wajib tetap aktif: virtio (blk dan net), PCI, ext4, devtmpfs, pseudo filesystem (/proc, /sys, tmpfs), konsol serial PL011, dan CONFIG_MODULES.

Konfigurasi	Ukuran Image (byte)	Ukuran
Bawaan (qemu_aarch64_virt_defconfig)	13.236.736	sekitar 12,62 MiB
Setelah dikurangi	12.571.136	sekitar 11,99 MiB
Selisih	665.600	5,0 % lebih kecil
Struktur Repositori Tahap 2
Kaiju_Rescue-Management-Service-OS/
├── README.md
├── .gitignore                        # mengabaikan buildroot/ dan *.tar.gz
├── Tahap-1/
└── Tahap-2/
    ├── external.desc                 # nama external tree: KAIJU
    ├── external.mk
    ├── Config.in
    ├── run.sh                        # menjalankan sistem di QEMU
    ├── configs/
    │   └── kaiju_defconfig           # defconfig kelompok
    ├── board/kaiju/
    │   ├── users.txt                 # tabel pengguna (user kaiju)
    │   └── overlay/
    │       ├── etc/init.d/S99kaiju   # layanan boot
    │       └── usr/bin/test_top_mem.sh
    └── package/top-mem/
        ├── Config.in
        ├── top-mem.mk
        └── src/
            ├── Makefile
            └── top_mem.c             # modul kernel

Pada panduan di bawah, folder Tahap-2/ disebut tahap2/. Sesuaikan dengan nama folder sebenarnya setelah clone.

Cara Membangun dari Nol
Prasyarat
Ubuntu (VM atau fisik), bukan pengguna root
Paket build dasar: build-essential, git, wget, flex, bison, libncurses-dev, qemu-system-arm
Ruang disk lega (disarankan lebih dari 24 GB) dan koneksi internet
Langkah-langkah
Clone repositori
bash
git clone https://github.com/dadons/Kaiju_Rescue-Management-Service-OS.git
cd Kaiju_Rescue-Management-Service-OS
Unduh Buildroot 2026.02 (samakan dengan versi yang ditetapkan dosen) dan ekstrak sebagai buildroot/ di sebelah folder tahap 2:
bash
wget https://buildroot.org/downloads/buildroot-2026.02.tar.gz
tar xf buildroot-2026.02.tar.gz
mv buildroot-2026.02 buildroot
Muat defconfig kelompok
bash
cd buildroot
make BR2_EXTERNAL=../Tahap-2 kaiju_defconfig
Bangun sistem (membutuhkan waktu cukup lama)
bash
make

Hasil build ada di buildroot/output/images/ (Image, rootfs.ext4, start-qemu.sh).

Jalankan di QEMU
bash
../Tahap-2/run.sh

Keluar dari QEMU dengan Ctrl+A lalu X.

Menyimpan perubahan konfigurasi
bash
make menuconfig
make savedefconfig BR2_DEFCONFIG=$HOME/kaiju/tahap2/configs/kaiju_defconfig

Bangun ulang modul setelah mengubah top_mem.c:

bash
make top-mem-dirclean && make
Cara Uji

Login sebagai kaiju / kaiju (atau root untuk uji load/unload), lalu:

sh
hostname                  # kaiju-rescue
cat /etc/issue            # banner bertoken
id kaiju                  # pengguna non-root
cat /tmp/kaiju-boot.log   # token dari layanan S99kaiju
test_top_mem.sh           # harus menampilkan LULUS

Uji load dan unload modul (sebagai root):

sh
rmmod top_mem
ls /proc/top_mem          # No such file or directory
modprobe top_mem
cat /proc/top_mem         # daftar proses tampil kembali
dmesg | grep top_mem      # top_mem: dimuat (Kelompok1-IK25B-001)

Contoh keluaran /proc/top_mem:

# Kelompok1-IK25B-001
1. pid=118 nama=sh rss=1880 KB
2. pid=114 nama=smsd rss=1672 KB
3. pid=122 nama=test_top_mem.sh rss=1640 KB
4. pid=107 nama=crond rss=1576 KB
5. pid=1 nama=init rss=1560 KB

Percobaan rmmod top_mem sebagai user kaiju ditolak (Operation not permitted), sesuai harapan.

Hasil Pengukuran
Metrik	Nilai
Ukuran kernel (Image)	12.571.136 byte (12,0 MiB)
Ukuran image rootfs	62.914.560 byte (60 MiB); terpakai 8,6 MB dari 51,1 MB
RAM saat idle	12 MB terpakai dari 113 MB
Jumlah paket di target	17
Port terbuka	0 (netstat -tuln kosong)
Waktu boot	isi, rata-rata 3 kali pengukuran
Jaringan	eth0 mendapat 10.0.2.15 lewat udhcpc; ping 10.0.2.2 3/3 diterima (rata-rata 2,849 ms)

Urutan layanan boot: S01seedrng, S01syslogd, S02klogd, S02sysctl, S11modules, S40network, S50crond, S50smsd, S99kaiju.

Pembagian Tugas Tahap 2
No	Nama	NIM	Paket Kerja
1	Reva Nurul Syahlita Kamal Miftah	251011088	Persiapan Buildroot, external tree KAIJU, defconfig dan savedefconfig (A1)
2	Siti Nurzas Lina	251011142	Konfigurasi kernel dan perbandingan ukuran Image (A2)
3	Vidia Fatimah	251011056	Pemilihan dan pemasangan paket rescue (A3)
4	Rieva Tri Putra Adi Rangga	251011112	Hostname, banner bertoken, dan pengguna non-root (A4)
5	Andi Munajat	251011137	Layanan boot S99kaiju dan rootfs overlay (A4)
6	Muhammad Idris	251011091	Modul kernel top_mem.c (B1)
7	Farel Dava Prasetya	251011111	Paket Buildroot top-mem dan integrasi ke build (B1)
8	Achmad Jayadi	251011003	Program uji test_top_mem.sh dan pengujian load/unload (B1)
9	A Astri Cindy Manchetti	251011101	run.sh, pengujian di QEMU, dan pengukuran sistem (A5)
10	Dirham Dwi Yulianto Fereira	251011081	Repositori Git, README, build ulang dari repositori bersih, dan laporan

Kendala dan Solusi Singkat
Kendala	Solusi
Config.in: no such file	Nama berkas harus Config.in (Linux membedakan huruf besar/kecil)
missing separator pada top-mem.mk	Tulis ulang berkas dengan benar (tab dan = yang tepat)
No space left on device	Perbesar disk virtual dan partisi
Galat mkusers	Pisahkan kolom GID dan password di users.txt
make linux-menuconfig gagal	Perbesar terminal dan pasang flex dan bison

Status Tahap 2
✅ A1: Defconfig QEMU bawaan dan defconfig kelompok (kaiju_defconfig)
✅ A2: Konfigurasi kernel dan perbandingan ukuran (Image turun 5,0 %)
✅ A3: BusyBox, BusyBox init, dan minimal 3 paket (4 paket rescue)
✅ A4: Hostname, banner bertoken, pengguna non-root, layanan boot
✅ A5: Skrip run.sh
✅ B1: Modul kernel /proc/top_mem, load/unload, dan program uji

Laporan lengkap: Laporan_Tahap2_Kaiju.pdf.

## 📄 Lisensi

Proyek ini dibuat untuk keperluan pembelajaran mata kuliah Sistem Operasi. Paket-paket yang disertakan mengikuti lisensi masing-masing.
