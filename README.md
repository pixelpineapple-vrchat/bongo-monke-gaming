# 🦍🎮 Bongo Monke Gaming

Very lightweight gaming desktop in GitHub Codespaces.
Openbox (VERY light, ~200MB RAM) + KasmVNC browser desktop on port **6080**.

## Gaming apps
- **Steam** — PC games library
- **Lutris** — game manager / Wine games
- **Heroic** — Epic + GOG (run `bash install-gaming-apps.sh`)
- **RetroArch** — retro consoles
- **Prism Launcher** — Minecraft (install script)
- **Wine + Winetricks** — Windows apps/games
- **GameMode + MangoHud** — performance + FPS overlay
- **OBS Studio, Bottles, Discord** — install script
- **🦍 Bongo Agent button** — on the desktop, one tap to talk to baby Bongo for help
- **Falkon browser, VLC, MPV**

## Use
1. Code → Codespaces → Create codespace (first build takes minutes)
2. Ports tab → **6080** → desktop opens in browser
3. Password if asked: `bongo1`
4. Restart desktop: `bash start-gaming.sh`
5. Extra apps: `bash install-gaming-apps.sh`

## AMD HD 8400 R3 + Auto GameMode
Tuned for AMD Radeon HD 8400 / R3 Series: Mesa/RADV drivers, Vulkan, MangoHud FPS overlay, GameMode performance governor auto-on at start (`amd-hd8400-tune.sh`). Steam launch options: `gamemoderun mangohud %command%`

## Honest monke warning 🍌
Codespaces has **no GPU**. Retro games, 2D games, browser games and light games run best.
Heavy 3D / VR games will lag or not run. For real gaming use a real PC/Quest.
