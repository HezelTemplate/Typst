#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE="${1:-}"
DEST="${2:-}"

usage() {
  echo "Usage: $0 <template> <destination>"
  echo ""
  echo "Available templates:"
  for dir in "$REPO_DIR"/scaffolds/*/; do echo "  $(basename "$dir")"; done
  echo ""
  echo "Personal details are read from profile.toml at the root of this repo"
  echo "(set PROFILE to use another file)."
  exit 1
}

fail() {
  echo "Error: $*" >&2
  exit 1
}

[[ -z "$TEMPLATE" || -z "$DEST" ]] && usage
if [[ "$TEMPLATE" == */* || ! -d "$REPO_DIR/scaffolds/$TEMPLATE" ]]; then
  echo "Unknown template: $TEMPLATE"
  usage
fi
[ -e "$DEST" ] && fail "destination already exists: $DEST"

if [ -n "${PROFILE:-}" ]; then
  [ -f "$PROFILE" ] || fail "profile not found: $PROFILE"
elif [ -f "$REPO_DIR/profile.toml" ]; then
  PROFILE="$REPO_DIR/profile.toml"
else
  PROFILE="$REPO_DIR/profile.example.toml"
  echo "No profile.toml found, using the example values."
fi
PROFILE_DIR="$(cd "$(dirname "$PROFILE")" && pwd)"

# Everything is built next to the destination and moved there once it
# compiles, so that a failure leaves nothing behind.
mkdir -p "$(dirname "$DEST")"
WORK_DIR="$(mktemp -d "$(dirname "$DEST")/.new-project.XXXXXX")"
trap 'rm -rf "$WORK_DIR"' EXIT
DOC="$WORK_DIR/doc"

# -L: the scaffolds' profile.toml is a link to the example.
cp -RL "$REPO_DIR/scaffolds/$TEMPLATE" "$DOC"
find "$DOC" -name "*.pdf" -delete
cp "$PROFILE" "$DOC/profile.toml"

# Bundle the package, so the document doesn't depend on an installed version.
LIB="lib/hezel-templates"
mkdir -p "$DOC/$LIB"
cp -R "$REPO_DIR"/{typst.toml,lib.typ,LICENCE,common,templates} "$DOC/$LIB/"

# Point the imports at the bundled copy, relative to each file: the document
# then compiles whatever the Typst root is, e.g. inside a larger repository.
while IFS= read -r file; do
  up=""
  dir="$(dirname "${file#"$DOC"/}")"
  while [ "$dir" != . ]; do
    up="../$up"
    dir="$(dirname "$dir")"
  done
  sed -i.bak "s|\"@local/hezel-templates:[^\"]*\"|\"$up$LIB/lib.typ\"|" "$file"
  rm "$file.bak"
done < <(find "$DOC" -name "*.typ" -not -path "$DOC/lib/*")

# Freeze the creation date.
TODAY="$(date '+year: %Y, month: %m, day: %d')"
sed -i.bak "s/^#let created = .*/#let created = datetime($TODAY)/" \
  "$DOC/data/metadata.typ"
rm "$DOC/data/metadata.typ.bak"

# Copy the entities' logos. Typst reads the list, which also validates the
# profile; the pretty-printed JSON array has one path per line, logos_dir
# first.
cat >"$DOC/logos.typ" <<'EOF'
#let profile = toml("profile.toml")
#assert(
  "logos" not in profile,
  message: "`logos` is no longer read: give each [[entities]] its `logo`",
)
#metadata((
  profile.at("logos_dir", default: "logos"),
  ..profile
    .at("entities", default: ())
    .map(e => e.at("logo", default: ""))
    .filter(l => l != ""),
)) <logos>
EOF
LOGOS="$(typst query "$DOC/logos.typ" "<logos>" --field value --one --pretty 2>"$WORK_DIR/log")" || {
  cat "$WORK_DIR/log" >&2
  fail "could not read the logos of $PROFILE"
}
rm "$DOC/logos.typ"
mkdir -p "$DOC/assets/logos"
{
  IFS= read -r logos_dir
  logos_dir="${logos_dir/#\~\//$HOME/}"
  [[ "$logos_dir" == /* ]] || logos_dir="$PROFILE_DIR/$logos_dir"
  while IFS= read -r logo; do
    [[ "$logo" == /* ]] || logo="$logos_dir/$logo"
    [ -f "$logo" ] || fail "logo not found: $logo"
    target="$DOC/assets/logos/$(basename "$logo")"
    [ -e "$target" ] && fail "two logos have the same file name: $(basename "$logo")"
    cp "$logo" "$target"
  done
} < <(sed -nE 's/^ *"(.*)",?$/\1/p' <<<"$LOGOS")

# Every .typ at the top of the scaffold is a document: `main.typ` for most,
# `agenda.typ` and `minutes.typ` for a meeting, which share their data.
echo "Compiling..."
for entry in "$DOC"/*.typ; do
  typst compile "$entry"
done
mv "$DOC" "$DEST"

echo "Created new '$TEMPLATE' document(s) in $DEST:"
for pdf in "$DEST"/*.pdf; do echo "  $pdf"; done
echo ""
echo "Next steps:"
echo "  1. Edit $DEST/data/metadata.typ (and profile.toml if needed)"
echo "  2. Compile:"
for entry in "$DEST"/*.typ; do echo "       typst compile $entry"; done
