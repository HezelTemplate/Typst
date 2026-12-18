#!/usr/bin/env bash
# Regenerates examples/: one PDF per document and a PNG of its first page,
# made from the example profile. A scaffold with several documents (meeting)
# gives `<template>-<document>.pdf`. Run it after changing how documents look.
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
  for entry in "$TMP/$t"/*.typ; do
    name="$(basename "$entry" .typ)"
    if [ "$name" = main ]; then name="$t"; else name="$t-$name"; fi
    cp "${entry%.typ}.pdf" "$OUT/$name.pdf"
    typst compile --pages 1 --ppi 80 "$entry" "$OUT/$name.png"
    echo "  examples/$name.pdf"
  done
done
