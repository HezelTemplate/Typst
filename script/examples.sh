#!/usr/bin/env bash
# Regenerates examples/: one PDF per template and a PNG of its first page,
# made from the example profile. Run it after changing how documents look.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$REPO_DIR/examples"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$OUT"
for dir in "$REPO_DIR"/scaffolds/*/; do
  t="$(basename "$dir")"
  PROFILE="$REPO_DIR/profile.example.toml" \
    "$REPO_DIR/script/new-project.sh" "$t" "$TMP/$t" >/dev/null
  cp "$TMP/$t/main.pdf" "$OUT/$t.pdf"
  typst compile --pages 1 --ppi 80 "$TMP/$t/main.typ" "$OUT/$t.png"
  echo "  examples/$t.pdf"
done
