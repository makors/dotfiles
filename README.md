# dotfiles

Personal config files, laid out one directory per program so they can be
symlinked into `$HOME` individually.

```
tmux/.tmux.conf   → ~/.tmux.conf
```

## Install

```sh
git clone https://github.com/makors/dotfiles.git ~/Developer/dotfiles
cd ~/Developer/dotfiles
./install.sh          # symlinks everything
./install.sh tmux     # or just one program
```

`install.sh` backs up any existing real file to `<name>.bak` before linking,
and is safe to re-run.

If you prefer [GNU stow](https://www.gnu.org/software/stow/), the layout is
already compatible: `stow tmux`.

## tmux

Prefix is `C-a`. Plugins are managed by
[tpm](https://github.com/tmux-plugins/tpm) — install it first, then
`prefix + I` inside tmux to fetch the plugins:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

The status bar comes from [erikw/tmux-powerline](https://github.com/erikw/tmux-powerline),
which is configured separately in `~/.config/tmux-powerline/config.sh` (not
tracked here).
