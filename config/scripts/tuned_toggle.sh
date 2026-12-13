#!/bin/bash

read -r current < /etc/tuned/active_profile 2>/dev/null
current=${current//[[:space:]]/}

case "$current" in
    balanced)
        next="desktop"
        label="Desktop (performance)"
        ;;
    desktop)
        next="powersave"
        label="Powersave (battery saving)"
        ;;
    *)
        next="balanced"
        label="Balanced"
        ;;
esac

if tuned-adm profile "$next" >/dev/null 2>&1; then
    notify-send "TuneD" "Profile: $label" -t 2000
else
    notify-send "TuneD" "Failed to switch to $label" -t 2000
fi

pkill -RTMIN+9 -x waybar
