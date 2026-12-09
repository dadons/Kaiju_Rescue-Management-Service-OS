cat > "$T/board/kaiju/overlay/etc/init.d/S99kaiju" <<'EOF'
#!/bin/sh
case "$1" in
  start)
    modprobe top_mem
    echo "Kelompok1-IK25B-001" > /tmp/kaiju-boot.log
    ;;
  stop)
    rmmod top_mem
    ;;
  *)
    echo "Usage: $0 {start|stop}"
    exit 1
    ;;
esac
EOF
chmod +x "$T/board/kaiju/overlay/etc/init.d/S99kaiju"
