#!/bin/sh
# Started by startx (see ~/.zprofile). Apps are started by dwm from ~/.dwm/autostart.sh.

# System snippets: export DISPLAY to systemd/dbus (dunst, portals need it)
for f in /etc/X11/xinit/xinitrc.d/?*.sh; do . "$f"; done

xrdb -merge ~/.config/X11/xresources
xset r rate 300 50
export FLAMESHOT_USE_PORTAL=false
# ssh-agent from gcr (systemd user socket gcr-ssh-agent.socket)
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"

exec dwm
