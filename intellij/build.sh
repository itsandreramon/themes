#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${1:-$DIR/dist}"
VERSION="${PLUGIN_VERSION:-}"

mkdir -p "$OUT_DIR"

build_plugin() {
  local src_dir="$1"
  local jar_name="$2"
  local stage_dir

  stage_dir="$(mktemp -d)"
  cp -R "$src_dir/." "$stage_dir/"

  if [[ -n "$VERSION" ]]; then
    python3 - "$stage_dir/META-INF/plugin.xml" "$VERSION" <<'EOF'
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

  jar cf "$OUT_DIR/$jar_name" -C "$stage_dir" .
  rm -rf "$stage_dir"
}

cp "$DIR/cursor/themes/cursor-dark.xml" "$OUT_DIR/Cursor Dark.icls"
cp "$DIR/cursor/themes/cursor-darker.xml" "$OUT_DIR/Cursor Darker.icls"
cp "$DIR/cursor/themes/cursor-dark-high-contrast.xml" "$OUT_DIR/Cursor Dark High Contrast.icls"
build_plugin "$DIR/cursor" "cursor-dark-intellij-theme.jar"

cp "$DIR/github/themes/github-dark-default.xml" "$OUT_DIR/GitHub Dark Default.icls"
cp "$DIR/github/themes/github-dark-dimmed.xml" "$OUT_DIR/GitHub Dark Dimmed.icls"
cp "$DIR/github/themes/github-dark-high-contrast.xml" "$OUT_DIR/GitHub Dark High Contrast.icls"
cp "$DIR/github/themes/github-light-default.xml" "$OUT_DIR/GitHub Light Default.icls"
build_plugin "$DIR/github" "github-intellij-theme.jar"

echo "Built${VERSION:+ (v$VERSION)}:"
echo "  $OUT_DIR/Cursor Dark.icls"
echo "  $OUT_DIR/Cursor Darker.icls"
echo "  $OUT_DIR/Cursor Dark High Contrast.icls"
echo "  $OUT_DIR/cursor-dark-intellij-theme.jar"
echo "  $OUT_DIR/GitHub Dark Default.icls"
echo "  $OUT_DIR/GitHub Dark Dimmed.icls"
echo "  $OUT_DIR/GitHub Dark High Contrast.icls"
echo "  $OUT_DIR/GitHub Light Default.icls"
echo "  $OUT_DIR/github-intellij-theme.jar"
