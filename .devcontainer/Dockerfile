FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN dpkg --add-architecture i386 && apt-get update && apt-get install -y --no-install-recommends \
    xfce4 xfce4-terminal thunar mousepad ristretto dbus-x11 x11-xserver-utils \
    retroarch gamemode mangohud wine64 winetricks lutris \
    falkon vlc mpv htop neofetch unzip wget curl git python3 \
    mesa-utils libgl1-mesa-dri libgl1-mesa-dri:i386 \
    && rm -rf /var/lib/apt/lists/*
# KasmVNC browser desktop
RUN wget -q -O /tmp/kasm.deb https://github.com/kasmtech/KasmVNC/releases/download/v1.4.0/kasmvncserver_noble_1.4.0_amd64.deb \
    && apt-get update && apt-get install -y /tmp/kasm.deb && rm -f /tmp/kasm.deb /var/lib/apt/lists/* -r
RUN adduser vscode ssl-cert || true
# Steam + Heroic + Prism Launcher (best effort, gaming apps)
RUN wget -q -O /tmp/steam.deb https://cdn.fastly.steamstatic.com/client/installer/steam.deb \
    && apt-get update && (apt-get install -y /tmp/steam.deb || true) && rm -rf /var/lib/apt/lists/*
