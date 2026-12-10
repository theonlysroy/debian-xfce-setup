#!/usr/bin/env bash

app_name="Claude desktop"
app_exec="claude-desktop"

app_install() {
    # sudo apt install curl gnupg
    # sudo curl -fsSLo /usr/share/keyrings/claude-desktop-archive-keyring.asc https://downloads.claude.ai/claude-desktop/key.asc
    # gpg --show-keys /usr/share/keyrings/claude-desktop-archive-keyring.asc
    # echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" | sudo tee /etc/apt/sources.list.d/claude-desktop.list
    # apt_install $app_exec
}
