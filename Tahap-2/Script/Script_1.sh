mkdir -p "$KAIJU" "$BR"
mkdir -p "$T/configs" "$T/package/top-mem/src" "$T/board/kaiju/overlay/etc/init.d" "$T/board/kaiju/overlay/usr/bin"
cd "$KAIJU"
wget -N "https://buildroot.org/downloads/buildroot-$VER.tar.gz"
tar xf "buildroot-$VER.tar.gz" -C "$BR" --strip-components=1

cat > "$T/external.desc" <<'EOF'
name: KAIJU
desc: Kaiju Rescue Kelompok 1
EOF
cat > "$T/external.mk" <<'EOF'
include $(sort $(wildcard $(BR2_EXTERNAL_KAIJU_PATH)/package/*/*.mk))
EOF
cat > "$T/Config.in" <<'EOF'
source "$BR2_EXTERNAL_KAIJU_PATH/package/top-mem/Config.in"
EOF

cd "$BR"
make BR2_EXTERNAL="$T" qemu_aarch64_virt_defconfig

# 04 Rieva: hostname, banner, users table
./utils/config --file .config --set-str BR2_TARGET_GENERIC_HOSTNAME "kaiju-rescue"
./utils/config --file .config --set-str BR2_TARGET_GENERIC_ISSUE "Selamat datang di Kaiju Rescue - $TOKEN"
./utils/config --file .config --set-str BR2_ROOTFS_USERS_TABLES '$(BR2_EXTERNAL_KAIJU_PATH)/board/kaiju/users.txt'
# 05 Andi: rootfs overlay
./utils/config --file .config --set-str BR2_ROOTFS_OVERLAY '$(BR2_EXTERNAL_KAIJU_PATH)/board/kaiju/overlay'
# 07 Farel: centang top-mem
./utils/config --file .config --enable BR2_PACKAGE_TOP_MEM
# 03 Vidia: paket rescue
./utils/config --file .config --enable BR2_PACKAGE_STRACE
./utils/config --file .config --enable BR2_PACKAGE_HTOP
./utils/config --file .config --enable BR2_PACKAGE_SMARTMONTOOLS
./utils/config --file .config --enable BR2_PACKAGE_TCPDUMP
make olddefconfig
grep -E "^BR2_PACKAGE_(STRACE|HTOP|SMARTMONTOOLS|TCPDUMP|TOP_MEM)=y" .config
