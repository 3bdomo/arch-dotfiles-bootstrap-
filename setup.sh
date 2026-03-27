#!/usr/bin/env bash
set -euo pipefail

echo "Setting up doas..."
doas cp configs/doas.conf /etc/doas.conf
doas usermod -aG wheel $USER

echo "Copying Zsh config..."
cp configs/zshrc $HOME/.zshrc
[[ -f $HOME/.p10k.zsh ]] || cp configs/p10k.zsh $HOME/.p10k.zsh

echo "Copying Hyprland config..."
mkdir -p $HOME/.config/hypr
cp configs/hyprland.conf $HOME/.config/hypr/hyprland.conf

echo "Copying Hyprland scripts..."
mkdir -p $HOME/.config/hypr/scripts
cp hypr-scripts/WallustSwww.sh $HOME/.config/hypr/scripts/WallustSwww.sh

echo "Setting up Keyd..."
doas cp configs/keyd/default.conf /etc/keyd/default.conf
doas systemctl restart keyd

echo "Setting GTK theme/icons..."
mkdir -p $HOME/.config/gtk-3.0
cp configs/gtk-settings.ini $HOME/.config/gtk-3.0/settings.ini
mkdir -p $HOME/.icons/default
cp configs/index.theme $HOME/.icons/default/index.theme

echo "Configuring ZRAM & Swappiness..."
echo "vm.swappiness=10" | doas tee /etc/sysctl.d/99-swappiness.conf
doas sysctl --system

echo "Creating HDD mount point..."
mkdir -p $HOME/hdd
echo "/dev/sda1  $HOME/hdd  auto  defaults  0  0" | doas tee -a /etc/fstab
doas mount -a

echo "Setup complete. Please restart your session or source ~/.zshrc"
