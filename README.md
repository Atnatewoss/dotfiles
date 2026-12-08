# dotfiles

i3 + polybar setup on Linux Mint 22.3. Cinnamon stays the default login session,
i3 is a second session picked at the login screen.

## How it works

`home/` mirrors `$HOME`. Files are copies, not symlinks. This repo is a backup;
the live files are the ones in `$HOME`. When you change a config, copy it here
and push.

## Setup on a fresh machine

```sh
git clone git@github.com:Atnatewoss/dotfiles.git ~/dotfiles
cp -a ~/dotfiles/home/. ~/
```

Keep a backup of a machine's own configs before copying over them.

## Sync

There is no background daemon and no timer. After you copy a changed config
into `home/`, commit and push it yourself:

```sh
git add -A
git commit -m "chore(sync): update dotfiles"
git push
```

Commits use conventional prefixes: `feat`, `fix`, `chore`.

## Tracked paths

- `~/.config/i3/config`, `touchpad.sh`, `show-keys.sh`
- `~/.config/polybar/config`
- `~/.config/nvim/`
- `~/.zshrc`, `~/.zshenv`, `~/.bashrc`
- `~/Pictures/Wallpapers/dev-02-1080.png`
