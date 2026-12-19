#!/bin/bash
set -e
rm -f /etc/apt/apt.conf.d/90_zsys_system_autosnapshot
cat > /etc/apt/sources.list << 'SRC'
deb http://archive.ubuntu.com/ubuntu jammy main restricted universe multiverse
deb http://archive.ubuntu.com/ubuntu jammy-updates main restricted universe multiverse
deb http://security.ubuntu.com/ubuntu jammy-security main restricted universe multiverse
SRC
apt-get update
cat > /etc/os-release << 'OS'
PRETTY_NAME="Kaiju 1.0 (Rescue)"
NAME="Kaiju"
VERSION_ID="1.0"
VERSION="1.0 (Rescue)"
VERSION_CODENAME=jammy
ID=ubuntu
ID_LIKE=debian
UBUNTU_CODENAME=jammy
OS
sed -i 's/^DISTRIB_DESCRIPTION=.*/DISTRIB_DESCRIPTION="Kaiju 1.0 (Rescue)"/' /etc/lsb-release
echo 'Kaiju 1.0 (Rescue) \n \l' > /etc/issue
echo "Kaiju 1.0 (Rescue)" > /etc/issue.net
