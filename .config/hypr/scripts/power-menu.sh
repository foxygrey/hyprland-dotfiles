#!/usr/bin/env bash
set -euo pipefail

choice="$(
    printf '  Lock\n  Suspend\n  Logout\n  Reboot\n  Power off\n  Cancel\n' |
    rofi -dmenu \
        -i \
        -p "Power" \
        -theme ~/.config/rofi/config.rasi
)"

case "$choice" in
    *Lock) pidof hyprlock >/dev/null || hyprlock ;;
    *Suspend) systemctl suspend ;;
    *Logout)
        if command -v hyprshutdown >/dev/null 2>&1; then
            hyprshutdown
        else
            hyprctl dispatch 'hl.dsp.exit()'
        fi
        ;;
    *Reboot) systemctl reboot ;;
    *"Power off") systemctl poweroff ;;
    *) exit 0 ;;
esac
