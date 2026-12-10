#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="Beekeeper Studio"
app_exec="beekeeper-studio"
deps=(curl)

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  apt_deps_install deps

  deb_install_url \
    "https://downloads.beekeeperstudio.io/releases/v6.3.5/beekeeper-studio_6.3.5_amd64.deb"

  log "Installed: $app_name"
}

app_install
