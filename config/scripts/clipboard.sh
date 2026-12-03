#!/usr/bin/env bash
set -euo pipefail

TMP_DIR="/tmp/cliphist-previews"
mkdir -p "$TMP_DIR"

SELECTED=$(cliphist list | gawk -v dir="$TMP_DIR" '
BEGIN { FS = "\t" }
{
    id = $1
    content = $2

    # 1. Imágenes crudas en portapapeles (capturas, navegador, etc.)
    if (match(content, /^\[\[ binary data ([0-9.]+ [A-Za-z]+) ([a-z0-9]+)( ([0-9]+x[0-9]+))? \]\]$/, m)) {
        img = dir "/" id ".png"
        if (system("[ -f \"" img "\" ]") != 0) {
            system("printf \"%s\\t\\n\" \"" id "\" | cliphist decode > \"" img "\"")
        }
        fmt = toupper(m[2])
        res = (m[4] != "") ? " · " m[4] : ""
        label = "Imagen " fmt res " (" m[1] ")"
        print "img:" img ":text:" label

    # 2. Archivos de imagen copiados desde Nautilus (file://)
    } else if (content ~ /^file:\/\/.*\.(png|jpg|jpeg|webp|gif|bmp)$/i) {
        path = content
        sub(/^file:\/\//, "", path)
        gsub(/%20/, " ", path)
        n = split(path, parts, "/")
        filename = parts[n]
        if (system("[ -f \"" path "\" ]") == 0) {
            print "img:" path ":text:" id "\t" filename
        } else {
            print $0
        }

    # 3. Texto normal
    } else {
        print $0
    }
}' | wofi --dmenu --allow-images --image-size=64 --prompt "Clipboard") || exit 0

[ -z "$SELECTED" ] && exit 0

if [[ "$SELECTED" =~ ^img:/tmp/cliphist-previews/([0-9]+)\.png:text: ]]; then
    printf '%s\t\n' "${BASH_REMATCH[1]}" | cliphist decode | wl-copy
elif [[ "$SELECTED" =~ ^img:.*:text:([0-9]+)$'\t' ]]; then
    printf '%s\t\n' "${BASH_REMATCH[1]}" | cliphist decode | wl-copy
else
    printf '%s\n' "$SELECTED" | cliphist decode | wl-copy
fi