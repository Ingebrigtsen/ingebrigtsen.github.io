#!/bin/zsh
# Renders every infographic source (*.json in a day folder) to a PNG next to it, using the
# Cratis/Strategy card renderer (HTML + inline SVG, headless Chrome, 2x scale).
# Usage: ./render.sh [Monday ...]   (no arguments renders all days)
set -e
cd "$(dirname "$0")"
RENDERER="${CRATIS_STRATEGY:-/Volumes/Code/Cratis/Strategy}/tools/lib/posting-card-renderer.mjs"
PROFILES="$(mktemp -d)"
trap 'rm -rf "$PROFILES"' EXIT
days=("$@"); [ ${#days[@]} -eq 0 ] && days=(Monday Tuesday Wednesday Thursday Friday)
for day in $days; do
  for src in $day/*.json; do
    [ -e "$src" ] || continue
    out="${src%.json}.png"
    rm -f "$out"
    nice -n 10 node "$RENDERER" "$src" "$PWD/$out" "$PROFILES" >/dev/null && echo "rendered $out"
  done
done
