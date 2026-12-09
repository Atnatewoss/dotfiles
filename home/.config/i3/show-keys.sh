#!/bin/sh
# Searchable list of this i3 config's keybindings, shown via rofi.
grep '^bindsym' "$HOME/.config/i3/config" |
    sed -e 's/^bindsym //' -e 's/\$mod/Super/g' \
        -e 's/Super+minus/Super+-/' -e 's/Super+equal/Super+=/' \
        -e 's/Super+Shift+equal/Super+Shift+=/' \
        -e 's/Super+Return/Super+Enter/' |
    rofi -dmenu -i -no-custom -p keys -mesg "i3 keybindings - type to filter" \
        -theme-str 'listview { scrollbar: true; scrollbar-width: 8px; }'
