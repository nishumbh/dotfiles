#!/usr/bin/env bash
# Link this repo into place. Safe to run again.
#   ./install.sh        make the links (anything in the way is moved to a backup folder)
#   ./install.sh -n     only show what would happen
set -euo pipefail
repo=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
backup=$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)
dry=; [ "${1:-}" = -n ] && dry=1

link() {   # link <path in repo> <where it goes>
    local src=$repo/$1 dst=$2
    [ -e "$src" ] || return 0
    if [ -L "$dst" ] && [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
        echo "ok      $dst"; return
    fi
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        local saved=$backup/${dst#"$HOME"/}
        echo "backup  $dst -> $saved"
        [ $dry ] || { mkdir -p "$(dirname "$saved")"; mv "$dst" "$saved"; }
    fi
    echo "link    $dst -> $src"
    [ $dry ] || { mkdir -p "$(dirname "$dst")"; ln -s "$src" "$dst"; }
}

for app in i3 eww picom rofi kitty tmux dunst touchegg lazygit; do
    link "$app" "$HOME/.config/$app"
done
for f in "$repo"/bin/*; do
    link "bin/${f##*/}" "$HOME/.local/bin/${f##*/}"
done
link pipewire/pipewire.conf.d/60-echo-cancel.conf "$HOME/.config/pipewire/pipewire.conf.d/60-echo-cancel.conf"
link setup "$HOME/setup-scripts"
link .zshrc "$HOME/.zshrc"
link THEME.md "$HOME/.config/THEME.md"

missing=
for c in i3 eww picom rofi kitty tmux dunst touchegg lazygit zsh jq maim xdotool feh flameshot \
         brightnessctl pactl xss-lock i3lock notify-send xsel tesseract curl; do
    command -v "$c" >/dev/null || [ -x "$HOME/.local/bin/$c" ] || missing="$missing $c"
done
python3 -c 'import Xlib' 2>/dev/null || missing="$missing python3-xlib"
[ -z "$missing" ] || echo "not installed:$missing"
echo "Files in system/ are not installed; see system/README.md."
