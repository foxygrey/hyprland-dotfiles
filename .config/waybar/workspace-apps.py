#!/usr/bin/env python3

import os
import json
import socket
import subprocess

from pathlib import Path


def hypr(command):
    return json.loads(subprocess.check_output(
        ["hyprctl", "-j", command],
        stderr=subprocess.DEVNULL,
        timeout=2
    ))


def update():
    try:
        ws = hypr("activeworkspace")["id"]
        clients = hypr("clients")

        apps = sorted({
            c.get("class")
            or c.get("initialClass")
            or c.get("title")
            or "App"
            for c in clients
            if c.get("workspace", {}).get("id") == ws
        })

        print(json.dumps({
            "text": " · ".join(apps) or "No apps",
            "tooltip": f"Applications on workspace {ws}"
        }, ensure_ascii=False), flush=True)

    except (OSError, ValueError, KeyError,
            subprocess.SubprocessError):
        pass


events = {
    "workspace",
    "focusedmon",
    "openwindow",
    "closewindow",
    "movewindow",
    "moveworkspace",
    "windowtitle",
    "activespecial",
    "configreloaded"
}

path = (
    Path(os.environ["XDG_RUNTIME_DIR"])
    / "hypr"
    / os.environ["HYPRLAND_INSTANCE_SIGNATURE"]
    / ".socket2.sock"
)

with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as sock:
    sock.connect(str(path))

    update()

    with sock.makefile("r", encoding="utf-8") as stream:
        for line in stream:
            event = line.split(">>", 1)[0]

            if event in events:
                update()
