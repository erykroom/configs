#!/bin/bash

# dwm runs this again on restart (Mod+Shift+r), so only start what isn't running.
run() { pgrep -x "$1" >/dev/null || "$@" & }

autorandr --change
xwallpaper --tile ~/Pictures/wallpapers/343.png &
run slstatus
run xbindkeys -f ~/.config/xbindkeys/config
run udiskie
run xss-lock -- betterlockscreen -l
run slack
