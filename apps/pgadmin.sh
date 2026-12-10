#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/helper.sh
source "$SCRIPT_DIR/../lib/helper.sh"

app_name="pgAdmin 4"
app_exec="pgadmin4"
deps=(curl gnupg lsb-release)

app_install() {
  if app_exists "$app_exec"; then
    return
  fi

  apt_deps_install deps

  curl -fsS https://www.pgadmin.org/static/packages_pgadmin_org.pub |
    sudo gpg --dearmor -o /usr/share/keyrings/packages-pgadmin-org.gpg

  echo "deb [signed-by=/usr/share/keyrings/packages-pgadmin-org.gpg] https://ftp.postgresql.org/pub/pgadmin/pgadmin4/apt/$(lsb_release -cs) pgadmin4 main" |
    sudo tee /etc/apt/sources.list.d/pgadmin4.list >/dev/null

  apt_install "$app_exec"
  log "Installed: $app_name"
}

app_install
