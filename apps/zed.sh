#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="Zed"
app_exec="zed"

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  curl -f https://zed.dev/install.sh | sh
  log "Installed: $app_name"
}

app_install
