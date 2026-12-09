#!/usr/bin/env bash
set -euo pipefail

mode="${1:-area}"
dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +'%Y-%m-%d_%H-%M-%S').png"

case "$mode" in
  area)
    geometry="$(slurp -d)" || exit 0
    grim -g "$geometry" "$file"
    ;;
  full)
    grim "$file"
    ;;
  *)
    echo "usage: $0 {area|full}" >&2
    exit 2
    ;;
esac

wl-copy < "$file"

if command -v notify-send >/dev/null 2>&1; then
  notify-send "Screenshot" "Saved and copied: $file"
fi
