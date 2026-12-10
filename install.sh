#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# shellcheck source=config/desktop.conf
source "$ROOT/config/desktop.conf"
source "$ROOT/packages/packages.sh"

if [[ "${EUID}" -eq 0 ]]; then
  echo "Do not run this script as root. Run it as your desktop user." >&2
  exit 1
fi
if ! grep -qi 'debian' /etc/os-release; then
  echo "This installer targets Debian." >&2
  exit 1
fi
if [[ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then
  echo "Run this from a terminal inside your XFCE desktop session." >&2
  exit 1
fi

echo "[1/6] Backing up current user configuration..."
#"$ROOT/scripts/backup-config.sh"

echo "[2/6] Installing Debian packages..."
sudo apt update
sudo apt install -y "${PACKAGES[@]}"

echo "[3/6] Installing Catppuccin Mocha + Peach GTK theme..."
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fL --retry 3 \
  "https://raw.githubusercontent.com/catppuccin/gtk/v1.0.3/install.py" \
  -o "$tmp/install.py"
python3 "$tmp/install.py" "$GTK_FLAVOR" "$GTK_ACCENT"

echo "[4/6] Installing JetBrainsMono Nerd Font..."
mkdir -p "$HOME/.local/share/fonts/JetBrainsMonoNerdFont"
curl -fL --retry 3 \
  "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.zip" \
  -o "$tmp/JetBrainsMono.zip"
unzip -oq "$tmp/JetBrainsMono.zip" -d "$HOME/.local/share/fonts/JetBrainsMonoNerdFont"
fc-cache -f "$HOME/.local/share/fonts"

echo "[5/6] Installing Bibata Modern Classic cursor..."
mkdir -p "$HOME/.local/share/icons"
if curl -fL --retry 2 \
  "https://github.com/ful1e5/Bibata_Cursor/releases/latest/download/Bibata-Modern-Classic.tar.xz" \
  -o "$tmp/Bibata.tar.xz"; then
  tar -xJf "$tmp/Bibata.tar.xz" -C "$HOME/.local/share/icons"
else
  echo "Bibata download URL was unavailable; install Bibata manually and re-run apply-config.sh."
fi

echo "[6/6] Applying XFCE, panel, Alacritty and Rofi configuration..."
"$ROOT/scripts/apply-config.sh"
"$ROOT/scripts/apply-app-config.sh"

echo
read -r -p "Do you want to install all applications? [y/N]: " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
  bash "$SCRIPT_DIR/scripts/install-apps.sh" --all
else
  echo "Skipping application installation."
fi

echo
echo "Installation finished."
echo "Log out and back in if theme, cursor or panel plugins do not refresh."
echo "Papirus-Dark is configured as the reliable icon fallback."
echo "To use another installed icon theme, edit config/desktop.conf (ICON_THEME=...)."
