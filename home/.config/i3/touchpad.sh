#!/bin/sh
# Cinnamon applies these through its settings daemon; the i3 session has none,
# so apply the same stored preferences with xinput at startup.
nat=$(gsettings get org.cinnamon.desktop.peripherals.touchpad natural-scroll)
if [ "$nat" = "true" ]; then val=1; else val=0; fi
for id in $(xinput list --short | grep -i touchpad | sed -n 's/.*id=\([0-9]*\).*/\1/p'); do
    xinput set-prop "$id" "libinput Natural Scrolling Enabled" "$val" 2>/dev/null
done
