#!/bin/bash

for bat in /sys/class/power_supply/BAT*; do
    [ -r "$bat/capacity" ] || continue

    capacity=$(<"$bat/capacity")
    status=$(<"$bat/status")

    case "$status" in
        Charging) echo "Bat ${capacity}%" ;;
        Full) echo "Bat ${capacity}%" ;;
        *) echo "Bat ${capacity}%" ;;
    esac

    exit 0
done
