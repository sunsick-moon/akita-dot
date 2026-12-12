local colors = require("colors")
---- Windows and workspaces ----
hl.window_rule({
    match = { class = "^(spf|org\\.gnome\\.Nautilus|kittyfloat|xdg-desktop-portal-gtk|io\\.missioncenter\\.MissionCenter|swayimg|org\\.pulseaudio\\.pavucontrol|VirtualBoxVM)$" },
    float = true,
    center = true,
    border_size = 1,
    border_color = colors.active_border .. " " .. colors.inactive_border,
    opacity = "1 override 0.8 override",
    size = { "(monitor_w*0.85)", "(monitor_h*0.75)" },
})

hl.window_rule({
    match = {
        class = "^(codium)$",
    },
    opacity = "0.90 override"
})

hl.window_rule({
    match = { class = "wofi" },
    float = true,
    center = true,
    animation = "popin 100%",
})

hl.window_rule({
    match = { class = "steam" },
    no_anim = false,
    no_auto_hdr = true,
    no_blur = true
})

-- Fixes
-- See: https://wiki.archlinux.org/title/Hyprland#Jetbrains_apps_focus_issues
hl.window_rule({
    name             = "fix-xwayland-steal-focus",
    match            = { xwayland = true },

    no_initial_focus = true,
})

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name           = "suppress-maximize-events",
    match          = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

-- hl.window_rule({
--     match = {
--         class = "org.kde.dolphin",
--     },
--     float = true,
--     pin = true,
-- })

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
