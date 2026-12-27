<h1 align="left">📸 Screenshots</h1>

<p align="center">
  <img width="100%" alt="20261226_22h16m47s_grim" src="https://github.com/user-attachments/assets/386619bb-4889-4512-abd0-b551d24c5138" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_22h17m00s_grim" src="https://github.com/user-attachments/assets/71fa3373-a748-48a0-8be2-7a4da846f77a" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_22h17m12s_grim" src="https://github.com/user-attachments/assets/b9c2be58-6b23-4885-a380-f1eee9359c88" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_22h17m28s_grim" src="https://github.com/user-attachments/assets/b319cead-3bd1-4f36-9d52-eec5e998f19f" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_21h19m41s_grim" src="https://github.com/user-attachments/assets/d099a8e3-653d-41c6-9606-7ab037c14cad" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_21h20m02s_grim" src="https://github.com/user-attachments/assets/08a7fcd2-3b7b-492c-aaf6-cc483338605c" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_21h20m03s_grim" src="https://github.com/user-attachments/assets/96417e5a-c15b-4107-ac66-78bc789b049d" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_22h53m33s_grim" src="https://github.com/user-attachments/assets/eb6de825-cfbe-4839-bbd5-cef3b13906c2" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_21h23m43s_grim" src="https://github.com/user-attachments/assets/0b42853f-4d65-44da-b62a-20015dd66339" />
</p>
<br>

<p align="center">
  <img width="100%" alt="20261226_22h13m53s_grim" src="https://github.com/user-attachments/assets/132631a8-7158-4a0b-b7f4-54b0f4c507d4" />
</p>

---

### 🧩 Included Programs & Stack

| Category | Software / Theme |
| :--- | :--- |
| **Window Manager** | Sway (`sway`, `swaybg`, `swaylock`, `swayidle`) |
| **Status Bar** | Waybar (with theme switcher) |
| **App Launcher** | Rofi |
| **Terminal** | Alacritty |
| **File Manager** | Thunar |
| **Shell & Prompt** | Zsh, Oh-My-Zsh, Oh-My-Posh, Fastfetch |
| **GTK & Appearance** | `nwg-look`, `besgnulinux-dark-black` |
| **Icons & Cursor** | `Nordic-Slot-Dark-Icons`, `Moga-Black` |
| **Utilities & Fonts** | `grim`, `playerctl`, `brightnessctl`, `bluez`, `nano` (`.nanorc`), Nerd Fonts |

---

### 🚀 Installation

1. Clone the repository:
```bash
git clone https://github.com/AntonIT228/Sway-dotfiles.git
cd Sway-dotfiles
```

2. Run the installer:
```bash
chmod +x install.sh
./install.sh
```

> **Note:** Existing configs are backed up to `~/.config_backup_*`. Wallpapers are set manually via <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>W</kbd>.

---

### ⌨️ Keybinds

#### Basics & Scripts
| Keybind | Function |
| :--- | :--- |
| <kbd>Super</kbd> + <kbd>Enter</kbd> | Launch terminal (`alacritty`) |
| <kbd>Super</kbd> + <kbd>W</kbd> | Kill focused window |
| <kbd>Super</kbd> + <kbd>R</kbd> | Open Rofi (`rofi -show drun`) |
| <kbd>Super</kbd> + <kbd>X</kbd> | Open powermenu (`powermenu.sh`) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>W</kbd> | Change wallpaper (`change-wallpaper.sh`) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>S</kbd> | Switch Waybar theme (`waybar-theme-switch`) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>C</kbd> | Reload Sway config |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>E</kbd> | Exit Sway |

#### Navigation & Workspaces
| Keybind | Function |
| :--- | :--- |
| <kbd>Super</kbd> + <kbd>H</kbd>/<kbd>J</kbd>/<kbd>K</kbd>/<kbd>L</kbd> or <kbd>←</kbd>/<kbd>↓</kbd>/<kbd>↑</kbd>/<kbd>→</kbd> | Move focus |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>H</kbd>/<kbd>J</kbd>/<kbd>K</kbd>/<kbd>L</kbd> or <kbd>←</kbd>/<kbd>↓</kbd>/<kbd>↑</kbd>/<kbd>→</kbd> | Move focused window |
| <kbd>Super</kbd> + <kbd>1</kbd>–<kbd>9</kbd>, <kbd>0</kbd> | Switch to workspace 1–10 |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>1</kbd>–<kbd>9</kbd>, <kbd>0</kbd> | Move focused window to workspace 1–10 |

#### Layout, Scratchpad & Resize
| Keybind | Function |
| :--- | :--- |
| <kbd>Super</kbd> + <kbd>B</kbd> / <kbd>V</kbd> | Split horizontal / vertical |
| <kbd>Super</kbd> + <kbd>S</kbd> / <kbd>Q</kbd> / <kbd>E</kbd> | Layout stacking / tabbed / toggle split |
| <kbd>Super</kbd> + <kbd>F</kbd> | Toggle fullscreen |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>F</kbd> | Toggle floating mode |
| <kbd>Super</kbd> + <kbd>Ctrl</kbd> + <kbd>Space</kbd> | Swap focus between tiling and floating |
| <kbd>Super</kbd> + <kbd>A</kbd> | Focus parent container |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>-</kbd> | Move window to scratchpad |
| <kbd>Super</kbd> + <kbd>-</kbd> | Show / cycle scratchpad window |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>R</kbd> | Resize mode (`H`/`J`/`K`/`L` or arrows, <kbd>Enter</kbd>/<kbd>Esc</kbd> to exit) |

#### Media, Brightness & Screenshots
| Keybind | Function |
| :--- | :--- |
| <kbd>XF86AudioMute</kbd> / <kbd>LowerVolume</kbd> / <kbd>RaiseVolume</kbd> | Volume mute / down / up (`pactl`) |
| <kbd>XF86AudioMicMute</kbd> | Microphone mute / unmute |
| <kbd>XF86AudioPlay</kbd> / <kbd>Pause</kbd> / <kbd>Prev</kbd> / <kbd>Next</kbd> / <kbd>Stop</kbd> | Media playback controls (`playerctl`) |
| <kbd>XF86MonBrightnessDown</kbd> / <kbd>BrightnessUp</kbd> | Brightness `-5%` / `+5%` (`brightnessctl`) |
| <kbd>Print</kbd> | Take screenshot (`grim`) |

> **Mouse:** Hold <kbd>Super</kbd> + **Left Click** to drag windows, and <kbd>Super</kbd> + **Right Click** to resize them.

---

### 🎨 Terminal Theme Switcher (Oh-My-Posh)

You can quickly switch the Oh-My-Posh color palette straight from the terminal using aliases:

---

### 🎨 Terminal Theme Switcher (Oh-My-Posh)

You can quickly switch the Oh-My-Posh color palette straight from the terminal using aliases (saved to `~/.cache/posh_palette`):

| Command | Theme / Palette |
| :--- | :--- |
| `p-gruv` | Gruvbox |
| `p-mono` | Mono *(default)* |
| `p-drac` | Dracula |
| `p-ever` | Everforest |
| `p-sol` | Solarized |
| `p-nord` | Nord |
| `p-rose` | Rosé Pine |
| `p-zen` | Zenburn |
| `p-stealth` | Stealth |
| `p-wint` | Winter |
