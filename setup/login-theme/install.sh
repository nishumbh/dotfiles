#!/bin/sh
# LightDM login screen. Run as root. Undo: install.sh --undo
set -e
SRC=$(cd "$(dirname "$0")" && pwd)
CONF=/etc/lightdm/lightdm-gtk-greeter.conf
[ -e $CONF.bak-kanagawa ] || cp $CONF $CONF.bak-kanagawa
if [ "$1" = --undo ]; then
    cp $CONF.bak-kanagawa $CONF
    echo "Old login screen restored."
    exit
fi
install -Dm644 "$SRC/background.png" /usr/share/backgrounds/kanagawa-login.png
install -Dm644 "$SRC/avatar.png" /usr/share/backgrounds/kanagawa-avatar.png
install -Dm644 "$SRC/gtk.css" /usr/share/themes/Kanagawa-Login/gtk-3.0/gtk.css
# the greeter cannot see fonts in your home folder, so give it a system-wide copy
font=$(find /home/*/.local/share/fonts /usr/share/fonts -name FantasqueSansMNerdFontMono-Regular.ttf -print -quit 2>/dev/null)
if [ -n "$font" ]; then
    install -Dm644 "$font" /usr/local/share/fonts/FantasqueSansM-Login.ttf
    fc-cache -f /usr/local/share/fonts
else
    echo "FantasqueSansM Nerd Font not found: the login screen will use a default font."
fi
install -m644 "$SRC/greeter.conf" $CONF
echo "Installed. Log out to see it."
