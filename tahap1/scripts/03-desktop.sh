#!/bin/bash
set -e
# XFCE + LightDM sebagai layar login utama
echo /usr/sbin/lightdm > /etc/X11/default-display-manager
systemctl disable gdm3 2>/dev/null || true
# Perbaikan LightDM: lightdm.service tidak punya [Install],
# jadi diaktifkan lewat symlink display-manager.service
ln -sf /lib/systemd/system/lightdm.service /etc/systemd/system/display-manager.service
systemctl set-default graphical.target
rm -f /etc/lightdm/lightdm.conf /etc/lightdm/lightdm.conf.d/10-autologin.conf
mkdir -p /etc/lightdm/lightdm.conf.d
cat > /etc/lightdm/lightdm.conf.d/50-kaiju.conf << 'CONF'
[Seat:*]
greeter-session=lightdm-gtk-greeter
user-session=xfce
CONF
