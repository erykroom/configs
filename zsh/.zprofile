# Start X on tty1 after autologin. When X exits, getty logs in again and X restarts.
export GTK2_RC_FILES="$HOME/.config/gtk-2.0/gtkrc"
export QT_QPA_PLATFORMTHEME=qt5ct
export QT_STYLE_OVERRIDE=kvantum
[ -z "$DISPLAY" ] && [ "$XDG_VTNR" = 1 ] && exec startx
