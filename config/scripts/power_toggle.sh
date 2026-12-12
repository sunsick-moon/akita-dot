#!/bin/bash

set -euo pipefail

STATE_DIR="${XDG_RUNTIME_DIR:-/tmp}"
STATE_FILE="$STATE_DIR/waybar-powermenu-state"
LOCK_FILE="$STATE_DIR/waybar-powermenu-state.lock"

ORDER=(logout lock reboot power sleep)

declare -A ICONS=(
    [logout]="󰍃"
    [lock]="󰌾"
    [reboot]="󰑓"
    [power]="󰐥"
    [sleep]="󰒲"
)

declare -A LABELS=(
    [logout]="Logout"
    [lock]="Lock"
    [reboot]="Reboot"
    [power]="Power off"
    [sleep]="Suspend"
)

declare -A COMMANDS=(
    [logout]="uwsm stop"
    [lock]="hyprlock"
    [reboot]="systemctl reboot"
    [power]="systemctl poweroff"
    [sleep]="systemctl suspend"
)

index_of() {
    local i
    for i in "${!ORDER[@]}"; do
        if [[ "${ORDER[$i]}" == "$1" ]]; then
            printf '%s' "$i"
            return 0
        fi
    done
    return 1
}

read_state() {
    local state=""
    if [[ -r "$STATE_FILE" ]]; then
        state=$(<"$STATE_FILE")
    fi
    if ! index_of "$state" >/dev/null; then
        state="${ORDER[0]}"
    fi
    printf '%s' "$state"
}

write_state() {
    printf '%s\n' "$1" > "$STATE_FILE"
}

refresh_waybar() {
    pkill -SIGRTMIN+8 -x waybar 2>/dev/null || true
}

cycle() {
    local step="$1" state idx count
    state=$(read_state)
    idx=$(index_of "$state")
    count=${#ORDER[@]}
    idx=$(( (idx + step + count) % count ))
    write_state "${ORDER[$idx]}"
}

run_action() {
    local -a argv
    read -r -a argv <<< "${COMMANDS[$1]}"
    exec "${argv[@]}"
}

case "${1:-}" in
    next | prev)
        step=1
        if [[ "$1" == "prev" ]]; then
            step=-1
        fi
        (
            flock -x 9
            cycle "$step"
        ) 9>"$LOCK_FILE"
        refresh_waybar
        ;;
    exec)
        run_action "$(read_state)"
        ;;
    *)
        state=$(read_state)
        printf '{"text": "<span font=\\"13\\">%s</span>", "tooltip": "%s\\nScroll to switch options"}\n' \
            "${ICONS[$state]}" "${LABELS[$state]}"
        ;;
esac
