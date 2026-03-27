# Arch Linux Bootstrap

Bootstrap scripts for setting up an Arch Linux workstation with a Hyprland-focused toolset, Zsh + Powerlevel10k, key remaps, Docker, multimedia tools, and common desktop utilities.

## What This Repository Contains

- `arch-bootstrap.sh`: Main all-in-one installer/bootstrap script.
- `install.sh`: Package installation and service enablement script.
- `setup.sh`: Post-install configuration script (expects extra files/folders not currently in this repo).
- `README.md`: Documentation.

## What The Main Script Does

`arch-bootstrap.sh` performs system-level changes, including:

- System update (`pacman -Syu`).
- Install core packages from official repos.
- Install AUR helper (`yay`) if missing.
- Install AUR packages (fonts, VS Code, Spotify, Bibata cursor, keyd).
- Configure and enable `keyd` and `docker` services.
- Install and configure `opendoas` and add current user to `wheel`.
- Install/configure Zsh + Oh My Zsh + Powerlevel10k.
- Create a Hyprland wallpaper helper script.
- Configure ZRAM + swappiness.
- Append auto-mount entries to `/etc/fstab`.
- Write a default key remap config for `keyd`.
- Apply global Git settings.

## Important Safety Notes

Read these before running anything:

- The scripts require root privileges and modify system files.
- `arch-bootstrap.sh` appends to `/etc/fstab` and assumes `/dev/sda1` exists. On systems where that device does not exist, mount configuration can fail or become invalid.
- The script writes shell config (`~/.zshrc`) and may overwrite existing preferences.
- The repository currently does **not** include folders referenced by `setup.sh` (such as `configs/` and `hypr-scripts/`). Running `setup.sh` as-is will fail unless you add those files.
- Run inside a VM or after taking backups/snapshots if this is your first run.

## Prerequisites

- Fresh or existing Arch Linux system.
- Internet connection.
- A user with sudo privileges.
- `git` installed (`sudo pacman -S git` if needed).

## Quick Start (Recommended)

Use the all-in-one script:

```bash
git clone https://github.com/<your-username>/arch-dotfiles-bootstrap.git
cd arch-dotfiles-bootstrap
chmod +x arch-bootstrap.sh
./arch-bootstrap.sh
```

After completion, log out and log back in (or reboot) so group membership and shell/session changes are applied.

## Alternative Script Flow

There are two additional scripts:

```bash
chmod +x install.sh setup.sh
./install.sh
./setup.sh
```

Use this flow only if the required config assets exist in the repo (for example `configs/` and `hypr-scripts/`).

## Post-Install Checks

Run these commands to verify core setup:

```bash
zsh --version
docker --version
systemctl status docker --no-pager
systemctl status keyd --no-pager
doas -C /etc/doas.conf && echo "doas config OK"
```

## Troubleshooting

- `yay: command not found`: rerun script and ensure AUR helper installation succeeded.
- Docker permission denied: log out/in after user is added to `docker` group.
- Boot or mount issues after running script: inspect `/etc/fstab` and remove invalid entries.
- Key remaps not applied: check `keyd` status and `/etc/keyd/default.conf`.

## Notes For Customization

- Edit package lists directly inside `arch-bootstrap.sh` / `install.sh`.
- Adjust key mappings in `/etc/keyd/default.conf` after install.
- If you want to use `setup.sh`, add the missing `configs/` and `hypr-scripts/` assets first.

## License

Add a license file if you want explicit reuse terms (for example MIT).
