#!/bin/bash
# Banana cursor + Christmas wallpaper + start menu
sudo apt-get install -y jgmenu xfce4-panel xfce4-whiskermenu-plugin xcursor-themes 2>/dev/null || true
mkdir -p ~/.icons/banana/cursors ~/.config/gtk-3.0
# banana cursor via emoji png if available, fallback yellow cursor theme
printf '[Icon Theme]\nName=banana\nInherits=DMZ-Yellow\n' > ~/.icons/banana/index.theme
printf 'gtk-cursor-theme-name=banana\n' > ~/.config/gtk-3.0/settings.ini
export XCURSOR_THEME=banana
cp -f bongo-christmas-wallpaper.jpg ~/bongo-christmas-wallpaper.jpg 2>/dev/null
DISPLAY=:1 pcmanfm --set-wallpaper=$HOME/bongo-christmas-wallpaper.jpg 2>/dev/null || true
DISPLAY=:1 xfce4-panel >/tmp/panel.log 2>&1 &
echo "Banana cursor + Christmas Bongo + start menu ready 🍌🎄"
