#!/bin/bash

current=$(tuned-adm active | awk '{print $4}')

case "$current" in
    "desktop"|"throughput-performance"|"accelerator-performance")
        icon="󰓅" ;;
    "powersave"|"laptop-battery-powersave")
        icon="󰌪" ;;
    *)
        icon="󰾆" ;;
esac

printf '{"text": "<span font=\\"15\\">%s</span>&#8194;<span rise=\\"3000\\">%s</span>", "tooltip": "Perfil: %s"}\n' "$icon" "$current" "$current"