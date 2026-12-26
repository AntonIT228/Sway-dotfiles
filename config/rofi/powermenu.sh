#!/bin/env bash

HEIGHT=180
WIDTH=130
theme="window { height: ${HEIGHT}px; width: ${WIDTH}px;} entry { enabled: false; } textbox-prompt-colon { enabled: false; } num-filtered-rows { enabled: false; } "
choice=$(printf "Lock\nLogout\nSuspend\nReboot\nShutdown" | rofi -dmenu -p "Power"  -theme-str "$theme")

case "$choice" in
  Lock) swaylock -f ;;
  Logout) swaymsg exit ;;
  Suspend) swaylock -f && systemctl suspend ;;
  Reboot) systemctl reboot ;;
  Shutdown) systemctl poweroff ;;
esac
