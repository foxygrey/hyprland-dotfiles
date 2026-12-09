#!/usr/bin/env bash

keymap=$(hyprctl devices -j 2>/dev/null | jq -r '
  [.keyboards[] | select(.main == true) | .active_keymap][0] // ""
' 2>/dev/null)

case "$keymap" in
    *Persian*|*Iranian*)
        echo "FA"
        ;;
    *English*|*US*)
        echo "EN"
        ;;
    *)
        echo "${keymap:---}"
        ;;
esac
