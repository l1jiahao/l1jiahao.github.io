#!/usr/bin/env bash
# 从 scripts/og/og-card.html 生成 Open Graph 分享图：assets/images/og-card.png (1200x630)
set -euo pipefail
DIR="$(cd "$(dirname "$0")/../.." && pwd)"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
[[ -x "$CHROME" ]] || { echo "未找到 Google Chrome" >&2; exit 1; }
OUT="$DIR/assets/images/og-card.png"
mkdir -p "$(dirname "$OUT")"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars \
  --window-size=1200,630 --force-device-scale-factor=1 \
  --screenshot="$OUT" "file://$DIR/scripts/og/og-card.html" 2>/dev/null
sips -g pixelWidth -g pixelHeight "$OUT" | tail -n 2
echo "已生成: $OUT"
