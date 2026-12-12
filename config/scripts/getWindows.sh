#!/bin/sh

workspace=$(hyprctl -j activeworkspace | jq -r '.id')

hyprctl -j clients | jq -r --argjson ws "$workspace" '
  def alias_names: {
    "kitty": "Kitty",
    "org.kde.dolphin": "Dolphin",
    "firefox": "Firefox",
    "spf": "Superfile",
    "dev.zed.Zed": "Zed",
    "org.telegram.desktop": "Telegram",
    "codium": "VSCodium"
  };

  alias_names as $names
  | [ .[] | select(.workspace.id == $ws) | $names[.class // ""] // $names[.title // ""] // .title ]
  | "\(join(" │ ")) │ (\(length))"
'
