#!/bin/bash -e

sudo apt-get update
sudo apt-get -y install \
    build-essential cmake git gitk meld autoconf vim screen \
    python3 python3-pip virtualenv \
    vlc easytag \
    bmon curl wget htop \
    texlive-full texstudio unzip \
    direnv
sudo apt-get -y upgrade

BASE_DIR=$(cd $(dirname "$1") && pwd)
HOME_DIR="/home/$(whoami)"
PROGRAMS_DIR="$HOME_DIR/.local/opt"
DESKTOP_DIR="$HOME_DIR/.local/share/applications"

# URLs
RAINLENDAR_URL="https://www.rainlendar.net/download/2.24.3/rainlendar2-pro_2.24.3.b188-1_amd64.deb"
ZOTERO_URL="https://download.zotero.org/client/release/10.0.8/Zotero-10.0.8_linux-x86_64.tar.xz"
NVIM_URL="https://github.com/neovim/neovim/releases/download/v0.12.6/nvim-linux-x86_64.tar.gz"

mkdir -p "$PROGRAMS_DIR"

# Rainlendar
wget "$RAINLENDAR_URL" -O rainlendar.deb
sudo apt-get install -y ./rainlendar.deb
rm rainlendar.deb

# NVIM
wget "$NVIM_URL" -O nvim-linux-x86_64.tar.gz
tar xzf nvim-linux-x86_64.tar.gz
cp -r nvim-linux-x86_64/bin "$HOME_DIR/.local"
cp -r nvim-linux-x86_64/lib "$HOME_DIR/.local"
cp -r nvim-linux-x86_64/share "$HOME_DIR/.local"
rm -r nvim-linux-x86_64.tar.gz nvim-linux-x86_64

# Zotero
ZOTERO_DIR="$PROGRAMS_DIR/Zotero"
rm -rf "$ZOTERO_DIR"
wget "$ZOTERO_URL" -O zotero.tar.bz2
tar -xjf "zotero.tar.bz2" -C "$PROGRAMS_DIR"
mv "$PROGRAMS_DIR/Zotero_linux-x86_64" "$ZOTERO_DIR"
cp "$BASE_DIR/Zotero.png" "$ZOTERO_DIR"
rm zotero.tar.bz2


cat "$BASE_DIR/.bashrc" >> "$HOME_DIR/.bashrc"
cp "$BASE_DIR/.gitconfig" "$HOME_DIR"
cp "$BASE_DIR/.vimrc" "$HOME_DIR"

NVIM_CONFIG_DIR="$HOME_DIR/.config/nvim"
mkdir -p "$NVIM_CONFIG_DIR"
cp "$BASE_DIR/init.vim" "$NVIM_CONFIG_DIR"

# Desktop files
mkdir -p "$DESKTOP_DIR"
cp *.desktop "$DESKTOP_DIR"
sed -i 's|##PROGRAMS_DIR##|'$PROGRAMS_DIR'|g' "$DESKTOP_DIR/"*.desktop

