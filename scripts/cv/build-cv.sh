#!/usr/bin/env bash
# 从 scripts/cv/cv.html 生成公开版 CV：assets/files/cv.pdf（使用本机 Google Chrome 的无头打印）。
# 公开版不写雇主名、内部项目、未公开的论文题目或结果。
set -euo pipefail
DIR="$(cd "$(dirname "$0")/../.." && pwd)"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
[[ -x "$CHROME" ]] || { echo "未找到 Google Chrome" >&2; exit 1; }
mkdir -p "$DIR/assets/files"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$DIR/assets/files/cv.pdf" "file://$DIR/scripts/cv/cv.html" 2>/dev/null
echo "已生成: $DIR/assets/files/cv.pdf"
