--- Animations settings ---

hl.config ({
    animations = {
        enabled = true,
    }
})

hl.curve("v!", { type = "bezier", points = { { 0.37, 0 }, { 0.63, 1 } } })

hl.animation({ leaf = "windows",    enabled = true, speed = 3, bezier = "v!", style = "popin 100%" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 3, bezier = "v!", style = "popin 100%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "v!", style = "popin 100%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 1, bezier = "v!", style = "slide"})
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.7, bezier = "v!", style = "fade" })

hl.animation({ leaf = "layers",    enabled = false, speed = 3, bezier = "v!", style = "fade" })
hl.animation({ leaf = "layersIn",  enabled = false, speed = 3, bezier = "v!", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = false, speed = 3, bezier = "v!", style = "fade" })
hl.animation({ leaf = "fadeLayers",    enabled = true, speed = 3, bezier = "v!" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 3, bezier = "v!" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 3, bezier = "v!" })
hl.animation({ leaf = "fadeIn",  enabled = true, speed = 3, bezier = "v!" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3, bezier = "v!" })