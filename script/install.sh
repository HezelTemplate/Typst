#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(sed -nE 's/^version *= *"(.*)"/\1/p' "$REPO_DIR/typst.toml")"

# Same lookup as Typst itself: TYPST_PACKAGE_PATH, else the data directory.
if [ "$(uname)" = Darwin ]; then
  DATA_DIR="$HOME/Library/Application Support"
else
  DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
fi
PACKAGES_DIR="${TYPST_PACKAGE_PATH:-$DATA_DIR/typst/packages}"
PACKAGE_DIR="$PACKAGES_DIR/local/hezel-templates/$VERSION"

echo "Installing hezel-templates $VERSION to $PACKAGE_DIR"
rm -rf "$PACKAGE_DIR"
mkdir -p "$PACKAGE_DIR"
cp -R "$REPO_DIR"/{typst.toml,lib.typ,LICENCE,common,templates} "$PACKAGE_DIR/"

echo "Done. Import in any Typst file with:"
echo "  #import \"@local/hezel-templates:$VERSION\": ..."
