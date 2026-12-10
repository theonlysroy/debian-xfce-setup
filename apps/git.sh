#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="git"
app_exec="git"

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  apt_install "$app_exec"
  log "Installed: $("$app_exec" --version)"
}

app_configure() {
  local name email

  name=$(ask "Enter git.name: ")
  email=$(ask "Enter git.email: ")

  "$app_exec" config --global user.name "$name"
  "$app_exec" config --global user.email "$email"
  "$app_exec" config --global credential.helper store

  log "Configured git for $name <$email>"
}

app_install
app_configure
