# 43PR Hyprland Rice -> Windows Port (`dotfiles_wintry`)

This repository adapts the **43PR Hyprland rice** for native Windows use with smooth toggling, dark glassmorphism, and matching keybindings.

---

## 🚀 Features on Windows
* **GlazeWM**: Tiling window manager configured with the exact Hyprland keybinds (Vim HJKL focus, workspaces 1-9, floating centered toggle).
* **Zebar (Waybar replica)**: Top status bar with 3 dark glass pills:
  * **Left**: CPU %, RAM %
  * **Center**: Digital Clock
  * **Right**: Audio / Volume indicator + Lock/Power button
* **JetBrainsMono Nerd Font**: Applied for system symbols and terminal icons.
* **Btop4win**: System monitor (matches screenshot top-right).
* **Flow Launcher**: Instant app search & command palette (`Alt + Space` / Rofi replica).
* **One-Click Mode Switcher**: `toggle_desktop_mode.bat` instantly toggles between standard Windows floating mode and Tiling Rice mode.

---

## ⚡ Quick Start & Keybindings

Run `toggle_desktop_mode.bat` or use the shortcuts below:

| Keybind | Action |
| :--- | :--- |
| `Alt + Space` | Open App Launcher (Flow Launcher / Rofi replacement) |
| `Alt + T` | Open Terminal |
| `Alt + E` | Open File Explorer |
| `Alt + B` | Open Web Browser |
| `Alt + Q` | Close active window |
| `Alt + F` | Toggle Fullscreen |
| `Alt + Space` | Toggle Floating window |
| `Alt + H / J / K / L` | Focus Left / Down / Up / Right |
| `Alt + Shift + H / J / K / L` | Move / Swap window direction |
| `Ctrl + Alt + H / J / K / L` | Resize window |
| `Alt + 1` - `9` | Switch Workspaces |
| `Alt + Shift + 1` - `9` | Move window to Workspace |
| `Alt + Shift + P` | Pause / Unpause tiling mode |
| `Alt + Shift + E` | Exit WM completely |

---

## 🛠 Included Configurations
- `glazewm-config.yaml`: GlazeWM keybindings, window rules, and gap settings.
- `zebar-config.yaml` & `zebar-waybar.html`: Glassmorphic status bar replicating Waybar.
- `toggle_desktop_mode.bat`: 1-click switcher between normal Windows and Rice mode.
