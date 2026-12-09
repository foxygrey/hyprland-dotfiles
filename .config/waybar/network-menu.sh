#!/usr/bin/env bash
if command -v nm-connection-editor >/dev/null 2>&1; then
    nm-connection-editor
elif command -v gnome-control-center >/dev/null 2>&1; then
    gnome-control-center wifi
elif command -v ghostty >/dev/null 2>&1; then
    ghostty -e nmtui
elif command -v kitty >/dev/null 2>&1; then
    kitty nmtui
else
    notify-send "Network settings" "Install nm-connection-editor or use nmtui in a terminal."
fi
