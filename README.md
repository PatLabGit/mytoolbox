# My Linux toolbox

<p align="center">
  <img src="https://shields.io/badge/Platform-Linux%20Mint%20%7C%20Debian%20%7C%20Ubuntu-4cc61e?style=flat" alt="Platform" />
  <img src="https://shields.io/badge/License-GNU%20GPL--3.0-007ec6?style=flat" alt="License" />
  <img src="https://shields.io/badge/DE-MATE-87A556?style=flat" alt="DE | MATE" />
  <img src="https://shields.io/badge/DE-Cinnamon-DC682E?style=flat" alt="DE | Cinnamon" />
  <img src="https://shields.io/badge/Bash-Shell-4EAA25?style=flat" alt="Bash | Shell" />
</p>

A personal collection of lightweight scripts, `.desktop` launchers, and quality-of-life tweaks for Linux desktop environments (**Cinnamon**, **MATE**, **Xfce**, and **KDE Plasma**).

## Setup & Usage

1. Make any `.sh` script executable:
   ```bash
   chmod +x script-name.sh
   ```
   Or right click > Properties > Permissions > Allow executing as Program
2. For workspace wallpaper scripts, edit the `WALLPAPERS` array with your own image paths and add the script to your DE's **Startup Applications**.
3. For `.desktop` launchers, copy them to `~/.local/share/applications/` (so they appear in your application menu) or place them directly on your Desktop and mark them as trusted/executable.

## Contents

### 1. Per-Workspace Wallpapers (Cinnamon & MATE)
Lightweight, event-driven Bash scripts that restore per-workspace wallpaper switching on X11 without polling loops or heavy daemons (**0% idle CPU**).
* **`cinnamon-workspace-wallpaper.sh`**:  Uses `xprop -root -spy _NET_CURRENT_DESKTOP` and `gsettings` to switch backgrounds (including dark-mode URI fallback) when changing workspaces in Cinnamon.
* **`mate-workspace-wallpaper.sh`**:  Uses `xprop -root -spy _NET_CURRENT_DESKTOP` and `dconf` to switch backgrounds per workspace in MATE, including initial login workspace detection.

**Requirements:** `xprop` (`x11-utils`), `gsettings` (Cinnamon) or `dconf-cli` (MATE), which should already be installed by default on Linux Mint.

---

### 2. Smart Shutdown Launchers (`shutdown-after/`)
`.desktop` launchers that monitor long-running video renders, exports, or conversions and automatically power off your Linux machine (`systemctl poweroff`) once the background process finishes, ideal when you need to step out while a multi-hour job is running.

Start your render, then double-click the launcher, and go live your life, go to sleep, take your dog for a hike, or go out to dinner with your wife. **Your computer will power itself off automatically as soon as the job finishes.**

* **`shotcut-shutdown.desktop`**:  Watches Shotcut's background render engine (`melt-7`).
* **`kdenlive-shutdown.desktop`**:  Watches Kdenlive's background render engine (`melt` / `melt-7`).
* **`natron-shutdown.desktop`**:  Watches Natron's headless renderer (`NatronRenderer`).
* **`blender-shutdown.desktop`**:  Watches Blender (`blender`, ideal for CLI renders via `blender -b scene.blend -a`).
* **`openshot-shutdown.desktop`**:  Watches OpenShot (`openshot-qt`).

#### Adapting for Any Other Long Job (FFmpeg, HandBrake, etc.)
Duplicate any `.desktop` file and replace the process name inside `pgrep`, or run the one-liner directly in a terminal before heading out:

```bash
minutes=1; while pgrep -x "ffmpeg" > /dev/null; do sleep 60; echo "\$minutes minute(s) in and job still running..."; ((minutes++)); done && systemctl poweroff
```

*(Tip: Replace `"ffmpeg"` with any active process name, use `pgrep -f` instead of `pgrep -x` if the process name is longer than 15 characters.)*

---

### 3. Shrink Desktop Icons (MATE / Caja) all at once
* **`shrink-desktop-icons.desktop`**:  A desktop launcher that batch-scales all `~/Desktop` icons to `0.8` via `gio set metadata::icon-scale` and refreshes Caja (`caja -q`).

### 4. Compact Keystroke Overlay for Tutorials (`kmcaster-launch.sh`)
* **[`kmcaster-launch.sh`](https://github.com/flathub/com.whitemagicsoftware.kmcaster/releases/tag/1.1.0)**: Launches the Java keystroke visualizer **kmcaster** (`kmcaster.jar`) with `-d 50` (50px height) so the on-screen keyboard/mouse overlay stays compact and unobtrusive when recording screen tutorials.

## License

Free to use, modify, and share.

