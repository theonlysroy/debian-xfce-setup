#!/usr/bin/bash

app_name="librewolf"
app_exec="librewolf"

app_install() {
  if command -v "$app_exec" >/dev/null 2>&1; then
    log "$app_exec is installed"
    return
  fi

  sudo extrepo enable $app_exec && sudo extrepo update $app_exec
  apt_install $app_exec
}
