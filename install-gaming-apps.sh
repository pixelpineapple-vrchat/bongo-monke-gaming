#!/bin/bash
# Extra gaming apps (run once inside the desktop terminal)
set -x
# Heroic Games Launcher (Epic/GOG)
wget -q -O /tmp/heroic.deb https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/latest/download/heroic_amd64.deb && sudo apt-get install -y /tmp/heroic.deb || echo "Heroic manual: heroicgameslauncher.com"
# Prism Launcher (Minecraft)
flatpak install -y flathub org.prismlauncher.PrismLauncher 2>/dev/null || echo "Prism manual: prismlauncher.org"
# Discord / OBS / Bottles via apt where available
sudo apt-get update && sudo apt-get install -y obs-studio bottles || true
echo "Done! Check start menu > Games"
