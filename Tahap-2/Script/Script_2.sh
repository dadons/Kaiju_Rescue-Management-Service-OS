make
echo "Sebelum: $(stat -c %s output/images/Image) byte" | tee "$T/catatan-kernel.md"

cat > "$T/board/kaiju/linux-fragment.config" <<'EOF'
# CONFIG_SOUND is not set
# CONFIG_DRM is not set
# CONFIG_USB_SUPPORT is not set
# CONFIG_WIRELESS is not set
# CONFIG_CFG80211 is not set
# CONFIG_BT is not set
EOF
./utils/config --file .config --set-str BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES '$(BR2_EXTERNAL_KAIJU_PATH)/board/kaiju/linux-fragment.config'
make olddefconfig
make linux-dirclean
make
echo "Sesudah: $(stat -c %s output/images/Image) byte" | tee -a "$T/catatan-kernel.md"
