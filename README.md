# dotfiles

i3 + polybar setup on Linux Mint 22.3 (Cinnamon stays the default session; i3 is a second session).

## Layout

`home/` mirrors `$HOME`. Files are **copies**, not symlinks — this repo is a backup,
the live files are the ones in `$HOME`.

## Sync

`./sync.sh` copies the tracked files in, commits as `chore(sync): update dotfiles`,
and pushes. A systemd user timer runs it every 10 minutes:

```sh
systemctl --user status dotfiles-sync.timer
./sync.sh            # run it now
```

## Tracked

- `~/.config/i3/config`, `touchpad.sh`, `show-keys.sh`
- `~/.config/polybar/config`
- `~/.zshrc`, `~/.zshenv`, `~/.bashrc`
- `~/Pictures/Wallpapers/dev-02-1080.png`

To track something else, add a `copy <path relative to $HOME>` line in `sync.sh`.

## Restore

```sh
cp -r home/. ~/
```
