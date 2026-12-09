#!/usr/bin/env bash
set -u

THEME="$HOME/.config/rofi/config.rasi"

rofi_menu() {
    rofi -dmenu -i -p "Wi-Fi" -theme "$THEME" "$@"
}

notify() {
    command -v notify-send >/dev/null 2>&1 &&
        notify-send "Wi-Fi" "$1" || true
}

if ! nmcli radio wifi | grep -q enabled; then
    choice=$(printf 'Turn Wi-Fi on\nCancel\n' | rofi_menu) || exit 0
    if [[ "$choice" == "Turn Wi-Fi on" ]]; then
        nmcli radio wifi on
        sleep 2
    else
        exit 0
    fi
fi

while true; do

    mapfile -t rows < <(
        nmcli -t -f IN-USE,SSID,SIGNAL,SECURITY device wifi list --rescan no 2>/dev/null |
        awk 'NF'
    )

    labels=()
    ssids=()
    security=()

    for row in "${rows[@]}"; do
        active="${row%%:*}"
        rest="${row#*:}"
        ssid="${rest%%:*}"
        rest="${rest#*:}"
        signal="${rest%%:*}"
        sec="${rest#*:}"

        # Ignore nameless access points
        [[ -n "$ssid" ]] || continue

        marker="  "
        [[ "$active" == "*" ]] && marker="✓ "

        if [[ "$signal" -ge 80 ]]; then
            bars="▂▄▆█"
        elif [[ "$signal" -ge 60 ]]; then
            bars="▂▄▆"
        elif [[ "$signal" -ge 35 ]]; then
            bars="▂▄"
        else
            bars="▂"
        fi

        protection="Open"
        [[ -n "$sec" ]] && protection="Locked"

        labels+=("$marker$ssid  ·  $bars  $signal%  ·  $protection")
        ssids+=("$ssid")
        security+=("$sec")
    done

    menu=("⟳  Rescan networks" "Disconnect Wi-Fi" "Cancel")
    menu+=("${labels[@]}")

    choice=$(printf '%s\n' "${menu[@]}" | rofi_menu) || exit 0

    case "$choice" in
        "⟳  Rescan networks")
            nmcli device wifi rescan >/dev/null 2>&1 || true
            sleep 2
            continue
            ;;
        "Disconnect Wi-Fi")
            nmcli device disconnect "$(nmcli -t -f DEVICE,TYPE device status |
                awk -F: '$2=="wifi"{print $1; exit}')" &&
                notify "Disconnected" || notify "Could not disconnect"
            exit 0
            ;;
        "Cancel"|"")
            exit 0
            ;;
    esac

    selected=-1
    for i in "${!labels[@]}"; do
        if [[ "$choice" == "${labels[$i]}" ]]; then
            selected=$i
            break
        fi
    done

    [[ "$selected" -ge 0 ]] || continue

    ssid="${ssids[$selected]}"
    sec="${security[$selected]}"

    if [[ -z "$sec" || "$sec" == "--" ]]; then
        if nmcli --wait 20 device wifi connect "$ssid"; then
            notify "Connected to $ssid"
        else
            notify "Connection failed: $ssid"
        fi
        exit 0
    fi

    password=$(printf 'Connect\nCancel\n' |
        rofi_menu -mesg "Network: $ssid" -filter "Connect") || exit 0

    [[ "$password" == "Connect" ]] || exit 0

    password=$(rofi -dmenu -password -p "Password for $ssid" \
        -theme "$THEME") || exit 0

    if nmcli --wait 25 device wifi connect "$ssid" password "$password"; then
        notify "Connected to $ssid"
    else
        notify "Connection failed. Check the password or try again."
    fi
    exit 0
done
