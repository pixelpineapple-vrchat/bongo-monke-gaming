#!/bin/bash
# Bongo Monke Gaming - Windows 10 look, very lightweight (Openbox+tint2+jgmenu)
sudo apt-get install -y tint2 jgmenu pcmanfm lxterminal 2>/dev/null
mkdir -p ~/.config/tint2 ~/.config/jgmenu ~/.config/openbox
cat > ~/.config/tint2/tint2rc <<'RC'
panel_items = LTSBC
panel_size = 100% 40
panel_position = bottom left horizontal
panel_background_id = 1
background_color = #101010 100
border_width = 0
launcher_icon_size = 28
launcher_item_app = /usr/share/applications/google-chrome.desktop
launcher_item_app = /usr/share/applications/firefox-real.desktop
launcher_item_app = /usr/share/applications/steam.desktop
launcher_item_app = /usr/share/applications/pcmanfm.desktop
taskbar_mode = single_desktop
task_icon_size = 28
clock_format = %H:%M%n%m/%d/%Y
clock_font_color = #ffffff 100
RC
cat > ~/.config/jgmenu/jgmenurc <<'JM'
position_mode = pointer
menu_width = 320
color_menu_bg = #1f1f1f 95
color_menu_fg = #ffffff 100
color_sel_bg = #0078d7 100
JM
pkill xfce4-panel; pkill conky; pkill tint2; sleep 1
DISPLAY=:1 tint2 >/tmp/tint2.log 2>&1 &
echo "Windows 10 look ready 🪟 Start menu = right-click desktop / jgmenu"
