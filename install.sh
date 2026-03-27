#!/usr/bin/env bash
set -euo pipefail

echo "Updating system..."
doas pacman -Syu --noconfirm

echo "Installing essential packages..."
doas pacman -S --noconfirm \
    git curl wget unzip zip base-devel \
    zsh tmux htop btop \
    neovim \
    docker docker-compose \
    vlc vlc-plugins-all \
    mpv \
    thunar thunar-archive-plugin \
    zathura zathura-pdf-mupdf \
    pipewire pipewire-alsa pipewire-pulse wireplumber \
    wl-clipboard grim slurp playerctl brightnessctl \
    ttf-dejavu ttf-liberation noto-fonts noto-fonts-emoji \
    ntfs-3g exfatprogs \
    bibata-cursor-theme-bin \
    hyprpaper \
    keyd

# AUR packages (requires yay)
if ! command -v yay &> /dev/null; then
    echo "Installing yay..."
    git clone https://aur.archlinux.org/yay.git
    cd yay
    makepkg -si --noconfirm
    cd ..
    rm -rf yay
fi

echo "Installing fonts from AUR..."
yay -S --noconfirm ttf-meslo-nerd-font-powerlevel10k ttf-jetbrains-mono

echo "Installing VS Code..."
yay -S --noconfirm visual-studio-code-bin

echo "Enabling services..."
doas systemctl enable --now docker
doas systemctl enable --now keyd
