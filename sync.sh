#!/bin/sh
# Commit and push whatever changed through the symlinks.
# Runs from a systemd user timer every 10 minutes, or by hand.
set -e
cd "$(dirname "$0")"

git add -A
if ! git diff --cached --quiet; then
    changed=$(git diff --cached --name-only | sed 's/^/  - /;s|^home/||')
    git commit -q -m "chore(sync): update dotfiles" -m "$changed"
fi

# push anything not yet on the remote, including commits made by hand
if [ -n "$(git log --oneline "@{u}.." 2>/dev/null)" ]; then
    git push -q
fi
