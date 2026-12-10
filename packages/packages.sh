
#!/usr/bin/env bash

PACKAGES=(
  # XFCE desktop and window manager
  xfce4
  xfce4-goodies
  xfconf
  xfwm4
  xfce4-panel

  # Application menu and clipboard
  xfce4-whiskermenu-plugin
  xfce4-clipman
  xfce4-clipman-plugin

  # Panel indicators
  xfce4-battery-plugin
  xfce4-pulseaudio-plugin
  xfce4-datetime-plugin
  network-manager-gnome

  # Terminal, launcher and file manager
  alacritty
  rofi
  thunar

  # Icons and fonts
  papirus-icon-theme
  fonts-noto-core
  fontconfig

  # Installation utilities
  curl
  gnupg
  ca-certificates
  build-essential
  unzip
  git
  python3
  extrepo

  # extra cli applications
  vim
  fastfetch
  fzf
  ripgrep
  gh
  htop
  tmux
  fish

  # Colloid GTK theme build dependencies
  gnome-themes-extra
  gtk2-engines-murrine
  sassc
)
