#!/bin/bash

count="$(swaync-client -c 2>/dev/null)"

if [ -z "$count" ]; then
    echo "Notifs N/A"
    exit 0
fi

if [ "$count" -gt 0 ] 2>/dev/null; then
    echo "${count} Notifs"
else
    echo "0 Notifs"
fi
