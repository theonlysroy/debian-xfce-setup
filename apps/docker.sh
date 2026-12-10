#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="Docker"
app_exec="docker"
deps=(curl)

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  apt_deps_install deps

  local installer
  installer="$(mktemp)"
  curl -fsSL https://get.docker.com -o "$installer"
  sudo sh "$installer"
  rm -f "$installer"

  if id -nG "$USER" | grep -qw docker; then
    log "User $USER is already in the docker group"
  else
    sudo usermod -aG docker "$USER"
    log "Added $USER to the docker group; log out and back in for it to take effect"
  fi

  log "Installed: $("$app_exec" --version)"
}

app_install
