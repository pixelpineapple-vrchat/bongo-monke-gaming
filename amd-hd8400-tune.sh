#!/bin/bash
# AMD Radeon HD 8400 / R3 Series (Kaveri APU) tuning + Auto GameMode
# For real PC install. In Codespaces there's no GPU, this prepares config.
export LIBGL_ALWAYS_SOFTWARE=0
export MESA_GL_VERSION_OVERRIDE=4.5
export MESA_GLSL_VERSION_OVERRIDE=450
export radeonsi_clamp_div_by_zero=true
export AMD_VULKAN_ICD=RADV
export MANGOHUD=1
export MANGOHUD_CONFIG=fps,cpu_temp,gpu_temp,ram,vram,position=top-left
# Auto GameMode: performance governor when gaming
if command -v gamemoded >/dev/null; then gamemoded -r 2>/dev/null || true; fi
if [ -w /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor ]; then
  for c in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo performance | sudo tee $c >/dev/null 2>&1; done
fi
echo "AMD HD 8400 R3 tuned + GameMode ON 🎮"
echo "Launch games with: gamemoderun mangohud %command%  (Steam launch options)"
