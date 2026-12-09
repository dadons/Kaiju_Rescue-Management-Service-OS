ls -l output/images/
echo "Jumlah paket target:"
make -s show-info | grep -o '"type": *"target"' | wc -l
echo "Jalankan: $T/run.sh  (ukur waktu boot sampai 'login:' 3 kali, rata-ratakan)"
echo "Di QEMU: free -m ; netstat -tuln ; Keluar QEMU: Ctrl+A lalu X"
