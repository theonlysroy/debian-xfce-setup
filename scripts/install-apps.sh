#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
APPS_DIR="$PROJECT_DIR/apps"

# shellcheck source=../lib/helper.sh
source "$PROJECT_DIR/lib/helper.sh"

# find all application install scripts
shopt -s nullglob
app_scripts=("$APPS_DIR"/*.sh)

if ((${#app_scripts[@]} == 0)); then
  logError "No application installers found in: $APPS_DIR"
  exit 1
fi

# Display application names
app_names=()

for script in "${app_scripts[@]}"; do
  app_names+=("$(basename "$script" .sh)")
done

# ask for confirmation before installing
confirm_install() {
  local count="$1"
  local answer

  printf '\n'
  log "You are about to install $count application(s)."
  answer=$(ask "Continue? [y/N]: ")

  [[ "$answer" =~ ^[Yy]$ ]]
}

# select all applications
select_all() {
  selected_scripts=("${app_scripts[@]}")
}

# Interactive application selection
select_interactively() {
  if ! command -v fzf >/dev/null 2>&1; then
    logError "fzf is not installed."
    printf $'Install it using: \033[1;35m sudo apt install -y fzf\033[0m\n'
    exit 1
  fi

  log "Select application to install"
  log "Search: type application name"
  log "Select: TAB | Select all: CTRL+A | Deselect all: CTRL+D"
  log "Confirm: ENTER | Cancel: ESC"
  printf '\n'

  local selected

  selected=$(
    printf '%s\n' "${app_names[@]}" |
      fzf \
        --multi \
        --height=80% \
        --border \
        --reverse \
        --prompt="Applications > " \
        --header="TAB: select | CTRL+A: all | CTRL+D: none | ENTER: install" \
        --bind="ctrl-a:select-all,ctrl-d:deselect-all"
  ) || {
    logError "Selection cancelled"
    exit 0
  }

  if [[ -z "$selected" ]]; then
    logError "No applications selected."
    exit 0
  fi

  selected_scripts=()

  while IFS= read -r app; do
    [[ -z "$app" ]] && continue
    selected_scripts+=("$APPS_DIR/$app.sh")
  done <<<"$selected"
}

# Decide whether to install all or select interactively
if [ "${1:-}" == "--all" ]; then
  selected_scripts=()
  select_all
else
  selected_scripts=()
  select_interactively
fi

if ! confirm_install "${#selected_scripts[@]}"; then
  logError "Installation aborted"
  exit 0
fi

printf '\n'
log "Starting application installation..."
printf '\n'

successful=()
failed=()

for script in "${selected_scripts[@]}"; do
  app="$(basename "$script" .sh)"

  printf '\n'
  log "==========================="
  log "Installing: $app"
  log "==========================="

  if bash "$script"; then
    successful+=("$app")
    log "Success: $app"
  else
    failed+=("$app")
    logError "Failed: $app"
  fi
done

printf '\n'
log "==========================="
log "Installation summary"
log "==========================="

log "Successful: ${#successful[@]}"
log "Failed: ${#failed[@]}"

if ((${#failed[@]} > 0)); then
  printf '\n'
  logError "Failed applications: ${failed[*]}"
  exit 1
fi

printf '\n'
log "All selected applications installed successfully."
