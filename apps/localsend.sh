#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="LocalSend"
app_exec="localsend_app"
deps=(curl)

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  apt_deps_install deps

  deb_install_url \
    "https://github.com/localsend/localsend/releases/download/v1.19.0/LocalSend-1.19.0-linux-x86-64.deb"

  log "Installed: $app_name"
}

app_install
