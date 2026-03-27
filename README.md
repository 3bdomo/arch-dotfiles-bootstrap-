# Arch Linux Bootstrap & Dotfiles

Automated setup for Arch Linux with Hyprland, Zsh, Powerlevel10k, Keyd, Doas, essential apps, and custom configs.

---

## Features

- **Shell & prompt**: Zsh + Powerlevel10k + autosuggestions + syntax highlighting
- **Window manager**: Hyprland with custom scripts & wallpapers
- **Key remaps**: Keyd (example: Shift+1/2/3/5 → arrow keys)
- **Package manager aliases**: Pacman & Yay AUR shortcuts
- **Essential apps**: VLC, MPV, Spotify, VS Code, Thunar, Zathura, Pipewire
- **Doas instead of sudo**
- **ZRAM swap and swappiness configured**
- **HDD auto-mount** at `~/hdd`
- **GTK and cursor themes** (Bibata, etc.)
- **Docker enabled and user added to Docker group**
- **Welcome screen** with Pokemon-colorscripts + fastfetch

---

## 🛠️ Setup Instructions

1. **Clone the repo**:

```bash
git clone https://github.com/<your-username>/arch-dotfiles-bootstrap.git
cd arch-dotfiles-bootstrap
2- **Make the script executable**:
chmod +x arch-bootstrap.sh
3-** Run the script**:
./arch-bootstrap.sh
