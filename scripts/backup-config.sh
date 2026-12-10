#!/usr/bin/env bash
set -euo pipefail
stamp="$(date +%Y%m%d-%H%M%S)"
dest="$HOME/.local/share/xfce-desktop-backups/$stamp"
mkdir -p "$dest"
for path in "$HOME/.config/xfce4" "$HOME/.config/gtk-3.0" "$HOME/.config/gtk-4.0" "$HOME/.config/alacritty" "$HOME/.config/rofi" "$HOME/.local/share/themes" "$HOME/.local/share/icons"; do
  if [[ -e "$path" ]]; then
    mkdir -p "$dest$(dirname "${path#"$HOME"}")"
    cp -a "$path" "$dest$(dirname "${path#"$HOME"}")/"
  fi
done
echo "Backup created at: $dest"
