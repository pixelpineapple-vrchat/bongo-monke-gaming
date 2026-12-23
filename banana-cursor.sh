#!/bin/bash
sudo apt-get install -y x11-apps xcursorgen 2>/dev/null || sudo apt-get install -y x11-apps
mkdir -p ~/.icons/banana/cursors
cp -f banana-cursor.png /tmp/banana-cursor.png 2>/dev/null
printf '48 4 4 /tmp/banana-cursor.png\n' > /tmp/banana.cursor
for name in left_ptr default pointer hand2 watch xterm; do xcursorgen /tmp/banana.cursor ~/.icons/banana/cursors/$name 2>/dev/null; done
printf '[Icon Theme]\nName=banana\n' > ~/.icons/banana/index.theme
printf 'Xcursor.theme: banana\nXcursor.size: 48\n' > ~/.Xresources
DISPLAY=:1 xrdb -merge ~/.Xresources 2>/dev/null
DISPLAY=:1 xsetroot -cursor_name left_ptr 2>/dev/null
echo "Banana cursor set 🍌 Restart desktop if old cursor stays"
