#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_DIR="$HOME/.config"
REPO_DIR="$ROOT/config"

APP_DIRS=(
  alacritty
  rofi
  fish
  tmux
  fastfetch
)

# Create config directories
if ((${#APP_DIRS[@]} > 0)); then
  printf 'Creating directories:\n'

  for dir in "${APP_DIRS[@]}"; do
    printf '  %s\n' "$CONFIG_DIR/$dir"
    mkdir -p "$CONFIG_DIR/$dir"
  done
else
  echo "No directories to create"
fi

# Alacritty
install -m 0644 "$REPO_DIR/alacritty/alacritty.toml" "$CONFIG_DIR/alacritty/alacritty.toml"

# Rofi
install -m 0644 "$REPO_DIR/rofi/config.rasi" "$CONFIG_DIR/rofi/config.rasi"

# Fish
install -m 0644 "$REPO_DIR/fish" "$CONFIG_DIR/fish"

# vim
install -m 0644 "$REPO_DIR/vim/vimrc" "$CONFIG_DIR/vim/.vimrc"

# tmux
install -m 0644 "$REPO_DIR/tmux/tmux.conf" "$CONFIG_DIR/tmux/tmux.conf"

# fastfetch
install -m 0644 "$REPO_DIR/fastfetch" "$CONFIG_DIR/fastfetch"
