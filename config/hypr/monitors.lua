--- Monitors ---
hl.monitor({
    output              = "DP-2",
    mode                = "1920x1080@143.98",
    position            = "0x0",
    scale               = 1,
    -- bitdepth            = 8,
    -- cm                  = "srgb",
    supports_wide_color = -1,
    supports_hdr        = -1,
    vrr                 = 0
})

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
    disabled = false,
})
