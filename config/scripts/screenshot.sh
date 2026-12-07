#!/usr/bin/env bash
set -euo pipefail

PICTURES_DIR="$(xdg-user-dir PICTURES 2>/dev/null || true)"
SAVE_DIR="${PICTURES_DIR:-$HOME/Pictures}/Screenshots"

mkdir -p "$SAVE_DIR"

FILENAME="$SAVE_DIR/screenshot_$(date +'%Y-%m-%d_%H-%M-%S').png"

case "${1:-region}" in
    region)
        GEOM=$(slurp) || exit 0
        grim -g "$GEOM" - | tee "$FILENAME" | wl-copy --type image/png
        ;;
    full)
        grim - | tee "$FILENAME" | wl-copy --type image/png
        ;;
    *)
        echo "Uso: $0 [region|full]" >&2
        exit 1
        ;;
esac

notify-send -a "Screenshot" -i "$FILENAME" "Captura guardada" "Copiada al portapapeles y guardada en $FILENAME"
