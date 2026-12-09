#!/bin/bash

wifi=$(LC_ALL=C nmcli -t --escape no \
    -f ACTIVE,SSID,SIGNAL \
    device wifi list ifname wlp2s0 --rescan no 2>/dev/null |
    grep '^yes:' | head -n1)

if [[ -n "$wifi" ]]; then
    wifi="${wifi#yes:}"
    ssid="${wifi%:*}"
    signal="${wifi##*:}"

    printf 'WiFi %s %s%%\n' "$ssid" "$signal"
elif [[ "$(nmcli -g GENERAL.STATE device show wlp2s0)" == 100* ]]; then
    echo "WiFi Connected"
else
    echo "WiFi Disconnected"
fi
