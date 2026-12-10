#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="LibreWolf"
app_exec="librewolf"

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  sudo extrepo enable librewolf
  sudo extrepo update librewolf
  apt_install "$app_exec"
  log "Installed: $app_name"
}

app_install
