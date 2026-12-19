#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive
echo "lightdm shared/default-x-display-manager select lightdm" | debconf-set-selections
apt-get install -y $(sed 's/#.*//' /root/packages.txt | xargs)
