#!/usr/bin/env bash

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

if [[ ! -f /etc/pam.d/hyprlock-password ]]; then
    echo "Missing custom PAM module. Review system/pam/ first."
    exit 1
fi

mkdir -p "$BACKUP" "$HOME/.config"

for dir in hypr waybar alacritty rofi swaync; do
    [[ -d "$SRC/.config/$dir" ]] || continue

    if [[ -d "$HOME/.config/$dir" ]]; then
        cp -a "$HOME/.config/$dir" "$BACKUP/"
    fi

    cp -a "$SRC/.config/$dir" "$HOME/.config/"
    echo "Installed: $dir"
done

echo "Backup: $BACKUP"
echo "Installation completed."
echo "Review monitor, network and PAM settings before locking or reloading."
