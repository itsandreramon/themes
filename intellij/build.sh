#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${1:-$DIR/dist}"

mkdir -p "$OUT_DIR"

cp "$DIR/src/themes/cursor-dark.xml" "$OUT_DIR/Cursor Dark.icls"
cp "$DIR/src/themes/cursor-darker.xml" "$OUT_DIR/Cursor Darker.icls"
cp "$DIR/src/themes/cursor-dark-high-contrast.xml" "$OUT_DIR/Cursor Dark High Contrast.icls"
jar cf "$OUT_DIR/cursor-dark-intellij-theme.jar" -C "$DIR/src" .

echo "Built:"
echo "  $OUT_DIR/Cursor Dark.icls"
echo "  $OUT_DIR/Cursor Darker.icls"
echo "  $OUT_DIR/Cursor Dark High Contrast.icls"
echo "  $OUT_DIR/cursor-dark-intellij-theme.jar"
