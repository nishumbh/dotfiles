# dotfiles: i3 on Fedora

Hyprland setup is on the `main` branch.

```sh
git clone -b i3-fedora git@github.com:nishumbh/dotfiles.git ~/dotfiles
~/dotfiles/install.sh -n   # preview
~/dotfiles/install.sh      # link everything; existing files go to ~/.dotfiles-backup/
```

Some configs use `/home/nish/...` paths, so another username needs those edited.

| Folder | Linked to |
|---|---|
| `i3 eww picom rofi kitty tmux dunst touchegg lazygit` | `~/.config/<name>` |
| `bin/*` (incl. `auto-dim`, run by `i3/scripts/status`; `idle-watch`, started by i3) | `~/.local/bin/` |
| `.zshrc`, `THEME.md` | `~/.zshrc`, `~/.config/THEME.md` |
| `pipewire/pipewire.conf.d/*` (mic echo cancel) | `~/.config/pipewire/pipewire.conf.d/` |
| `setup/` | `~/setup-scripts` |
| `system/` | copies only, see its README |

Neovim lives in its own repo (`nishumbh/.nvim`).
