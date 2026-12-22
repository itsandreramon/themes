#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${1:-$DIR/dist}"
VERSION="${PLUGIN_VERSION:-}"

mkdir -p "$OUT_DIR"

STAGE_DIR="$(mktemp -d)"
trap 'rm -rf "$STAGE_DIR"' EXIT
cp -R "$DIR/src/." "$STAGE_DIR/"

if [[ -n "$VERSION" ]]; then
  python3 - "$STAGE_DIR/META-INF/plugin.xml" "$VERSION" <<'EOF'
import sys, xml.etree.ElementTree as ET

path, version = sys.argv[1], sys.argv[2]
with open(path, encoding="utf-8") as f:
    text = f.read()

tree = ET.parse(path)
current = tree.findtext("version")
if current is None:
    raise SystemExit("Missing <version> in plugin.xml")

updated = text.replace(f"<version>{current}</version>", f"<version>{version}</version>", 1)
with open(path, "w", encoding="utf-8") as f:
    f.write(updated)
EOF
fi

cp "$DIR/src/themes/cursor-dark.xml" "$OUT_DIR/Cursor Dark.icls"
cp "$DIR/src/themes/cursor-darker.xml" "$OUT_DIR/Cursor Darker.icls"
cp "$DIR/src/themes/cursor-dark-high-contrast.xml" "$OUT_DIR/Cursor Dark High Contrast.icls"
jar cf "$OUT_DIR/cursor-dark-intellij-theme.jar" -C "$STAGE_DIR" .

echo "Built${VERSION:+ (v$VERSION)}:"
echo "  $OUT_DIR/Cursor Dark.icls"
echo "  $OUT_DIR/Cursor Darker.icls"
echo "  $OUT_DIR/Cursor Dark High Contrast.icls"
echo "  $OUT_DIR/cursor-dark-intellij-theme.jar"
