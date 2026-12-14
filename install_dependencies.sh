#!/bin/bash
set -e

if [[ $EUID -eq 0 ]]; then
    echo "No ejecutes este script como root/con sudo directamente." >&2
    echo "Ejecútalo como tu usuario normal; se te pedirá la contraseña cuando haga falta." >&2
    exit 1
fi

install_packages() {
    local pkgs=(
        # Hyprland Ecosystem
        hypridle hyprlock hyprpaper hyprpolkitagent hyprshutdown
        hyprland-qt-support xdg-desktop-portal-hyprland xdg-desktop-portal-gtk hyprsunset

        # Audio
        pipewire pipewire-alsa pipewire-pulse realtime-privileges wireplumber pavucontrol

        # Applications and Utilities
        ark bat dolphin dos2unix eza fastfetch fish git gnome-themes-extra
        grim jq kitty libappindicator mako matugen nautilus
        networkmanager nvim reflector slurp superfile uwsm waybar
        waypaper wl-clipboard wofi cliphist wl-clipboard git nano librsvg man kanshi flatpak kvantum breeze

        # Multimedia Keys, Brightness, and Media Players
        brightnessctl playerctl swayimg

        # GTK and Qt Theming
        adw-gtk-theme qt5-wayland qt6-wayland qt6ct papirus-icon-theme

        # Fonts
        noto-fonts noto-fonts-emoji ttf-jetbrains-mono-nerd ttf-nerd-fonts-symbols inter-font

        # Miscellaneous
        xdg-user-dirs gnome-keyring libsecret fuse2 fuse3 flatseal
    )

    local failed=()

    for pkg in "${pkgs[@]}"; do
        if sudo pacman -S --noconfirm --needed "$pkg"; then
            echo "Instalado: $pkg"
        else
            echo "Falló: $pkg"
            failed+=("$pkg")
        fi
    done

    if [[ ! -d "$HOME/.config/nvim" ]]; then
        git clone https://github.com/LazyVim/starter "$HOME/.config/nvim"
        rm -rf "$HOME/.config/nvim/.git"
    else
        echo "Aviso: ~/.config/nvim ya existe, se omite el clone de LazyVim."
    fi

    if ((${#failed[@]})); then
        echo
        echo "Paquetes que fallaron:"
        printf ' - %s\n' "${failed[@]}"
        return 1
    fi

    echo "Todos los paquetes se instalaron correctamente."
}

install_optional() {
    local label="$1" pkg="$2"

    if pacman -Qq "$pkg" &>/dev/null; then
        echo "$label ya está instalado ($pkg), se omite."
        return 0
    fi

    local r
    read -r -p "$label no se encontró en el sistema. ¿Instalar $pkg? (s/N): " r
    case "${r,,}" in
        s | si | sí)
            if sudo pacman -S --noconfirm --needed "$pkg"; then
                echo "Instalado: $pkg"
                return 0
            else
                echo "Falló: $pkg"
                return 1
            fi
            ;;
        *)
            echo "Omitiendo instalación de $label."
            return 0
            ;;
    esac
}

install_fish_plugins() {
    if ! command -v fish &>/dev/null; then
        echo "Aviso: fish no está instalado, se omiten sus plugins."
        return
    fi

    if ! fish -c 'type -q fisher' &>/dev/null; then
        echo "Instalando fisher (gestor de plugins de fish)..."
        fish -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher' \
            || { echo "Falló la instalación de fisher."; return 1; }
    fi

    echo "Instalando plugins de fish (pure, done)..."
    fish -c 'fisher install pure-fish/pure jorgebucaran/done' \
        || echo "Aviso: no se pudieron instalar los plugins de fish (pure/done)."
}

read -r -p "¿Actualizar sistema antes de instalar? (s/N): " r

case "${r,,}" in
    s | si | sí)
        echo "Actualizando sistema..."
        sudo pacman -Syu --noconfirm
        ;;
    *)
        echo "Instalando sin actualizar..."
        ;;
esac

install_packages || echo "Aviso: algunos paquetes fallaron, revisa el listado de arriba."

echo
install_optional "Hyprland" hyprland

echo
if install_optional "SDDM" sddm; then
    if pacman -Qq sddm &>/dev/null; then
        read -r -p "¿Habilitar SDDM como gestor de sesión (systemctl enable sddm)? (s/N): " r
        case "${r,,}" in
            s | si | sí) sudo systemctl enable sddm.service ;;
            *) echo "Omitiendo habilitación de SDDM." ;;
        esac
    fi
fi

echo
install_fish_plugins
