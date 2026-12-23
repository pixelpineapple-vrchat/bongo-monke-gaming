#!/bin/bash
# Bongo Monke Gaming desktop via KasmVNC port 6080 (user vscode / password bongo1)
mkdir -p ~/.vnc ~/.config
printf '#!/bin/sh\nexport XDG_RUNTIME_DIR=/tmp/runtime-vscode\nmkdir -p $XDG_RUNTIME_DIR\ndbus-launch --exit-with-session openbox-session\n' > ~/.vnc/xstartup
chmod +x ~/.vnc/xstartup
printf 'bongo1\nbongo1\n' | kasmvncpasswd -u vscode -w 2>/dev/null || true
vncserver -kill :1 2>/dev/null; sleep 1
sg ssl-cert -c 'vncserver :1 -geometry 1920x1080 -depth 24 -websocketPort 6080 -interface 0.0.0.0 -disableBasicAuth'
mkdir -p ~/.config/openbox
printf "#!/bin/sh\ntint2 &\npcmanfm --desktop &\n" > ~/.config/openbox/autostart
chmod +x ~/.config/openbox/autostart
cp -f bongo-wallpaper.jpg ~/bongo-wallpaper.jpg 2>/dev/null
DISPLAY=:1 pcmanfm --set-wallpaper=$HOME/bongo-wallpaper.jpg 2>/dev/null || true
echo "Bongo Monke Gaming started! Open port 6080 in Ports tab"
cp -f bongo-agent-button.sh ~/bongo-agent-button.sh 2>/dev/null; chmod +x ~/bongo-agent-button.sh
mkdir -p ~/Desktop ~/.local/share/applications
cp -f Bongo-Agent.desktop ~/Desktop/ 2>/dev/null; cp -f Bongo-Agent.desktop ~/.local/share/applications/ 2>/dev/null; chmod +x ~/Desktop/Bongo-Agent.desktop 2>/dev/null
bash amd-hd8400-tune.sh 2>/dev/null || true
echo "Apps: Steam, Lutris, RetroArch, Wine, Falkon, VLC"
