#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
MANIFEST="$REPO_DIR/typst.toml"
NEW_VERSION="${1:-}"

if [[ ! "$NEW_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Usage: $0 <new-version>   e.g. $0 0.2.0"
  exit 1
fi

OLD_VERSION="$(sed -nE 's/^version *= *"(.*)"/\1/p' "$MANIFEST")"
if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
  echo "Already at version $NEW_VERSION, nothing to do."
  exit 0
fi

echo "Bumping hezel-templates: $OLD_VERSION -> $NEW_VERSION"
sed -i.bak "s/^version = \".*\"/version = \"$NEW_VERSION\"/" "$MANIFEST"
rm "$MANIFEST.bak"

while IFS= read -r file; do
  sed -i.bak "s|@local/hezel-templates:[0-9.]*|@local/hezel-templates:$NEW_VERSION|g" "$file"
  rm "$file.bak"
done < <(grep -rl "@local/hezel-templates:" "$REPO_DIR/scaffolds" "$REPO_DIR/shared" "$REPO_DIR/README.md")

"$SCRIPT_DIR/install.sh"
"$SCRIPT_DIR/test.sh"
