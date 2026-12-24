#!/bin/bash
# Bongo Gaming OS - Windows 10 Cool Edition (KDE, lightweight)
DISPLAY=:1 plasma-apply-colorscheme BreezeDark 2>/dev/null
cp -f windows10-cool-wallpaper.jpg ~/; DISPLAY=:1 plasma-apply-wallpaperimage ~/windows10-cool-wallpaper.jpg 2>/dev/null
bash gta-cursor.sh 2>/dev/null
echo "Windows 10 Cool Edition 🪟😎"
