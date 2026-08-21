#!/usr/bin/env bash
# Pi must load every locally installed skill in .pi/skills with no diagnostic.
#
# Pi discovers each direct child of .pi/skills as a skill, including bare
# root-level .md files. A file it cannot parse as a skill produces a loader
# diagnostic that the TUI renders as a [Skill conflicts] warning on every
# startup in this repository, so an empty diagnostic list is the contract.
# The oracle is Pi's own loader, not a scan of the skill prose.
set -u

# shellcheck source=tests/lib.sh
. "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

command -v node >/dev/null 2>&1 || { echo "skip: node not found for Pi skill discovery"; exit 0; }
command -v npm >/dev/null 2>&1 || { echo "skip: npm not found for Pi skill discovery"; exit 0; }

PI_PACKAGE_DIR=${FM_PI_PACKAGE_DIR:-"$(npm root -g 2>/dev/null)/@earendil-works/pi-coding-agent"}
PI_ENTRY="$PI_PACKAGE_DIR/dist/index.js"
if [ ! -f "$PI_ENTRY" ]; then
  echo "skip: installed @earendil-works/pi-coding-agent package not found"
  exit 0
fi

TMP_ROOT=$(fm_test_tmproot fm-pi-skills-discovery)

# Drive Pi's real loader and report its semantic result: which skills loaded,
# and every diagnostic it raised.
cat > "$TMP_ROOT/probe.mjs" <<'JS'
const [, , dir, entry] = process.argv;
const { loadSkillsFromDir } = await import(entry);
const { skills, diagnostics } = loadSkillsFromDir({ dir, source: "project" });
for (const s of skills) console.log(`skill\t${s.name}`);
for (const d of diagnostics) console.log(`diagnostic\t${d.path ?? "?"}\t${d.message ?? JSON.stringify(d)}`);
JS

run_probe() {
  node "$TMP_ROOT/probe.mjs" "$1" "$PI_ENTRY"
}

test_installed_skills_load_without_diagnostics() {
  local out diagnostics loaded expected
  out=$(run_probe "$ROOT/.pi/skills") || fail "Pi loader failed on $ROOT/.pi/skills"

  diagnostics=$(printf '%s\n' "$out" | grep '^diagnostic' || true)
  [ -z "$diagnostics" ] \
    || fail "Pi reports skill-discovery diagnostics for .pi/skills"$'\n'"$diagnostics"

  loaded=$(printf '%s\n' "$out" | awk -F'\t' '$1 == "skill" { print $2 }' | sort)
  expected=$(find "$ROOT/.pi/skills" -mindepth 2 -maxdepth 2 -name SKILL.md -print \
    | while read -r f; do basename "$(dirname "$f")"; done | sort)
  [ -n "$expected" ] || fail "no .pi/skills/*/SKILL.md found to check"
  [ "$loaded" = "$expected" ] \
    || fail "Pi loaded a different skill set than .pi/skills/*/SKILL.md declares"$'\n'"--- loaded ---"$'\n'"$loaded"$'\n'"--- expected ---"$'\n'"$expected"

  pass "Pi loads every installed .pi/skills skill with no discovery diagnostic"
}

test_unparseable_root_file_is_a_real_diagnostic() {
  local dir out
  dir="$TMP_ROOT/fixture"
  mkdir -p "$dir/example"
  printf -- '---\nname: example\ndescription: Example skill.\n---\n\nBody.\n' >"$dir/example/SKILL.md"
  out=$(run_probe "$dir") || fail "Pi loader failed on the fixture tree"
  if printf '%s\n' "$out" | grep -q '^diagnostic'; then
    fail "clean fixture unexpectedly produced a diagnostic"$'\n'"$out"
  fi

  printf -- '# Shared notes\n\nNo frontmatter.\n' >"$dir/NOTES.md"
  out=$(run_probe "$dir") || fail "Pi loader failed on the fixture tree with a root .md file"
  printf '%s\n' "$out" | grep -q '^diagnostic' \
    || fail "a bare root-level .md file no longer produces a Pi diagnostic; this test cannot detect the regression"$'\n'"$out"

  pass "a bare root-level .md file under a skills dir is a Pi discovery diagnostic"
}

test_installed_skills_load_without_diagnostics
test_unparseable_root_file_is_a_real_diagnostic
