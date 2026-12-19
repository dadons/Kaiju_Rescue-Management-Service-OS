#!/bin/bash
set -e
cat > /usr/local/bin/kaiju-firstlogin.sh << 'FL'
#!/bin/bash
FLAG="$HOME/.config/kaiju-firstlogin.done"
[ -f "$FLAG" ] && exit 0
sleep 6
for p in $(xfconf-query -c xfce4-desktop -l | grep last-image); do
  xfconf-query -c xfce4-desktop -p "$p" -s /usr/share/backgrounds/wallpaper.png
done
mkdir -p "$HOME/Kaiju"
{ echo "Laporan awal Kaiju - $(date)"; echo; lsblk; echo; free -h; echo; smartctl --scan; } \
  > "$HOME/Kaiju/laporan-awal.txt" 2>&1
zenity --info --title="Selamat datang di Kaiju" \
  --text="Kaiju Rescue & Diagnostic Linux.\nLaporan awal disk dan RAM: ~/Kaiju/laporan-awal.txt"
mkdir -p "$HOME/.config" && touch "$FLAG"
FL
chmod +x /usr/local/bin/kaiju-firstlogin.sh
cat > /etc/xdg/autostart/kaiju-firstlogin.desktop << 'DT'
[Desktop Entry]
Type=Application
Name=Kaiju First Login
Exec=/usr/local/bin/kaiju-firstlogin.sh
DT
