#!/usr/bin/env bash
set -u

ROFI="$HOME/.config/rofi/config.rasi"
WIFI="$HOME/.config/waybar/wifi-menu.sh"

choose() {
    printf '%s\n' \
      "Wi-Fi networks" \
      "Bluetooth: toggle power" \
      "Audio: toggle mute" \
      "Open sound settings" \
      "Open system settings" \
      "Notification history" \
      "Calendar" \
      "Cancel" |
      rofi -dmenu -i -p "Quick Settings" -theme "$ROFI"
}

case "$(choose)" in
  "Wi-Fi networks")
    if [ -x "$WIFI" ]; then
      "$WIFI"
    else
      nm-connection-editor 2>/dev/null ||
        gnome-control-center wifi 2>/dev/null || true
    fi
    ;;
  "Bluetooth: toggle power")
    if ! bluetoothctl show >/dev/null 2>&1; then
      rofi -e "Bluetooth controller is unavailable." -theme "$ROFI"
      exit 0
    fi

    STATE="$(bluetoothctl show 2>/dev/null |
      awk '/Powered:/ {print $2; exit}')"

    if [ "$STATE" = "yes" ]; then
      bluetoothctl power off
    else
      bluetoothctl power on
    fi
    ;;
  "Audio: toggle mute")
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    ;;
  "Open sound settings")
    gnome-control-center sound >/dev/null 2>&1 &
    ;;
  "Open system settings")
    gnome-control-center >/dev/null 2>&1 &
    ;;
  "Notification history")
    swaync-client -t
    ;;
  "Calendar")
    gnome-calendar >/dev/null 2>&1 &
    ;;
esac
