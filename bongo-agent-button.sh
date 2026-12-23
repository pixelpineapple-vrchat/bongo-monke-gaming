#!/bin/bash
# Bongo Agent button - talk to baby Bongo for help
DIR="$HOME/bongo-agent"
if [ ! -d "$DIR" ]; then
  echo "Downloading baby Bongo..."
  git clone https://github.com/pixelpineapple-vrchat/bongo-agent.git "$DIR"
fi
cd "$DIR" && git pull 2>/dev/null
echo "🦍 Bongo Agent - type help, ask anything, quit to exit"
python3 agent.py
