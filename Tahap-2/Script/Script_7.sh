set -e
KAIJU="$HOME/kaiju"
T="$KAIJU/tahap2"
BR="$KAIJU/buildroot"
VER="2026.02"
TOKEN="Kelompok1-IK25B-001"

printf 'config BR2_PACKAGE_TOP_MEM\n\tbool "top-mem"\n\tdepends on BR2_LINUX_KERNEL\n\thelp\n\t  Modul kernel yang membuat /proc/top_mem.\n' > "$T/package/top-mem/Config.in"
cat > "$T/package/top-mem/top-mem.mk" <<'EOF'
TOP_MEM_VERSION = 1.0
TOP_MEM_SITE = $(BR2_EXTERNAL_KAIJU_PATH)/package/top-mem/src
TOP_MEM_SITE_METHOD = local
TOP_MEM_LICENSE = GPL-2.0

$(eval $(kernel-module))
$(eval $(generic-package))
EOF
cat > "$T/package/top-mem/src/Makefile" <<'EOF'
obj-m += top_mem.o
EOF
