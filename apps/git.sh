#!/usr/bin/env bash

app_name="git"
app_exec="git"

app_install() {

  if command -v $app_exec >/dev/null; then
    log "$app_name is installed"
    return
  fi
  
  # install
  #apt_install $app_name
  log "Installed: $("$app_exec" --version)"
}

app_configure() {
  local name email

  name=$(ask "Enter git.name: ")
  email=$(ask "Enter git.email: ")

  $app_exec config --global user.name $name
  $app_exec config --global user.email $email
  $app_exec config --global credential.helper store
}

