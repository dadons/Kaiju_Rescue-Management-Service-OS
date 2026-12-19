#!/bin/bash
set -e
locale-gen id_ID.UTF-8 en_US.UTF-8
update-locale LANG=id_ID.UTF-8
echo "Asia/Makassar" > /etc/timezone
ln -sf /usr/share/zoneinfo/Asia/Makassar /etc/localtime
cat > /etc/casper.conf << 'CONF'
export USERNAME="kaiju"
export USERFULLNAME="Kaiju Live"
export HOST="kaiju"
export BUILD_SYSTEM="Ubuntu"
CONF
