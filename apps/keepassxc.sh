#!/usr/bin/env bash

app_name="keepassxc"
app_exec="keepassxc"

app_install() {
  if command -v $app_exec >/dev/null; then
    log "$app_name is installed"
    return
  fi

  # install
  #apt_install $app_name
  log "Installed: $("$app_exec" --version)"
}
