#!/bin/bash
set -e
echo /usr/sbin/lightdm > /etc/X11/default-display-manager
systemctl disable gdm3 2>/dev/null || true
systemctl enable lightdm
rm -f /etc/lightdm/lightdm.conf /etc/lightdm/lightdm.conf.d/10-autologin.conf
mkdir -p /etc/lightdm/lightdm.conf.d
cat > /etc/lightdm/lightdm.conf.d/50-kaiju.conf << 'CONF'
[Seat:*]
greeter-session=lightdm-gtk-greeter
user-session=xfce
CONF
