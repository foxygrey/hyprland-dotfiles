#!/bin/bash

export LC_ALL=C

iface=$(nmcli -t --escape no -f DEVICE,TYPE,STATE device status |
    awk -F: '$2=="wifi" && $3=="connected"{print $1; exit}')

if [[ -n "$iface" ]]; then
    wifi=$(nmcli -t --escape no -f ACTIVE,SSID,SIGNAL \
        device wifi list ifname "$iface" --rescan no |
        grep '^yes:' | head -n1)

    if [[ -n "$wifi" ]]; then
        wifi="${wifi#yes:}"
        printf 'WiFi %s %s%%\n' "${wifi%:*}" "${wifi##*:}"
    else
        echo "WiFi Connected"
    fi
else
    echo "WiFi Disconnected"
fi
