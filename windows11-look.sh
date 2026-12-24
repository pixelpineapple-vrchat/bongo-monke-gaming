#!/bin/bash
# Windows 11 look, very lightweight Openbox+tint2 centered taskbar
mkdir -p ~/.config/tint2
cat > ~/.config/tint2/tint2rc <<'RC'
panel_items = LTSBC
panel_size = 60% 48
panel_position = bottom center horizontal
panel_background_id = 1
background_color = #202020 90
border_radius = 12
launcher_icon_size = 32
launcher_item_app = /usr/share/applications/google-chrome.desktop
launcher_item_app = /usr/share/applications/firefox-real.desktop
launcher_item_app = /usr/share/applications/steam.desktop
launcher_item_app = /usr/share/applications/pcmanfm.desktop
taskbar_mode = single_desktop
task_icon_size = 32
clock_format = %H:%M%n%m/%d/%Y
clock_font_color = #ffffff 100
RC
pkill tint2; sleep 1; DISPLAY=:1 tint2 >/tmp/tint2.log 2>&1 &
cp -f windows11-wallpaper.jpg ~/; DISPLAY=:1 pcmanfm --set-wallpaper=$HOME/windows11-wallpaper.jpg
bash gta-cursor.sh 2>/dev/null || true
echo "Windows 11 look ready 🪟"
