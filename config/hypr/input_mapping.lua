--- Keybinds ---
local App = require("app_vars")

local Main = "SUPER"
hl.bind(Main .. " + return", hl.dsp.exec_cmd(App.terminal))
hl.bind(Main .. " + SHIFT + Return", hl.dsp.exec_cmd(App.terminal .. " --class kittyfloat"))
hl.bind("Alt_L" .. " + space", hl.dsp.exec_cmd(App.menu))
hl.bind(Main .. " + Q", hl.dsp.window.close())
hl.bind(Main .. " + E", hl.dsp.exec_cmd(App.files))
hl.bind(Main .. " + K", hl.dsp.exec_cmd(App.spf))
hl.bind(Main .. " + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
hl.bind(Main .. " + P", hl.dsp.window.pseudo())
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("pkill -SIGUSR2 waybar"))
hl.bind(Main .. " + V", hl.dsp.exec_cmd(App.clipboard))
hl.bind(Main .. " + SHIFT + S", hl.dsp.exec_cmd(App.shot_region))
hl.bind(Main .. " + CTRL + SHIFT + S", hl.dsp.exec_cmd(App.shot_full))
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.exec_cmd("missioncenter"))
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.exec_cmd("missioncenter"))
hl.bind(Main .. " + mouse:274", hl.dsp.window.drag(), { mouse = true })

-- Windows resizing dwindle
local function w_focus(frac)
    local w = hl.get_active_window()
    if w == nil then return end

    local mon   = w.monitor or hl.get_active_monitor()
    local mon_x = mon.position.x
    local mon_w = mon.width or mon.w or (mon.size and mon.size.x)
    local win_x = w.x or (w.at and w.at.x)
    if not (mon_w and win_x) then return end

    local is_left = (win_x - mon_x) < mon_w * 0.1

    local ratio = (is_left and frac or (1 - frac)) * 2
    hl.dispatch(hl.dsp.layout("splitratio " .. ratio .. " exact"))
end

hl.bind(Main .. " + R", function() w_focus(0.33) end)
hl.bind(Main .. " + W", function() w_focus(0.5) end)
hl.bind(Main .. " + SHIFT + W", function() w_focus(0.75) end)

-- Scrolling workspaces (mouse and keys)
hl.bind(Main .. " + mouse_down", hl.dsp.focus({ workspace = "r-1" }))
hl.bind(Main .. " + mouse_up", hl.dsp.focus({ workspace = "r+1" }))

hl.bind(Main .. "+ CTRL + left", hl.dsp.focus({ workspace = "r-1" }))
hl.bind(Main .. "+ CTRL + right", hl.dsp.focus({ workspace = "r+1" }))

-- Workspaces enumeration
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(Main .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(Main .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Move focus with mainMod + arrow keys
hl.bind(Main .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(Main .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(Main .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(Main .. " + down", hl.dsp.focus({ direction = "down" }))

--###### And the rest or whatever #####--
-- Example special workspace (scratchpad)
-- hl.bind(Main .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(Main .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(Main .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(Main .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
