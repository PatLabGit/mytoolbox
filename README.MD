# mytoolbox

A personal collection of lightweight scripts, `.desktop` launchers, and quality-of-life tweaks for Linux desktop environments (**Cinnamon**, **MATE**, **Xfce**, and **KDE Plasma**).

## Contents

### 1. Per-Workspace Wallpapers (Cinnamon & MATE)
Lightweight, event-driven Bash scripts that restore per-workspace wallpaper switching on X11 without polling loops or heavy daemons (**0% idle CPU**).
* **`cinnamon-workspace-wallpaper.sh`** — Uses `xprop -root -spy _NET_CURRENT_DESKTOP` and `gsettings` to switch backgrounds (including dark-mode URI fallback) when changing workspaces in Cinnamon.
* **`mate-workspace-wallpaper.sh`** — Uses `xprop -root -spy _NET_CURRENT_DESKTOP` and `dconf` to switch backgrounds per workspace in MATE, including initial login workspace detection.

**Requirements:** `xprop` (`x11-utils`), `gsettings` (Cinnamon) or `dconf-cli` (MATE).

### 2. Shrink Desktop Icons (MATE / Caja)
* **`shrink-desktop-icons.desktop`** — A desktop launcher that batch-scales all `~/Desktop` icons to `0.8` via `gio set metadata::icon-scale` and refreshes Caja (`caja -q`).

## Usage

1. Make any `.sh` script executable:
   ```bash
   chmod +x script-name.sh
   ```
2. For workspace wallpaper scripts, edit the `WALLPAPERS` array with your own image paths and add the script to your DE's **Startup Applications**.
3. For `.desktop` launchers, place them in `~/.local/share/applications/` or directly on your Desktop and mark them as trusted/executable.

## License

Free to use, modify, and share.
