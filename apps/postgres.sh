#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="PostgreSQL"
app_exec="psql"

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  apt_install postgresql
  log "Installed: $("$app_exec" --version)"
}

app_install
