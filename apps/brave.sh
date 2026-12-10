#!/usr/bin/env bash

app_name="Brave"
app_exec="brave-browser"
deps=(curl)

app_install() {
  if command -v $app_exec >/dev/null 2>&1; then
    log "$app_name is installed"
    return
  fi
  apt_deps_install deps

  sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg

  sudo curl -fsSLo /etc/apt/sources.list.d/brave-browser-release.sources https://brave-browser-apt-release.s3.brave.com/brave-browser.sources
  
  apt_install $app_exec
  log "Installed: $("$app_exec" --version)"
}

