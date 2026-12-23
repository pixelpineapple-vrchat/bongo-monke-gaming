#!/bin/bash
mkdir -p ~/.icons/bongo-dot/cursors
cp -f dot-cursor.png /tmp/dot-cursor.png
printf '32 16 16 /tmp/dot-cursor.png\n' > /tmp/dot.cursor
for n in left_ptr default pointer hand2 watch xterm text; do xcursorgen /tmp/dot.cursor ~/.icons/bongo-dot/cursors/$n 2>/dev/null; done
printf '[Icon Theme]\nName=bongo-dot\n' > ~/.icons/bongo-dot/index.theme
printf 'Xcursor.theme: bongo-dot\nXcursor.size: 32\n' > ~/.Xresources
DISPLAY=:1 xrdb -merge ~/.Xresources 2>/dev/null; DISPLAY=:1 xsetroot -cursor_name left_ptr 2>/dev/null
echo "Dot cursor set 🌅"
