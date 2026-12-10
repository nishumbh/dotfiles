# Desktop theme map

Current: **Dusty Purple and Charcoal** with **gold** borders (2px). Last updated 2026-12-10.
User's base colours: purple #685878, charcoal #20202E, gold #F2C14E (shades are fine; borders stay toned down, 2px: 1px was too thin).
When changing theme: edit every file under "Themed", then reload, then update this file.

## Palette (by role)

| Role | Hex |
|---|---|
| background | #20202E |
| darker background (bars) | #191924 |
| raised background | #2B2A3B |
| hover | #37344A |
| selection, focused titlebar | #685878 |
| inactive tab (tmux) | #3B3450 |
| text | #DCD8E4 |
| dim text | #B9B2C6 |
| muted | #7D7791 |
| separator, unfocused border | #4A4560 |
| accent (light dusty purple) | #A897BC |
| violet | #8F7BA6 |
| cyan | #8FAAB5 |
| green | #98AC88 |
| yellow (gold shade) | #D9B866 |
| orange | #D99A5E |
| red, urgent border | #D0747F |
| urgent background | #46293A |
| **border, focused** (toned gold) | #C9A24A |
| indicator (bright gold) | #F2C14E |

## Themed

| What | File | Reload |
|---|---|---|
| i3 window borders and titlebars | `~/.config/i3/config` (`client.*` lines) | `i3-msg restart` |
| Top bar, tooltips, tray menus (eww) | `~/.config/eww/eww.scss` | `~/.config/eww/launch.sh` |
| Terminal (kitty) | `~/.config/kitty/kitty-themes/dusty.conf`, included from `kitty.conf` (solid: opacity 1.0 is set there, user wants no transparency) | `pkill -USR1 -x kitty` |
| rofi (launcher, switcher, clipboard, search, wallpaper, Wi-Fi) | `~/.config/rofi/themes/dusty.rasi`, chosen by `@theme` in `config.rasi`. Vim keys live in `config.rasi`: keep them | next open |
| Notifications (dunst) | `~/.config/dunst/dunstrc` | `dunstctl reload` |
| tmux status bar and pane borders | `~/.config/tmux/tmux.conf` (bottom section) | prefix `r` |
| Neovim | `~/.config/nvim/lua/plugins/colorscheme.lua` (kanagawa wave with its palette overridden; `init.lua` sets `colorscheme kanagawa`) | restart nvim |

## Looks, but not recoloured to match

| What | Where | Note |
|---|---|---|
| Wallpaper | `~/Pictures/Wallpapers/wallpaper.png` | picker: Alt+Shift+W |
| Lock screen | `~/.local/bin/lock-screen` (themed colours), `~/.config/i3/lockscreen.png` (picture) | i3lock-color; Super+L and auto-lock |
| Login screen (LightDM) | `/etc/lightdm/` greeter config, image `/usr/share/backgrounds/login-bg.png` | Adwaita-dark; needs root |
| Boot menu (GRUB) | `/boot/grub2/themes/minegrub-world-selection` (source `~/.local/src/minegrub-world-sel-theme/`) | Minecraft theme, normal size; needs root |
| Shell prompt | `~/.zshrc` `ZSH_THEME="gallifrey"` | uses terminal colours |
| btop | `~/.config/btop/btop.conf` `color_theme = "Default"` | |
| GTK apps (Thunar etc.) | no `~/.config/gtk-3.0/settings.ini` | system default |

## Fonts

- kitty (and so tmux, nvim), eww, i3 titlebars: FantasqueSansM Nerd Font Mono
- rofi: JetBrainsMono Nerd Font (`~/.config/rofi/0-shared-fonts.rasi`)
- dunst: `Libron 10`

## Not in use (skip)

`~/.config/i3/i3blocks`.
`~/.config/eww/details` feeds the eww tooltips.

Old configs (before the tidy-up): `~/old-configs-2026-12-10.tar.gz`.

## Login screen (added later)

LightDM theme source (themed; the greeting is baked into `background.png`, a blurred copy of `i3/lockscreen.png`): `~/setup-scripts/login-theme/` (tracked in dotfiles `setup/`; `gtk.css`, `greeter.conf`, `background.png` made from the wallpaper).
Apply with `pkexec ~/setup-scripts/login-theme/install.sh` (`--undo` restores the old one). When changing theme, edit `gtk.css` and rerun.
This replaces the "Login screen" row above once installed.

## Desktop widgets

`~/.config/eww/eww.yuck` ("desktop widgets" section) and the `.card`, `.ring`, `calendar` rules in `eww.scss`. No borders (user's choice).
Login `background.png` has the greeting baked in and `avatar.png` is the user picture.

## Animations and super eco

Animations: `~/.config/picom/picom.conf`. Super eco (`~/.local/bin/super-eco`, Alt+Shift+P, leaf icon on the bar) stops picom and the desktop widgets and slows the bar.
