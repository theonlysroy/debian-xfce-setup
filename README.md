# Debian XFCE Catppuccin desktop

A reproducible, user-level bootstrap for Debian + XFCE + XFWM4.

## Target setup

- XFCE 4 with XFWM4 (no replacement window manager)
- Catppuccin Mocha GTK theme with Peach/orange accent
- Alacritty terminal
- Rofi application launcher (`Super+Space`)
- JetBrainsMono Nerd Font
- Bibata Modern Classic cursor
- Top XFCE panel, 28 px, with Whisker Menu, workspace switcher, Clipman,
  system tray, battery, PulseAudio and clock
- Five workspaces
- Papirus-Dark icon theme as a dependable Debian-packaged base

## Important limitations / honest notes

1. **XFWM4 does not implement i3-style inner/outer gaps.** The requested
   `10 px` gap is recorded in `config/desktop.conf` as a preference, but
   XFWM4 cannot apply it to tiled windows. XFWM4 does support edge snapping
   and half-screen tiling. For real gaps, use i3 or another tiling WM.
2. The Debian package repositories provide Papirus-Dark reliably, but do not
   provide a maintained, universal Catppuccin desktop icon theme package.
   This setup uses Papirus-Dark as the complete icon fallback. You can switch
   `ICON_THEME` in `config/desktop.conf` to a locally installed Catppuccin icon
   theme name if you already have one.
3. Network status is supplied by `nm-applet` in the system tray, not by a
   separate XFCE panel plugin. This requires NetworkManager.
4. GTK4/libadwaita applications may not follow GTK3 themes consistently.
   Flatpak apps may need explicit theme filesystem permissions.
5. The installer configures the panel through Xfconf. XFCE panel plugin
   settings can differ slightly between XFCE versions; after installation,
   inspect the panel once and use `xfce4-panel --restart` if needed.

## Supported environment

- Debian 12 (Bookworm) or Debian 13 (Trixie), with an XFCE session
- X11 session recommended (XFWM4 is an X11 window manager)
- Run as your normal desktop user, **not with sudo**
- Internet access required for theme/font/cursor downloads

## Install

Extract the archive, then:

```bash
cd debian-xfce-catppuccin
chmod +x install.sh
./install.sh
```

The script uses `sudo` only for APT installation. It backs up the relevant
configuration directories before changing them.

Log out and back in after the first run if the panel or theme does not fully
refresh.

## Re-apply configuration

```bash
./scripts/apply-config.sh
```

## Backup current XFCE settings

```bash
./scripts/backup-config.sh
```

Backups are stored in `~/.local/share/xfce-desktop-backups/`.

## Main shortcuts

| Shortcut | Action |
|---|---|
| `Super+Space` | Rofi application launcher |
| `Super+Return` | Alacritty |
| `Super+E` | Thunar |
| `Alt+Tab` | Switch windows (XFWM4 default) |
| `Alt+F4` | Close window (XFWM4 default) |

XFWM4's native tiling/snap actions remain available through its standard
keyboard/mouse behaviour. Additional shortcuts can be assigned in
`config/desktop.conf`.

## Change settings

Edit `config/desktop.conf` before running `install.sh`. Values are read by
the installer and the apply script.

## Uninstall / rollback

The installer does not remove packages or downloaded themes. To roll back
XFCE settings, restore a backup from `~/.local/share/xfce-desktop-backups/`
or use the backup directory created immediately before installation.
