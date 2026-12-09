#!/usr/bin/env bash

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

mkdir -p "$BACKUP" "$HOME/.config"

for dir in hypr waybar alacritty rofi swaync; do
    [[ -d "$SRC/.config/$dir" ]] || continue

    if [[ -d "$HOME/.config/$dir" ]]; then
        cp -a "$HOME/.config/$dir" "$BACKUP/"
    fi

    cp -a "$SRC/.config/$dir" "$HOME/.config/"
    echo "Restored: $dir"
done

echo "Backup: $BACKUP"
echo "Restore completed."
echo "Review monitor, network and PAM settings before locking or reloading."
