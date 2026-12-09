#!/usr/bin/env bash

while true; do
    IFACE=$(ip route get 1.1.1.1 2>/dev/null |
        awk '{for(i=1;i<=NF;i++) if($i=="dev"){print $(i+1);exit}}')

    if [[ -z "$IFACE" || ! -r "/sys/class/net/$IFACE/statistics/rx_bytes" ]]; then
        printf '{"text":"NET OFF","tooltip":"No active network"}\n'
        sleep 2
        continue
    fi

    RX1=$(cat "/sys/class/net/$IFACE/statistics/rx_bytes")
    TX1=$(cat "/sys/class/net/$IFACE/statistics/tx_bytes")
    sleep 1
    RX2=$(cat "/sys/class/net/$IFACE/statistics/rx_bytes")
    TX2=$(cat "/sys/class/net/$IFACE/statistics/tx_bytes")

    RX=$(( (RX2 - RX1) ))
    TX=$(( (TX2 - TX1) ))

    format_speed() {
        awk -v n="$1" 'BEGIN {
            if (n >= 1048576) printf "%6.1f MB/s", n/1048576
            else if (n >= 1024) printf "%6.1f KB/s", n/1024
            else printf "%6d B/s  ", n
        }'
    }

    DOWN=$(format_speed "$RX")
    UP=$(format_speed "$TX")
    IP=$(ip -4 -o addr show "$IFACE" 2>/dev/null |
        awk '{print $4}' | cut -d/ -f1)

    # Fixed-width numeric fields prevent most visible resizing.
    printf '{"text":"↓%s ↑%s","tooltip":"Interface: %s\\nIP: %s\\nDownload: %s\\nUpload: %s"}\n' \
        "$DOWN" "$UP" "$IFACE" "${IP:-N/A}" "$DOWN" "$UP"
done
