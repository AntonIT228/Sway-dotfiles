#!/usr/bin/bash

set -euo pipefail

HEIGHT=390
WIDTH=600

theme="window { height: ${HEIGHT}px; width: ${WIDTH}px; } entry { enabled: false; } textbox-prompt-colon { enabled: false; } num-filtered-rows { enabled: false; } listview { columns: 3; fixed-height: false; dynamic: true;  }
element { orientation: horizontal; spacing: 6px; padding: 1px; children: [ element-icon, element-text ]; } element-icon { size: 64px; enabled: true; background-color: transparent; } element-text { vertical-align: 0.5; background-color: transparent; }"

wallpapers="$HOME/Wallpapers"
current_wallpaper="$wallpapers/.current_wallpaper"

SELECTED=$(
    find "$wallpapers" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) -printf "%f\000icon\037%p\n" | sort -t '.' -k 1,1n | cut -f2- | rofi -dmenu -i -p "Wallpapers" -show-icons -theme-str "$theme"
)

[[ -z "$SELECTED" ]] && exit 0

path="$wallpapers/$SELECTED"

ln -sf "$path" "$current_wallpaper"

pkill swaybg || true

swaybg -i "$current_wallpaper" -m fill &


