#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="Obsidian"
app_exec="obsidian"
deps=(curl)

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  apt_deps_install deps

  deb_install_url \
    "https://github.com/obsidianmd/obsidian-releases/releases/download/v1.15.1/obsidian_1.15.1_amd64.deb"

  log "Installed: $app_name"
}

app_install
