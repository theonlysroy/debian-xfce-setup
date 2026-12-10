#!/usr/bin/env bash

set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=../config/desktop.conf
source "$ROOT/config/desktop.conf"

command -v xfconf-query >/dev/null || { echo "xfconf-query not found; install XFCE first." >&2; exit 1; }
if [[ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then
  echo "Run this from inside your logged-in XFCE desktop session." >&2
  exit 1
fi

set_prop() {
  local channel="$1" prop="$2" type="$3" value="$4"
  if xfconf-query -c "$channel" -p "$prop" >/dev/null 2>&1; then
    xfconf-query -c "$channel" -p "$prop" --set "$value"
  else
    xfconf-query -c "$channel" -p "$prop" --create --type "$type" --set "$value"
  fi
}

# Appearance and font settings.
set_prop xsettings /Net/ThemeName string "$GTK_THEME"
set_prop xsettings /Net/IconThemeName string "$ICON_THEME"
set_prop xsettings /Gtk/FontName string "$UI_FONT 10"
set_prop xsettings /Gtk/MonospaceFontName string "$MONO_FONT 10"
set_prop xsettings /Gtk/CursorThemeName string "$CURSOR_THEME"
set_prop xsettings /Gtk/CursorThemeSize int "24"

# Prefer dark appearance where GTK/libadwaita honours the setting.
mkdir -p "$HOME/.config/gtk-3.0" "$HOME/.config/gtk-4.0"
cat > "$HOME/.config/gtk-3.0/settings.ini" <<EOF
[Settings]
gtk-theme-name=$GTK_THEME
gtk-icon-theme-name=$ICON_THEME
gtk-font-name=$UI_FONT 10
gtk-cursor-theme-name=$CURSOR_THEME
gtk-cursor-theme-size=24
gtk-application-prefer-dark-theme=1
EOF

# XFWM4: five workspaces, compositing and edge snapping.
set_prop xfwm4 /general/workspace_count int "$WORKSPACES"
set_prop xfwm4 /general/use_compositing bool true
set_prop xfwm4 /general/snap_to_windows bool true
set_prop xfwm4 /general/snap_to_border bool true
set_prop xfwm4 /general/tile_on_move bool true

# Configure only our own shortcuts; leave standard XFWM4 defaults intact.
set_prop xfce4-keyboard-shortcuts '/commands/custom/<Super>space' string "$LAUNCHER"
set_prop xfce4-keyboard-shortcuts '/commands/custom/<Super>Return' string "$TERMINAL"
set_prop xfce4-keyboard-shortcuts '/commands/custom/<Super>e' string "thunar"

# GTK4 theme links if the downloaded theme includes GTK4 styles.
THEME_DIR="$HOME/.local/share/themes/$GTK_THEME"
if [[ -d "$THEME_DIR/gtk-4.0" ]]; then
  mkdir -p "$HOME/.config/gtk-4.0"
  for f in assets gtk.css gtk-dark.css; do
    if [[ -e "$THEME_DIR/gtk-4.0/$f" ]]; then
      ln -sfn "$THEME_DIR/gtk-4.0/$f" "$HOME/.config/gtk-4.0/$f"
    fi
  done
fi

# Set panel configuration via Xfconf. Use a single top panel.
# Plugin order: Whisker, pager, expanding separator, Clipman, tray,
# battery, PulseAudio, clock.
set_prop xfce4-panel /panels/panel-1/position string "p=6;x=0;y=0"
set_prop xfce4-panel /panels/panel-1/length int 100
set_prop xfce4-panel /panels/panel-1/length-adjust bool false
set_prop xfce4-panel /panels/panel-1/size int "$PANEL_HEIGHT"
set_prop xfce4-panel /panels/panel-1/mode int 0
set_prop xfce4-panel /panels/panel-1/autohide-behavior int 0
set_prop xfce4-panel /panels/panel-1/position-locked bool true
set_prop xfce4-panel /panels/panel-1/icon-size int 16

# Build the panel plugin ID array. If the panel's channel is new, create it.
xfconf-query -c xfce4-panel -p /panels/panel-1/plugin-ids -r >/dev/null 2>&1 || true
xfconf-query -c xfce4-panel -p /panels/panel-1/plugin-ids --create --array \
  --type int --set 1 --type int --set 2 --type int --set 3 --type int --set 4 \
  --type int --set 5 --type int --set 6 --type int --set 7 --type int --set 8

set_prop xfce4-panel /plugins/plugin-1 string whiskermenu
set_prop xfce4-panel /plugins/plugin-2 string pager
set_prop xfce4-panel /plugins/plugin-3 string separator
set_prop xfce4-panel /plugins/plugin-3/expand bool true
set_prop xfce4-panel /plugins/plugin-3/style int 0
set_prop xfce4-panel /plugins/plugin-4 string clipman
set_prop xfce4-panel /plugins/plugin-5 string systray
set_prop xfce4-panel /plugins/plugin-6 string battery
set_prop xfce4-panel /plugins/plugin-7 string pulseaudio
set_prop xfce4-panel /plugins/plugin-8 string clock
set_prop xfce4-panel /plugins/plugin-8/mode int 2
set_prop xfce4-panel /plugins/plugin-8/digital-format string "$CLOCK_FORMAT"

# Start network indicator in the notification area.
mkdir -p "$HOME/.config/autostart"
cat > "$HOME/.config/autostart/nm-applet.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Network Manager Applet
Exec=nm-applet
OnlyShowIn=XFCE;
X-GNOME-Autostart-enabled=true
EOF

# Clipman autostart is useful even if panel plugin does not launch its daemon.
cat > "$HOME/.config/autostart/xfce4-clipman.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=XFCE Clipman
Exec=xfce4-clipman
OnlyShowIn=XFCE;
X-GNOME-Autostart-enabled=true
EOF

# Restart panel to load the new layout.
xfce4-panel --restart >/dev/null 2>&1 || true

echo "XFCE configuration applied."
echo "Note: XFWM4 has no native 10px inner/outer window gaps."
