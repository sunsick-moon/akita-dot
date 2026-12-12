--- Apps and stuff ---
local apps = {}
apps.run = "uwsm app -- "
apps.bg = "uwsm app -s b -- "

-- GUI & CLI (app-graphical.slice)
apps.terminal = apps.run .. "kitty"
apps.menu = apps.run .. "wofi --show drun"
apps.files = apps.run .. "nautilus"
apps.spf = apps.run .. "kitty --class spf -e spf"
--apps.clipboard = "cliphist list | " .. apps.run .. "wofi --dmenu --prompt 'Clipboard' | cliphist decode | wl-copy"
apps.clipboard = apps.run .. "$HOME/.config/scripts/clipboard.sh"
apps.shot_region = apps.run .. "$HOME/.config/scripts/screenshot.sh region"
apps.shot_full = apps.run .. "$HOME/.config/scripts/screenshot.sh full"

-- Daemons en segundo plano (background-graphical.slice)
apps.notify = apps.bg .. "mako"
apps.statusbar = apps.bg .. "waybar"
apps.idle = apps.bg .. "hypridle"
apps.clip_text = apps.bg .. "wl-paste --type text --watch cliphist store"
apps.clip_img = apps.bg .. "wl-paste --type image --watch cliphist store"
apps.clamshell = apps.bg .. "kanshi"
apps.jamesdsp = apps.bg .. "jamesdsp --tray"
apps.hyprsunset = apps.bg .. "hyprsunset -t 4800"

return apps
