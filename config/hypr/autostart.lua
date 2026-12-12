local Apps = require("app_vars")

---- Autostart ----
hl.on("hyprland.start", function()
    -- Apps and daemons (UWSM)
    --hl.exec_cmd(Apps.terminal)
    hl.exec_cmd(Apps.statusbar)
    hl.exec_cmd(Apps.notify)
    hl.exec_cmd(Apps.idle)
    hl.exec_cmd(Apps.clip_text)
    hl.exec_cmd(Apps.clip_img)
    hl.exec_cmd(Apps.clamshell)
    hl.exec_cmd(Apps.jamesdsp)
    hl.exec_cmd(Apps.hyprsunset)

    -- Wallpaper and GTK
    hl.exec_cmd("uwsm app -s b -- waypaper --restore")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
end)
