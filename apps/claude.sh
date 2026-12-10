#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="Claude desktop"
app_exec="claude-desktop"
deps=(curl gnupg)

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  apt_deps_install deps

  sudo curl -fsSLo /usr/share/keyrings/claude-desktop-archive-keyring.asc \
    https://downloads.claude.ai/claude-desktop/key.asc

  echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" |
    sudo tee /etc/apt/sources.list.d/claude-desktop.list >/dev/null

  apt_install "$app_exec"
  log "Installed: $app_name"
}

app_install
