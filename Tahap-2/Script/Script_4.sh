make savedefconfig BR2_DEFCONFIG="$T/configs/kaiju_defconfig"

cat > "$T/board/kaiju/users.txt" <<'EOF'
kaiju -1 kaiju -1 =kaiju /home/kaiju /bin/sh - Pengguna Kaiju
EOF
