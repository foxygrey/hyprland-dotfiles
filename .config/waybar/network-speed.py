#!/usr/bin/env python3

import json
import time
import subprocess
from pathlib import Path


def get_route():
    try:
        routes = json.loads(subprocess.check_output(
            ["ip", "-j", "-4", "route", "get", "1.1.1.1"],
            stderr=subprocess.DEVNULL,
            timeout=2
        ))

        route = routes[0]

        return (
            route.get("dev"),
            route.get("prefsrc", route.get("src", "N/A"))
        )

    except (OSError, ValueError, IndexError,
            subprocess.SubprocessError):
        return None, "N/A"


def read_stats(iface):
    path = Path("/sys/class/net") / iface / "statistics"

    return (
        int((path / "rx_bytes").read_text()),
        int((path / "tx_bytes").read_text())
    )


def speed(n):
    if n >= 1048576:
        return f"{n / 1048576:6.1f} MB/s"

    if n >= 1024:
        return f"{n / 1024:6.1f} KB/s"

    return f"{n:6.0f} B/s  "


iface = None
ip = "N/A"
previous = None
last_route = float("-inf")

while True:

    now = time.monotonic()

    if now - last_route >= 5:
        new_iface, ip = get_route()

        if new_iface != iface:
            previous = None

        iface = new_iface
        last_route = now

    try:
        if not iface:
            raise OSError("No network")

        rx, tx = read_stats(iface)
        now = time.monotonic()

        down = up = 0

        if previous:
            old_rx, old_tx, old_time = previous
            elapsed = max(now - old_time, 0.001)

            down = max(0, rx - old_rx) / elapsed
            up = max(0, tx - old_tx) / elapsed

        previous = (rx, tx, now)

        output = {
            "text": f"↓{speed(down)} ↑{speed(up)}",
            "tooltip": (
                f"Interface: {iface}\n"
                f"IP: {ip}\n"
                f"Download: {speed(down)}\n"
                f"Upload: {speed(up)}"
            )
        }

    except (OSError, ValueError):
        previous = None

        output = {
            "text": "NET OFF",
            "tooltip": "No active network"
        }

    print(json.dumps(output, ensure_ascii=False), flush=True)

    time.sleep(1)
