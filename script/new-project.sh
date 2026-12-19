#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

usage() {
  echo "Usage: $0 <template>... <destination>"
  echo ""
  echo "With several templates, each document gets its own folder and they all"
  echo "use the same shared/ folder."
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

[ $# -ge 2 ] || usage
DEST="${!#}"
TEMPLATES=("${@:1:$#-1}")
[ -n "$DEST" ] || usage
SEEN=" "
for t in "${TEMPLATES[@]}"; do
  if [[ -z "$t" || "$t" == */* || ! -d "$REPO_DIR/scaffolds/$t" ]]; then
    echo "Unknown template: $t"
    usage
  fi
  [[ "$SEEN" == *" $t "* ]] && fail "template given twice: $t"
  SEEN+="$t "
done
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

# What the documents have in common: profile, logos, glossary, bibliography
# and the package itself, so that they don't depend on an installed version.
# -L: profile.toml is a link to the example.
SHARED="$DOC/shared"
mkdir -p "$DOC"
cp -RL "$REPO_DIR/shared" "$SHARED"
cp "$PROFILE" "$SHARED/profile.toml"
mkdir "$SHARED/lib"
cp -R "$REPO_DIR"/{typst.toml,lib.typ,LICENCE,common,templates} "$SHARED/lib/"

# A single document sits next to shared/, several get one folder each.
TODAY="$(date '+year: %Y, month: %m, day: %d')"
DIRS=()
for t in "${TEMPLATES[@]}"; do
  dir="$DOC"
  [ "${#TEMPLATES[@]}" -gt 1 ] && dir="$DOC/$t"
  DIRS+=("$dir")
  mkdir -p "$dir"
  for item in "$REPO_DIR/scaffolds/$t"/*; do
    [ "$(basename "$item")" = shared ] || cp -R "$item" "$dir/"
  done
  find "$dir" -name "*.pdf" -delete

  # Freeze the creation date.
  sed -i.bak "s/^#let created = .*/#let created = datetime($TODAY)/" \
    "$dir/data/metadata.typ"
  rm "${dir:?}/data/metadata.typ.bak"
done

# Leave out the glossary and the bibliography when no document reads them.
used() { grep -rqF "shared/$1\"" "${DIRS[@]}" --include="*.typ"; }
used glossary.typ || rm "${SHARED:?}/glossary.typ"
used references.typ || rm "${SHARED:?}"/{references.typ,bibliography.bib,example_bibliography.bib}

# Point the imports at shared/, relative to each file: the documents then
# compile whatever the Typst root is, e.g. inside a larger repository.
while IFS= read -r file; do
  up=""
  dir="$(dirname "${file#"$DOC"/}")"
  while [ "$dir" != . ]; do
    up="../$up"
    dir="$(dirname "$dir")"
  done
  sed -i.bak -E \
    -e "s#\"@local/hezel-templates:[^\"]*\"#\"${up}shared/lib/lib.typ\"#" \
    -e "s#\"(\.\./)*shared/#\"${up}shared/#" "$file"
  rm "${file:?}.bak"
done < <(find "$DOC" -name "*.typ" -not -path "$SHARED/*")
for file in "$SHARED"/*.typ; do
  sed -i.bak "s|\"@local/hezel-templates:[^\"]*\"|\"lib/lib.typ\"|" "$file"
  rm "${file:?}.bak"
done

# Copy the entities' logos. Typst reads the list, which also validates the
# profile; the pretty-printed JSON array has one path per line, logos_dir
# first.
cat >"$SHARED/logos.typ" <<'EOF'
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
LOGOS="$(typst query "$SHARED/logos.typ" "<logos>" --field value --one --pretty 2>"$WORK_DIR/log")" || {
  cat "$WORK_DIR/log" >&2
  fail "could not read the logos of $PROFILE"
}
rm "${SHARED:?}/logos.typ"
mkdir -p "$SHARED/assets/logos"
{
  IFS= read -r logos_dir
  logos_dir="${logos_dir/#\~\//$HOME/}"
  [[ "$logos_dir" == /* ]] || logos_dir="$PROFILE_DIR/$logos_dir"
  while IFS= read -r logo; do
    [[ "$logo" == /* ]] || logo="$logos_dir/$logo"
    [ -f "$logo" ] || fail "logo not found: $logo"
    target="$SHARED/assets/logos/$(basename "$logo")"
    [ -e "$target" ] && fail "two logos have the same file name: $(basename "$logo")"
    cp "$logo" "$target"
  done
} < <(sed -nE 's/^ *"(.*)",?$/\1/p' <<<"$LOGOS")

# Every .typ at the top of a scaffold is a document: `main.typ` for most,
# `agenda.typ` and `minutes.typ` for a meeting, which share their data.
# --root: documents in their own folder read ../shared.
echo "Compiling..."
ENTRIES=()
for dir in "${DIRS[@]}"; do
  for entry in "$dir"/*.typ; do
    typst compile --root "$DOC" "$entry"
    ENTRIES+=("$DEST/${entry#"$DOC"/}")
  done
done
mv "$DOC" "$DEST"

echo "Created in $DEST (${TEMPLATES[*]}):"
for entry in "${ENTRIES[@]}"; do echo "  ${entry%.typ}.pdf"; done
echo ""
echo "Next steps:"
echo "  1. Edit shared/project.typ, then data/metadata.typ of each document"
echo "     (and shared/profile.toml if needed)"
echo "  2. Compile:"
for entry in "${ENTRIES[@]}"; do
  printf '       typst compile --root %q %q\n' "$DEST" "$entry"
done
