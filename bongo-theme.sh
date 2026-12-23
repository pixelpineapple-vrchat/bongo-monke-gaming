#!/bin/bash
# Black theme, solid taskbar with app icons, no transparent black bar
pkill tint2 2>/dev/null
mkdir -p ~/.config/gtk-3.0 ~/.config/xfce4/panel
printf '[Settings]\ngtk-theme-name=Adwaita-dark\ngtk-application-prefer-dark-theme=1\ngtk-cursor-theme-name=banana\n' > ~/.config/gtk-3.0/settings.ini
# solid black xfce panel with launchers: Firefox, Chrome, Steam, Bongo Agent, Bongo VR, Files, Terminal
DISPLAY=:1 xfconf-query -c xfce4-panel -p /panels/panel-1/background-style -s 1 2>/dev/null
DISPLAY=:1 xfconf-query -c xfce4-panel -p /panels/panel-1/background-rgba -t double -t double -t double -t double -s 0 -s 0 -s 0 -s 1 2>/dev/null
DISPLAY=:1 xfce4-panel --restart >/tmp/panel.log 2>&1 || DISPLAY=:1 xfce4-panel >/tmp/panel.log 2>&1 &
echo "Black theme + solid taskbar with app icons 🖤"
