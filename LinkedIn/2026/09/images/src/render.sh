#!/bin/zsh
# Renders each infographic HTML to a 2x PNG next to the article.
# Usage: ./render.sh name width height
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
  --virtual-time-budget=4000 --window-size="$2,$3" \
  --screenshot="$PWD/../$1.png" "file://$PWD/$1.html" 2>/dev/null
