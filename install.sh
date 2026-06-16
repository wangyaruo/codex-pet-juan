#!/usr/bin/env bash
set -euo pipefail

PET_ID="codex-pet-juan"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
PET_DIR="$CODEX_HOME/pets/$PET_ID"
CONFIG_FILE="$CODEX_HOME/config.toml"

mkdir -p "$PET_DIR"
cp "$SCRIPT_DIR/pet.json" "$PET_DIR/pet.json"
cp "$SCRIPT_DIR/spritesheet.webp" "$PET_DIR/spritesheet.webp"

if [ -f "$CONFIG_FILE" ]; then
  cp "$CONFIG_FILE" "$CONFIG_FILE.bak-codex-pet-juan"
  if grep -q 'selected-avatar-id = ' "$CONFIG_FILE"; then
    perl -0pi -e 's/selected-avatar-id = "custom:[^"]+"/selected-avatar-id = "custom:codex-pet-juan"/' "$CONFIG_FILE"
  elif grep -q '^\[desktop\]' "$CONFIG_FILE"; then
    awk 'BEGIN{done=0} /^\[desktop\]$/ && done==0 {print; print "selected-avatar-id = \"custom:codex-pet-juan\""; done=1; next} {print}' "$CONFIG_FILE" > "$CONFIG_FILE.tmp"
    mv "$CONFIG_FILE.tmp" "$CONFIG_FILE"
  else
    printf '\n[desktop]\nselected-avatar-id = "custom:codex-pet-juan"\n' >> "$CONFIG_FILE"
  fi
else
  mkdir -p "$CODEX_HOME"
  printf '[desktop]\nselected-avatar-id = "custom:codex-pet-juan"\n' > "$CONFIG_FILE"
fi

echo "Installed $PET_ID to $PET_DIR"
echo "Selected avatar: custom:$PET_ID"
echo "Restart Codex Desktop if the pet does not refresh immediately."
