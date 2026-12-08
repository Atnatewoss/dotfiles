#!/bin/sh
# Searchable list of this i3 config's keybindings, shown via rofi.
grep '^bindsym' "$HOME/.config/i3/config" |
    sed 's/^bindsym //; s/\$mod/Super+/g' |
    rofi -dmenu -i -no-custom -p keys -mesg "i3 keybindings - type to filter"
