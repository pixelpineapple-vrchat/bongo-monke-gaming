#!/bin/bash
mkdir -p ~/.icons/gta/cursors; cp -f gta-cursor.png /tmp/gta-cursor.png
printf '48 10 4 /tmp/gta-cursor.png\n' > /tmp/gta.cursor
for n in left_ptr default pointer hand2 watch xterm text; do xcursorgen /tmp/gta.cursor ~/.icons/gta/cursors/$n 2>/dev/null; done
printf '[Icon Theme]\nName=gta\n' > ~/.icons/gta/index.theme
printf 'Xcursor.theme: gta\nXcursor.size: 48\n' > ~/.Xresources
DISPLAY=:1 xrdb -merge ~/.Xresources 2>/dev/null; DISPLAY=:1 xsetroot -cursor_name left_ptr 2>/dev/null
echo "GTA cursor default 🎮"
