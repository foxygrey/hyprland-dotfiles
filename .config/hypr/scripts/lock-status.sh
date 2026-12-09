#!/bin/bash

DIR="$HOME/.config/hypr/scripts"

bat=$("$DIR/lock-battery.sh")
wifi=$("$DIR/lock-network.sh")
notif=$("$DIR/lock-notify.sh")

printf '%s   ·   %s   ·   %s\n' "$bat" "$wifi" "$notif" |
    sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g'
