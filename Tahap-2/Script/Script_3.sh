# paket rescue
./utils/config --file .config --enable BR2_PACKAGE_STRACE
./utils/config --file .config --enable BR2_PACKAGE_HTOP
./utils/config --file .config --enable BR2_PACKAGE_SMARTMONTOOLS
./utils/config --file .config --enable BR2_PACKAGE_TCPDUMP
make olddefconfig
grep -E "^BR2_PACKAGE_(STRACE|HTOP|SMARTMONTOOLS|TCPDUMP)=y" .config
