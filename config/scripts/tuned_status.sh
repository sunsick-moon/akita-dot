#!/bin/bash

read -r profile < /etc/tuned/active_profile 2>/dev/null
profile=${profile//[[:space:]]/}

if [ -z "$profile" ]; then
    profile=$(LC_ALL=C tuned-adm active 2>/dev/null | awk '{print $NF}')
fi

[ -z "$profile" ] && profile="unknown"

case "$profile" in
    desktop)
        icon="󰓅"
        display="Desktop"
        ;;
    throughput-performance)
        icon="󰓅"
        display="Throughput Performance"
        ;;
    accelerator-performance)
        icon="󰓅"
        display="Accelerator Performance"
        ;;
    powersave)
        icon="󰌪"
        display="Powersave"
        ;;
    laptop-battery-powersave)
        icon="󰌪"
        display="Laptop Battery Powersave"
        ;;
    balanced)
        icon="󰾆"
        display="Balanced"
        ;;
    *)
        icon="󰾆"
        display="${profile^}"
        ;;
esac

text="<span font='15'>$icon</span>&#8194;<span rise='3000'>$display</span>"
printf '{"text": "%s", "tooltip": "Profile: %s"}\n' "$text" "$display"
