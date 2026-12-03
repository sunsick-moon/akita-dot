#!/usr/bin/env bash
set -euo pipefail

TMP_IMG="/tmp/last-screenshot.png"

case "${1:-region}" in
    region)
        GEOM=$(slurp) || exit 0
        grim -g "$GEOM" - | tee "$TMP_IMG" | wl-copy --type image/png
        ;;
    full)
        grim - | tee "$TMP_IMG" | wl-copy --type image/png
        ;;
esac

notify-send -a "Screenshot" -i "$TMP_IMG" "Captura en portapapeles" "Copiada en RAM y lista para pegar"