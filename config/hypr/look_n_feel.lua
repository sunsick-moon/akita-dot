----  Look and Feel ----
local colors = require("colors")

hl.config({
    general = {
        gaps_in          = 2,
        gaps_out         = 3,

        border_size      = 0,

        col              = {
            active_border = colors.active_border,
            inactive_border = colors.inactive_border,
        },

        resize_on_border = true,
        allow_tearing    = false,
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
            new_optimizations = true,
            enabled  = true,
            size     = 4,
            passes   = 3,
            vibrancy = 1,
        },
    },
    misc = {
        session_lock_xray = true,
        session_lock_blur = true,
    },
})
