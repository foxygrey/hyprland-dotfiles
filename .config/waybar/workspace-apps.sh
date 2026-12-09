#!/usr/bin/env bash
while true; do
    if command -v jq >/dev/null 2>&1 &&
       command -v hyprctl >/dev/null 2>&1; then
        WS=$(hyprctl activeworkspace -j 2>/dev/null | jq -r '.id // empty')
        if [[ -n "$WS" ]]; then
            APPS=$(hyprctl clients -j 2>/dev/null |
                jq -r --argjson ws "$WS" '
                  [.[] | select(.workspace.id == $ws)
                   | (.class // .initialClass // .title // "App")]
                  | unique | join(" · ")
                ')
        else
            APPS=""
        fi
        APPS=${APPS:-"No apps"}
        APPS=${APPS//\\/\\\\}
        APPS=${APPS//\"/\\\"}
        printf '{"text":"%s","tooltip":"Applications on workspace %s"}\n' "$APPS" "${WS:-?}"
    else
        printf '{"text":"Apps","tooltip":"Requires hyprctl and jq"}\n'
    fi
    sleep 2
done
