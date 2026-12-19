#!/bin/bash
set -e
mkdir -p /usr/share/backgrounds/xfce /usr/share/xfce4/backdrops
for f in /usr/share/backgrounds/wallpaper.png \
         /usr/share/backgrounds/warty-final-ubuntu.png \
         /usr/share/backgrounds/xfce/xfce-verticals.png \
         /usr/share/xfce4/backdrops/xfce-verticals.png; do
  cp /root/wallpaper.png "$f" && chmod 644 "$f"
done
mkdir -p /etc/xdg/xfce4/xfconf/xfce-perchannel-xml
cat > /etc/xdg/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml << 'XML'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="backdrop" type="empty">
    <property name="screen0" type="empty">
      <property name="monitor0" type="empty">
        <property name="workspace0" type="empty">
          <property name="color-style" type="int" value="0"/>
          <property name="image-style" type="int" value="5"/>
          <property name="last-image" type="string" value="/usr/share/backgrounds/wallpaper.png"/>
        </property>
      </property>
      <property name="monitorVirtual-1" type="empty">
        <property name="workspace0" type="empty">
          <property name="color-style" type="int" value="0"/>
          <property name="image-style" type="int" value="5"/>
          <property name="last-image" type="string" value="/usr/share/backgrounds/wallpaper.png"/>
        </property>
      </property>
    </property>
  </property>
</channel>
XML
cat > /etc/lightdm/lightdm-gtk-greeter.conf << 'CONF'
[greeter]
background=/usr/share/backgrounds/wallpaper.png
CONF
