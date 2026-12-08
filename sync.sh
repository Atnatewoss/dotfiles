#!/bin/sh
# Copy the tracked configs into this repo, then commit and push if anything changed.
# Runs from a systemd user timer (every 10 min) or by hand.
set -e
cd "$(dirname "$0")"

copy() {
    mkdir -p "home/$(dirname "$1")"
    cp "$HOME/$1" "home/$1"
}

copy .config/i3/config
copy .config/i3/touchpad.sh
copy .config/i3/show-keys.sh
copy .config/polybar/config
copy .zshrc
copy .zshenv
copy .bashrc
copy Pictures/Wallpapers/dev-02-1080.png

# add more paths above, or delete a line to stop tracking that file

git add -A
if git diff --cached --quiet; then
    exit 0
fi

changed=$(git diff --cached --name-only | sed 's/^/  - /;s|home/||')
git commit -q -m "chore(sync): update dotfiles" -m "$changed"
git push -q
