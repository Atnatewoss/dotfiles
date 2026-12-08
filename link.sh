#!/bin/sh
# Point the live config paths at the files in this repo.
# Run once after cloning, and again after adding a path to the list below.
set -e
cd "$(dirname "$0")"

for f in \
    .config/i3/config \
    .config/i3/touchpad.sh \
    .config/i3/show-keys.sh \
    .config/polybar/config \
    .zshrc \
    .zshenv \
    .bashrc \
    Pictures/Wallpapers/dev-02-1080.png
do
    mkdir -p "$HOME/$(dirname "$f")"
    ln -sfn "$PWD/home/$f" "$HOME/$f"
    echo "linked $f"
done
