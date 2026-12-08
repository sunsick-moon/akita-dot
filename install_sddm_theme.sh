#!/usr/bin/env bash
# install-sddm-theme.sh
# Installs the "gdm-minimal" SDDM theme and sets it as the active theme.
#
# The theme folder (gdm-minimal/) is expected next to this script.
# You can also pass its path explicitly.
#
# Usage:
#   ./install-sddm-theme.sh                      # install from ./gdm-minimal
#   ./install-sddm-theme.sh /path/to/gdm-minimal # install from a custom path
#   ./install-sddm-theme.sh --uninstall          # remove theme and config

set -euo pipefail

THEME_ID="gdm-minimal"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="/usr/share/sddm/themes/${THEME_ID}"
CONF_DIR="/etc/sddm.conf.d"
CONF_FILE="${CONF_DIR}/10-theme.conf"

info() { printf '\033[1;34m::\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33mwarning:\033[0m %s\n' "$*" >&2; }
die()  { printf '\033[1;31merror:\033[0m %s\n' "$*" >&2; exit 1; }

# Use sudo only when not already root
SUDO=""
if [[ $EUID -ne 0 ]]; then
    command -v sudo >/dev/null 2>&1 || die "this script needs root privileges and 'sudo' was not found"
    SUDO="sudo"
fi

uninstall() {
    info "Removing ${DEST_DIR}"
    $SUDO rm -rf "$DEST_DIR"
    if [[ -f "$CONF_FILE" ]]; then
        info "Removing ${CONF_FILE}"
        $SUDO rm -f "$CONF_FILE"
    fi
    info "Done. SDDM will use its default theme on next login screen."
}

install_theme() {
    local src="${1:-${SCRIPT_DIR}/${THEME_ID}}"

    [[ -d "$src" ]] || die "theme folder not found: ${src}"
    for f in Main.qml metadata.desktop theme.conf; do
        [[ -f "${src}/${f}" ]] || die "missing ${f} in ${src}"
    done

    command -v sddm >/dev/null 2>&1 || warn "'sddm' not found in PATH (sudo pacman -S sddm)"
    command -v sddm-greeter-qt6 >/dev/null 2>&1 || warn "'sddm-greeter-qt6' not found; this theme targets the Qt6 greeter"

    info "Installing theme to ${DEST_DIR}"
    $SUDO rm -rf "$DEST_DIR"
    $SUDO install -d -m 755 "$DEST_DIR"
    $SUDO cp -r "${src}/." "$DEST_DIR/"
    $SUDO find "$DEST_DIR" -type d -exec chmod 755 {} +
    $SUDO find "$DEST_DIR" -type f -exec chmod 644 {} +

    info "Setting it as the active theme (${CONF_FILE})"
    $SUDO install -d -m 755 "$CONF_DIR"
    printf '[Theme]\nCurrent=%s\n' "$THEME_ID" | $SUDO tee "$CONF_FILE" >/dev/null

    # Another file setting Current= could override ours
    local conflicts
    conflicts="$(grep -lsE '^[[:space:]]*Current[[:space:]]*=' /etc/sddm.conf "${CONF_DIR}"/*.conf 2>/dev/null \
        | grep -vxF "$CONF_FILE" || true)"
    if [[ -n "$conflicts" ]]; then
        warn "these files also set 'Current=' and may override the theme:"
        printf '    %s\n' $conflicts >&2
    fi

    info "Done. The theme will show up the next time the login screen appears (log out or reboot)."
    info "To preview it now:  sddm-greeter-qt6 --test-mode --theme ${DEST_DIR}"
}

case "${1:-}" in
    -h|--help) sed -n '3,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//' ;;
    -u|--uninstall) uninstall ;;
    *) install_theme "${1:-}" ;;
esac
