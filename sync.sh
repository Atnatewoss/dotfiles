#!/bin/sh
# Commit and push whatever changed through the symlinks.
# Runs from a systemd user timer every 10 minutes, or by hand.
set -e
cd "$(dirname "$0")"

git add -A
if git diff --cached --quiet; then
    exit 0
fi

changed=$(git diff --cached --name-only | sed 's/^/  - /;s|^home/||')
git commit -q -m "chore(sync): update dotfiles" -m "$changed"
git push -q
