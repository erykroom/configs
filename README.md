# dotfiles

Configs for my Manjaro laptop (dwm, kitty, zsh, nvim, gruvbox everywhere).
dwm, dmenu and slstatus live in a separate repo: [suckless](https://github.com/erykroom/suckless).

Each folder is a [GNU stow](https://www.gnu.org/software/stow/) package laid out like `$HOME`.

## Install

```sh
git clone git@github.com:erykroom/configs.git ~/dotfiles
cd ~/dotfiles
stow --no-folding -t ~ */
```

`--no-folding` links single files instead of whole folders, so plugin dirs, caches
and databases stay out of the repo.

To remove one package's links: `stow -D -t ~ <package>`.

## After install

- yazi flavor: `ya pkg install`
- tmux plugins: `prefix + I` (tpm)
- nvim plugins: `:PlugInstall`
- battery warning timer: `systemctl --user enable --now battery-warn.timer`

## Packages

| Package | What |
|---|---|
| zsh | `.zshrc` (oh-my-zsh), `.zprofile` (env, startx on tty1) |
| x11 | `.xinitrc`, Xresources, xbindkeys, dwm autostart |
| nvim | `init.vim` (vim-plug + Lua for LSP etc.) |
| tmux | `tmux.conf` (prefix C-a, gruvbox bar) |
| kitty | kitty config and gruvbox theme |
| yazi, ranger | file managers (yazi with ranger-style keys) |
| mpd, ncmpcpp | music |
| dunst, picom, betterlockscreen | notifications, compositor, lock screen |
| gtk, qt | GTK 2/3/4 and Qt (qt5ct + Kvantum) theming |
| pacman | `makepkg.conf` overrides |
| scripts | low battery warning (script + systemd user timer) |
