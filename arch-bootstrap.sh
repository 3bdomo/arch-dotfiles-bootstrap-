#!/usr/bin/env bash
# ======================================================
# Arch Linux All-in-One Bootstrap + Dotfiles Setup
# Features: Zsh, Powerlevel10k, Hyprland, Keyd, Doas,
# essential apps, ZRAM, HDD auto-mount, welcome screen
# ======================================================

set -euo pipefail
USER_NAME=$(whoami)
HOME_DIR="$HOME"

echo "🚀 Starting Arch Linux bootstrap for $USER_NAME..."

# -----------------------
# Update system & install packages
# -----------------------
echo "📦 Updating system..."
sudo pacman -Syu --noconfirm

echo "📦 Installing essential packages..."
sudo pacman -S --noconfirm \
    git curl wget unzip zip base-devel neovim tmux htop btop \
    zsh docker docker-compose \
    thunar thunar-archive-plugin \
    zathura zathura-pdf-mupdf \
    pipewire pipewire-alsa pipewire-pulse wireplumber \
    wl-clipboard grim slurp playerctl brightnessctl \
    ntfs-3g exfatprogs \
    vlc mpv ffmpeg gst-libav gst-plugins-good gst-plugins-bad gst-plugins-ugly \
    gparted

# AUR helper (yay)
if ! command -v yay &>/dev/null; then
    echo "📦 Installing yay..."
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay
    makepkg -si --noconfirm
    cd ~
fi

# Fonts
yay -S --noconfirm \
    ttf-meslo-nerd-font-powerlevel10k \
    ttf-jetbrains-mono \
    ttf-dejavu ttf-liberation noto-fonts noto-fonts-emoji

# VS Code & Spotify
yay -S --noconfirm visual-studio-code-bin spotify

# Cursor theme
yay -S --noconfirm bibata-cursor-theme-bin

# Key remapper
yay -S --noconfirm keyd
sudo systemctl enable keyd
sudo systemctl start keyd

# -----------------------
# Doas setup
# -----------------------
sudo pacman -S --noconfirm opendoas
echo "permit persist :wheel" | sudo tee /etc/doas.conf
sudo usermod -aG wheel $USER_NAME

# -----------------------
# Docker setup
# -----------------------
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker $USER_NAME

# -----------------------
# Zsh + Oh-My-Zsh + Powerlevel10k
# -----------------------
echo "🌟 Setting up Zsh..."
sudo pacman -S --noconfirm zsh
if [ ! -d "$HOME_DIR/.oh-my-zsh" ]; then
    git clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME_DIR/.oh-my-zsh"
fi

# Powerlevel10k theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
    "${ZSH_CUSTOM:-$HOME_DIR/.oh-my-zsh/custom}/themes/powerlevel10k"

# Zsh plugins
yay -S --noconfirm zsh-autosuggestions zsh-syntax-highlighting

# Replace .zshrc
cat > "$HOME_DIR/.zshrc" <<'EOF'
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git archlinux zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh

alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'
source <(fzf --zsh)

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

alias up='doas pacman -Syu'
alias ins='doas pacman -S'
alias remove='doas pacman -Rns'
alias search='pacman -Ss'
alias update='doas pacman -Syu && yay -Syu'
alias yin='yay -S'
alias yup='yay -Syu'
alias ysearch='yay -Ss'

alias sudo='doas'
alias home='cd ~'
alias ..='cd ..'
alias ...='cd ../..'
alias mkdir='mkdir -p'

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
EOF

# -----------------------
# Hyprland wallpaper scripts
# -----------------------
mkdir -p "$HOME_DIR/.config/hypr/scripts"
cat > "$HOME_DIR/.config/hypr/scripts/WallustSwww.sh" <<'EOF'
#!/usr/bin/env bash
pgrep -x awww-daemon >/dev/null || awww-daemon &
sleep 1
set -euo pipefail
passed_path="${1:-}"
cache_dir="$HOME/.cache/awww/"
rofi_link="$HOME/.config/rofi/.current_wallpaper"
wallpaper_current="$HOME/.config/hypr/wallpaper_effects/.wallpaper_current"
ln -sf "$passed_path" "$rofi_link" || true
mkdir -p "$(dirname "$wallpaper_current")"
cp -f "$passed_path" "$wallpaper_current" || true
EOF
chmod +x "$HOME_DIR/.config/hypr/scripts/WallustSwww.sh"

# -----------------------
# ZRAM swap & swappiness
# -----------------------
sudo modprobe zram
echo "options zram num_devices=1" | sudo tee /etc/modprobe.d/zram.conf
echo "/dev/zram0 none swap defaults 0 0" | sudo tee -a /etc/fstab
sudo zramctl --find --size 4G
sudo mkswap /dev/zram0
sudo swapon /dev/zram0
echo "vm.swappiness=10" | sudo tee /etc/sysctl.d/99-swappiness.conf
sudo sysctl --system

# -----------------------
# Auto-mount HDD
# -----------------------
mkdir -p ~/hdd
UUID=$(blkid -s UUID -o value /dev/sda1)
echo "UUID=$UUID ~/hdd auto defaults 0 0" | sudo tee -a /etc/fstab
sudo mount -a

# -----------------------
# Keyd example (Shift → arrows)
# -----------------------
sudo tee /etc/keyd/default.conf <<'EOF'
[ids]
*

[main]
shift+1 = left
shift+2 = down
shift+3 = right
shift+5 = up
EOF
sudo systemctl restart keyd

echo "✅ Setup complete! Log out and log back in to apply changes."
# =========================
# Git Configuration
# =========================

# Install Git
doas pacman -S --noconfirm git

# Set global identity
git config --global user.name Abdelrahman Mohamed
git config --global user.email your_email@example.com

# Set default editor
git config --global core.editor nano

# Enable color in output
git config --global color.ui auto

# Set default branch name for new repos
git config --global init.defaultBranch main

# Git aliases
git config --global alias.st status
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.cm commit
git config --global alias.unstage reset HEAD --
git config --global alias.last log -1 HEAD

# Optional: Generate SSH key for GitHub (if one does not exist)
SSH_KEY=/home/abdo/.ssh/id_ed25519
if [ ! -f  ]; then
    mkdir -p /home/abdo/.ssh
    ssh-keygen -t ed25519 -C your_email@example.com -f  -N 
    eval SSH_AUTH_SOCK=/home/abdo/.ssh/agent/s.lHgXVr00zz.agent.T0zBvEwoBt; export SSH_AUTH_SOCK; SSH_AGENT_PID=32897; export SSH_AGENT_PID; echo Agent pid 32897;
    ssh-add 
    echo SSH key generated. Add this to GitHub/GitLab:
    cat .pub
fi

echo ✅ Git installed and configured successfully
