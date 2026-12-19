#!/usr/bin/env bash
# Compiles every scaffold in place, then generates documents the way users do,
# through new-project.sh. Everything happens in a temporary directory.
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
EXAMPLE="$REPO_DIR/profile.example.toml"
PASS=0
FAIL=0

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# check <name> <command...>: passes if the command succeeds.
check() {
  local name="$1" output
  shift
  if output="$("$@" 2>&1)"; then
    echo -e "  ${GREEN}PASS${NC}  $name"
    PASS=$((PASS + 1))
  else
    echo -e "  ${RED}FAIL${NC}  $name"
    while IFS= read -r line; do echo "        $line"; done <<<"$output"
    FAIL=$((FAIL + 1))
  fi
}

# new_project <profile> <template>... <destination>
new_project() { PROFILE="$TMP/$1.toml" "$SCRIPT_DIR/new-project.sh" "${@:2}"; }

# One shared/ folder for all the documents, and nothing of it repeated.
mutualised() {
  local name
  for name in shared lib profile.toml project.typ glossary.typ bibliography.bib logos; do
    [ "$(find "$1" -name "$name" | wc -l)" -eq 1 ] || {
      echo "expected exactly one $name"
      return 1
    }
  done
}

# An invalid list of templates must fail and leave nothing behind.
rejects_templates() {
  ! new_project logos0 "$@" "$TMP/rejected/doc" &&
    [ -z "$(ls -A "$TMP/rejected" 2>/dev/null)" ]
}

# Generation must fail and leave nothing behind.
rejects() {
  ! new_project "$1" report "$TMP/rejected/doc" && [ -z "$(ls -A "$TMP/rejected")" ]
}

# The generated document must not depend on the installed package, nor on
# the Typst root being its own folder.
standalone() {
  local entry
  ! grep -rn "@local/" "$1" --include="*.typ" || return 1
  for entry in "$1"/*.typ "$1"/*/{main,agenda,minutes}.typ; do
    [ -f "$entry" ] || continue
    TYPST_PACKAGE_PATH="$TMP/none" typst compile --root "$TMP" "$entry" ||
      return 1
  done
}

has_images() {
  local entry svg
  for entry in "$2"/*.typ; do
    typst compile --root "$TMP" --pages 1 "$entry" "$TMP/page.svg" || return 1
    svg="$(grep -o '<image' "$TMP/page.svg" | wc -l)"
    [ "$svg" -eq "$1" ] || {
      echo "$(basename "$entry"): expected $1 logo(s) on the first page, got $svg"
      return 1
    }
  done
}

# ---------- Profiles

mkdir "$TMP/logos"
for n in 1 2; do
  echo "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"200\" height=\"${n}0\"><rect width=\"200\" height=\"${n}0\"/></svg>" >"$TMP/logos/logo $n.svg"
done
profile() { sed "$2" "$EXAMPLE" >"$TMP/$1.toml"; }
profile logos0 ''
profile logos1 's|^logo = .*|logo = "logo 1.svg"|; s|^lang = .*|lang = "fr"|'
profile logos2 "s|^logo = .*|logo = \"logo 1.svg\"|; s|^logos_dir = .*|logos_dir = \"$TMP/logos\"|"
cat >>"$TMP/logos2.toml" <<EOF

[[entities]]
name = "Partner"
acronym = ""
locality = "City"
section = ""
specialization = ""
logo = "$TMP/logos/logo 2.svg"
EOF
profile special "s|^name = .*|name = 'A \"B\" \\\\ C \& D / \$x # [y] %%'|"
profile entities ''
cat >>"$TMP/entities.toml" <<'EOF'

[[entities]]
name = "Second Institution"
acronym = ""
locality = "City"
section = ""
specialization = ""
logo = ""
EOF
profile missing 's|^logo = .*|logo = "nope.svg"|'
profile oldlogos '1i logos = []'
profile invalid 's|^lang = .*|lang = |'

# ---------- Tests

export TYPST_PACKAGE_PATH="$TMP/packages"
check "install" "$SCRIPT_DIR/install.sh"

for dir in "$REPO_DIR"/scaffolds/*/; do
  t="$(basename "$dir")"
  for entry in "$dir"*.typ; do
    check "$t: $(basename "$entry") in place" \
      typst compile "$entry" "$TMP/out.pdf"
  done
  for n in 0 1 2; do
    check "$t: new document, $n logo(s)" new_project "logos$n" "$t" "$TMP/docs/$t $n"
    check "$t: $n logo(s) rendered" has_images "$n" "$TMP/docs/$t $n"
  done
  check "$t: special characters" new_project special "$t" "$TMP/docs/$t special"
  check "$t: two entities" new_project entities "$t" "$TMP/docs/$t entities"
  check "$t: standalone" standalone "$TMP/docs/$t 1"
done
ALL=()
for dir in "$REPO_DIR"/scaffolds/*/; do ALL+=("$(basename "$dir")"); done
check "all together: new project" new_project logos2 "${ALL[@]}" "$TMP/docs/all"
check "all together: standalone" standalone "$TMP/docs/all"
check "all together: one shared folder" mutualised "$TMP/docs/all"
for t in "${ALL[@]}"; do
  check "all together: $t logos" has_images 2 "$TMP/docs/all/$t"
done
check "report and specification" new_project logos1 report specification "$TMP/docs/two"
check "unknown template is rejected" rejects_templates report nope
check "repeated template is rejected" rejects_templates report report
check "missing logo is rejected" rejects missing
check "former logos list is rejected" rejects oldlogos
check "invalid profile is rejected" rejects invalid

echo ""
echo -e "Results: ${GREEN}${PASS} passed${NC}, ${RED}${FAIL} failed${NC}"
[ "$FAIL" -eq 0 ]
