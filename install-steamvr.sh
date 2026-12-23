#!/bin/bash
# SteamVR for Bongo Monke Gaming ISO (test on real PC)
# Installs Steam, then SteamVR app 250820 via SteamCMD / Steam client
set -x
sudo dpkg --add-architecture i386
sudo apt-get update
wget -q -O /tmp/steam.deb https://cdn.fastly.steamstatic.com/client/installer/steam.deb
sudo apt-get install -y /tmp/steam.deb mesa-vulkan-drivers libvulkan1 gamemode mangohud
echo "Open Steam, sign in YOURSELF, then install SteamVR (free):"
echo "steam://install/250820"
echo "Or in Steam search: SteamVR"
echo "Launch options: gamemoderun mangohud %command%"
echo "AMD HD 8400 R3 warning: very weak for VR, test at low res / 72Hz, expect lag"

# --- SteamVR readiness checks ---
echo "=== Checking Vulkan (SteamVR needs it) ==="
vulkaninfo --summary 2>/dev/null | head -30 || echo "Install: sudo apt install mesa-vulkan-drivers vulkan-tools"
echo "=== Quest options ==="
echo "Quest + PC: Steam Link app on Quest (free, same WiFi) OR ALVR (free) OR wired Link cable"
echo "ALVR: https://github.com/alvr-org/ALVR/releases"
echo "=== HD 8400 R3 settings for test ==="
echo "SteamVR Settings > Video: Render Resolution Custom 50%, Refresh 72Hz, Motion Smoothing OFF"
echo "Gorilla Tag SteamVR is light - best VR test game for this GPU"
