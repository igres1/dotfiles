#!/usr/bin/env bash

selected=$(
    hyprctl -j clients | jq -r '
        .[] |
        select(.workspace.id != -1) |
        "[WS:\(.workspace.id)] \(.class) — \(.title) ::: \(.address)"
    ' | wofi --dmenu --prompt "Selecciona ventana"
)

[ -z "$selected" ] && exit 0

address="${selected##*::: }"

hyprctl dispatch focuswindow "address:$address"
