cat > "$T/board/kaiju/overlay/usr/bin/test_top_mem.sh" <<'EOF'
#!/bin/sh
TOKEN="Kelompok1-IK25B-001"
if [ ! -e /proc/top_mem ]; then
  echo "GAGAL: /proc/top_mem tidak ada"
  exit 1
fi
cat /proc/top_mem
if grep -q "$TOKEN" /proc/top_mem; then
  echo "LULUS: token muncul di /proc/top_mem"
else
  echo "GAGAL: token tidak ada di /proc/top_mem"
  exit 1
fi
EOF
chmod +x "$T/board/kaiju/overlay/usr/bin/test_top_mem.sh"
