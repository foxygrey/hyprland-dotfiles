#!/usr/bin/env bash
while true; do
    if nmcli -t -f DEVICE,STATE device 2>/dev/null |
        grep -qE ':(connected|connected \(externally\))$'; then
        NAME=$(nmcli -t -f NAME connection show --active 2>/dev/null |
            head -n1 | sed 's/"/\\"/g')
        printf '{"text":"NET","tooltip":"Connected: %s\\nClick to open network settings"}\n' "${NAME:-Connected}"
    else
        printf '{"text":"NET","tooltip":"No active network connection\\nClick to open network settings"}\n'
    fi
    sleep 5
done
