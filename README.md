# Fedora Hyprland Dotfiles

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/Global-English-238636?style=for-the-badge" alt="English"></a>
  <a href="README.fa.md"><img src="https://img.shields.io/badge/Language-%D9%81%D8%A7%D8%B1%D8%B3%DB%8C-555555?style=for-the-badge" alt="فارسی"></a>
</p>

My daily desktop setup on Fedora 44 and Hyprland 0.57.2.
Minimal layout, custom scripts and power-aware effects.

## Setup

| Component | Application |
|---|---|
| Compositor | Hyprland (Lua) |
| Terminal | Alacritty |
| Bar | Waybar |
| Launcher | Rofi |
| Lock / Idle | Hyprlock / Hypridle |
| Wallpaper | Hyprpaper |
| Notifications | SwayNC |

## Installation

```sh
git clone https://github.com/foxygrey/hyprland-dotfiles.git
cd hyprland-dotfiles
```

Install the applications listed above, along with Python 3,
NetworkManager, brightnessctl, playerctl, grim, slurp,
wl-clipboard, wpctl and hyprpolkitagent.

Review `system/pam/hyprlock-password` and configure the
required PAM service before installation.

```sh
bash install.sh
```

The installer backs up existing configs.
It does not install packages or modify system files.

## Keybindings

`Super` is the Windows key.

| Shortcut | Action |
|---|---|
| `Super + Enter` | Terminal |
| `Super + D` | App launcher |
| `Super + Q` | Close window |
| `Super + F` | Fullscreen |
| `Super + Shift + Space` | Toggle floating |
| `Super + Space` | Switch keyboard layout |
| `Super + L` | Lock screen |
| `Super + Shift + E` | Power menu |
| `Super + Arrow` | Focus window |
| `Super + Shift + Arrow` | Move window |
| `Super + Tab` | Cycle tiled/floating focus |
| `Super + 1–9 / 0` | Workspaces 1–10 |
| `Super + Shift + 1–9 / 0` | Move to workspace |
| `Super + E` | Toggle split |
| `Super + W` | Toggle window group |
| `Super + [ / ]` | Cycle grouped windows |
| `Super + -` | Toggle scratchpad |
| `Super + Shift + -` | Send to scratchpad |
| `Super + R` | Resize mode |
| `Esc / Enter` | Exit resize mode |
| `Print` | Area screenshot |
| `Super + Print` | Full screenshot |
| `Super + Shift + C / R` | Reload config |
| `Super + Left mouse` | Drag window |
| `Super + Right mouse` | Resize window |

Use arrow keys in resize mode.
Media and brightness keys are also supported.

## Alacritty

| Shortcut | Action |
|---|---|
| `Ctrl + Shift + C / V` | Copy / Paste |
| `Ctrl + Shift + F / B` | Search forward / backward |
| `Ctrl + Shift + Space` | Toggle Vi mode |
| `Ctrl + Shift + A` | Select-all binding |
| `Ctrl + = / - / 0` | Font size |
| `Shift + Home / End` | Scroll to top / bottom |

## Notes

- Screenshots are saved to `~/Pictures/Screenshots`.
- Blur and shadows are disabled on battery power.
- Click the Waybar clock to open notifications.
- Click system indicators to open quick settings.
- Monitor and keyboard settings may need adjustment.
- `packages.txt` is an RPM inventory, not an install list.

## Related

[Black Clover Hyprlock](https://github.com/foxygrey/black-clover-hyprlock)

Wallpaper rights belong to their respective owners.
