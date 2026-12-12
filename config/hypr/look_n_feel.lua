----  Look and Feel ----
local colors = require("colors")

hl.config({
    general = {
        gaps_in                 = 2,
        gaps_out                = 3,

        border_size             = 1,

        col                     = {
            active_border = colors.active_border,
            inactive_border = colors.inactive_border,
        },

        resize_on_border        = true,
        extend_border_grab_area = 25,
        allow_tearing           = false,
    },

    decoration = {
        rounding         = 5,
        rounding_power   = 2,

        active_opacity   = 1,
        inactive_opacity = 0.9,

        shadow           = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur             = {
            enabled           = true,
            new_optimizations = true,
            size              = 8,
            passes            = 2,
            vibrancy          = 0.5,
            variant           = "kawase",
            xray              = false,
            popups            = false

        },

        glow             = {
            enabled = false,
            color = { colors = { colors.active_border, colors.active_border }, angle = 20 },
            range = 15,
            render_power = 4
        }
    },
    misc = {
        session_lock_xray = true,
        session_lock_blur = true,
    },
})
