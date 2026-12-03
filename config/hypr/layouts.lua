--- Custom Layouts ---
hl.config({
    general = {
       layout = "dwindle" 
    },
    scrolling = {
        fullscreen_on_one_column = true,
        column_width = 1.0,
        direction = "right"
    },
     dwindle = {
         preserve_split = true,
     },
})


local function waybar_refresh()
    hl.exec_cmd("pkill -RTMIN+8 waybar")
end

hl.on("window.open", waybar_refresh)
hl.on("window.destroy", waybar_refresh)
hl.on("window.move_to_workspace", waybar_refresh)
hl.on("workspace.active", waybar_refresh)