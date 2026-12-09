# Fedora Hyprland Dotfiles

My personal Fedora 44 and Hyprland desktop environment.

## Features

- Hyprland Lua configuration
- Lightweight Waybar with custom Python modules
- Black Clover lockscreen
- Alacritty with Vi Mode
- Rofi application launcher and quick settings
- SwayNotificationCenter
- Power-aware desktop effects
- Persian and English keyboard layouts
- Dual-monitor configuration

## Restore

    git clone https://github.com/foxygrey/hyprland-dotfiles.git
    cd hyprland-dotfiles
    bash restore.sh

Existing configurations are backed up automatically.

## Compatibility

Developed on Fedora 44 with Hyprland 0.57.2.

Monitor positions, Wi-Fi interfaces and authentication
settings may require machine-specific adjustments.

The custom hyprlock-password PAM module must be
configured separately before using fingerprint login.

## Packages

packages.txt contains an inventory of installed RPM packages.
It is a reference, not an automatic installation list.

## Related project

[Black Clover Hyprlock](https://github.com/foxygrey/black-clover-hyprlock)

## Credits

Wallpapers and artwork belong to their respective owners.
