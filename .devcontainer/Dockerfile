FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04
ENV DEBIAN_FRONTEND=noninteractive
# VERY lightweight: Openbox window manager (not full desktop), Falkon browser
RUN dpkg --add-architecture i386 && apt-get update && apt-get install -y --no-install-recommends \
    openbox tint2 pcmanfm lxterminal dbus-x11 x11-xserver-utils \
    falkon retroarch gamemode mangohud wine64 lutris \
    mpv htop unzip wget curl git python3 mesa-utils libgl1-mesa-dri mesa-vulkan-drivers libvulkan1 firmware-amd-graphics xserver-xorg-video-radeon \
    && rm -rf /var/lib/apt/lists/*
RUN wget -q -O /tmp/kasm.deb https://github.com/kasmtech/KasmVNC/releases/download/v1.4.0/kasmvncserver_noble_1.4.0_amd64.deb \
    && apt-get update && apt-get install -y /tmp/kasm.deb && rm -rf /tmp/kasm.deb /var/lib/apt/lists/*
RUN adduser vscode ssl-cert || true
RUN wget -q -O /tmp/steam.deb https://cdn.fastly.steamstatic.com/client/installer/steam.deb \
    && apt-get update && (apt-get install -y /tmp/steam.deb || true) && rm -rf /var/lib/apt/lists/*
