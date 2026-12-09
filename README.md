# dotfiles

My Linux dotfiles (i3 + polybar, nvim, kitty, zsh/bash, wallpaper) on Linux Mint. Cinnamon stays the default login session; i3 is picked at the login screen.

## How it works

`home/` mirrors `$HOME`. Files are copies, not symlinks. This repo is a backup; the live files are the ones in `$HOME`. When you change a config, copy it here and push.

## Setup on a fresh machine

```sh
git clone git@github.com:Atnatewoss/dotfiles.git ~/dotfiles
cp -a ~/dotfiles/home/. ~/
```

Back up any existing configs first - this overwrites files with the same paths.

## Tracked paths

- `~/.config/i3/config`, `touchpad.sh`, `show-keys.sh`, `scratch.py`
- `~/.config/polybar/config`
- `~/.config/nvim/`
- `~/.config/kitty/` (`kitty.conf`, `current-theme.conf`, `kitty-themes/Hacker_Green.conf`)
- `~/.zshrc`, `~/.zshenv`, `~/.bashrc`
- `~/Pictures/Wallpapers/dev-02-1080.png`
