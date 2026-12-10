#!/usr/bin/env bash

log() {
  printf "\033[1;32m[+]\033[0m %s\n" "$*"
}

logError() {
  printf "\033[1;31m[+]\033[0m %s\n" "$*" >&2
}

apt_install() {
  sudo apt update
  sudo apt install -y "$@"
}

apt_deps_install() {
  local -n deps_ref="$1"
  local dep
  local missing=()

  for dep in "${deps_ref[@]}"; do
    [ -z "$dep" ] && continue
    if ! command -v "$dep" >/dev/null 2>&1; then
      missing+=("$dep")
    fi
  done

  if [ "${#missing[@]}" -gt 0 ]; then
    log "Installing missing dependencies: ${missing[*]}"
    sudo apt update
    sudo apt install -y "${missing[@]}"
  fi
}

deb_install_url() {
  local url="$1"
  local tmp
  tmp="$(mktemp -d)"
  local deb="$tmp/$(basename "$url")"

  log "Downloading $(basename "$url")"
  curl -fL --retry 3 "$url" -o "$deb"
  sudo apt install -y "$deb"
  rm -rf "$tmp"
}

ask() {
  local prompt=$1
  local input
  printf '%b%s %b' $'\033[1;45;37m' "$prompt" $'\033[0m' >&2
  IFS= read -r input
  printf '%s\n' "$input"
}

app_exists() {
  local exec_name="${1:-${app_exec:-}}"

  if command -v "$exec_name" >/dev/null 2>&1; then
    log "${app_name:-$exec_name} is installed"
    return 0
  fi

  return 1
}
