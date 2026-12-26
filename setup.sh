#!/bin/bash
set -euo pipefail

# 1. Замена dnf.conf
sudo rm -f /etc/dnf/dnf.conf
wget -O dnf.conf https://raw.githubusercontent.com/antoshkaaaa2000/fedora-kde/refs/heads/main/dnf.conf
sudo mv dnf.conf /etc/dnf/dnf.conf

# 2. Зеркало LiteServer (Нидерланды, 20 Гбит/с)
sudo mkdir -p /etc/dnf/repos.override.d

sudo tee /etc/dnf/repos.override.d/10-nl-mirror.repo > /dev/null <<'EOF'
[fedora]
name=Fedora $releasever - $basearch
baseurl=https://mirror.liteserver.nl/fedora/linux/releases/$releasever/Everything/$basearch/os/
enabled=1
gpgcheck=1
gpgkey=https://mirror.liteserver.nl/fedora/linux/RPM-GPG-KEY-fedora-$releasever-$basearch
metadata_expire=6h

[updates]
name=Fedora $releasever - $basearch - Updates
baseurl=https://mirror.liteserver.nl/fedora/linux/updates/$releasever/$basearch/
enabled=1
gpgcheck=1
gpgkey=https://mirror.liteserver.nl/fedora/linux/RPM-GPG-KEY-fedora-$releasever-$basearch
metadata_expire=6h
EOF

# 3. Проверка репозиториев
sudo dnf clean all
sudo dnf makecache

# 4. Программы (постоянные ссылки на релизы GitHub вместо временных)
cd /tmp

# Thorium Browser
wget -O thorium.rpm "https://github.com/Alex313031/thorium/releases/download/M159.0.8154.74/thorium-browser_159.0.8154.74_AVX2.rpm"

# Throne
wget -O throne.rpm "https://github.com/throneproj/Throne/releases/download/1.4.7/Throne-1.4.7-fedora-amd64.rpm"

# 64Gram
wget -O 64gram.zip "https://github.com/TDesktop-x64/tdesktop/releases/download/v1.2.16/64Gram_1.2.16_linux.zip"

sudo dnf install -y ./thorium.rpm ./throne.rpm

# 64Gram — распаковать в /opt
sudo mkdir -p /opt/64gram
sudo unzip -o 64gram.zip -d /opt/64gram

# 5. Flatpak Flathub
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
