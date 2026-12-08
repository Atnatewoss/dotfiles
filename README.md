# dotfiles

i3 + polybar setup on Linux Mint 22.3. Cinnamon stays the default login session,
i3 is a second session picked at the login screen.

## How it works

`home/` mirrors `$HOME`. The files live in this repo, and the paths in `$HOME`
are symlinks pointing here:

```
~/.config/i3/config  ->  ~/dotfiles/home/.config/i3/config
```

So there is one real file. Edit the config through either path and the repo
sees it immediately.

## Setup on a fresh machine

```sh
git clone git@github.com:Atnatewoss/dotfiles.git ~/dotfiles
~/dotfiles/link.sh
```

`link.sh` replaces any existing file at each target path with a symlink.
Keep a backup of a machine's own configs before running it there.

## Sync

`./sync.sh` commits and pushes whatever changed. A systemd user timer runs it
every 10 minutes:

```sh
systemctl --user status dotfiles-sync.timer
./sync.sh            # run it now
```

Commits use conventional prefixes: `feat`, `fix`, `chore`.

## Tracked paths

- `~/.config/i3/config`, `touchpad.sh`, `show-keys.sh`
- `~/.config/polybar/config`
- `~/.zshrc`, `~/.zshenv`, `~/.bashrc`
- `~/Pictures/Wallpapers/dev-02-1080.png`

To add a path, add it to the list in `link.sh` and run the script again.

## Unlink

```sh
rm ~/.config/i3/config   # removes the link, not the file in the repo
```
