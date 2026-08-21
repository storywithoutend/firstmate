#!/usr/bin/env bash
# A skill's emitted-document template is recipient-facing, not agent-facing.
#
# When Pi expands /skill:<name> it inlines the skill body verbatim into the
# prompt. Inside that body, a <...-template> element is not instruction to the
# agent: it is the skeleton of the document the agent writes out and the captain
# hands to someone outside the crew. Firstmate's internal operating authority
# (AGENTS.md, delegation, project writes, landing) therefore belongs in the
# instruction sections around the template and must never sit inside one, or it
# is copied into the delivered artifact.
#
# The oracle is Pi's own skill loader plus Pi's own frontmatter stripper - the
# same pair the /skill: expansion path uses to build the delivered body - parsed
# into instruction regions vs. emitted-document regions.
set -u

# shellcheck source=tests/lib.sh
. "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

command -v node >/dev/null 2>&1 || { echo "skip: node not found for Pi skill templates"; exit 0; }
command -v npm >/dev/null 2>&1 || { echo "skip: npm not found for Pi skill templates"; exit 0; }

PI_PACKAGE_DIR=${FM_PI_PACKAGE_DIR:-"$(npm root -g 2>/dev/null)/@earendil-works/pi-coding-agent"}
PI_ENTRY="$PI_PACKAGE_DIR/dist/index.js"
if [ ! -f "$PI_ENTRY" ]; then
  echo "skip: installed @earendil-works/pi-coding-agent package not found"
  exit 0
fi

TMP_ROOT=$(fm_test_tmproot fm-pi-skill-emitted-documents)

# Build the body Pi delivers for each skill, split it into emitted-document
# regions and instruction regions, and report where Firstmate's internal
# operating authority is stated.
cat > "$TMP_ROOT/probe.mjs" <<'JS'
import { readFileSync } from "node:fs";
const [, , dir, entry] = process.argv;
const { loadSkillsFromDir, stripFrontmatter } = await import(entry);
const { skills } = loadSkillsFromDir({ dir, source: "project" });

// Firstmate's internal operating vocabulary. A line naming the crew contract or
// the authority boundary is guidance for the agent, never for a recipient.
const INTERNAL = /\bFirstmate\b|\bAGENTS\.md\b/;

for (const skill of skills.sort((a, b) => a.name.localeCompare(b.name))) {
  const body = stripFrontmatter(readFileSync(skill.filePath, "utf-8")).trim();
  let open = null;
  for (const line of body.split("\n")) {
    const start = line.match(/^<([a-z0-9-]*template)>$/);
    if (start) { open = start[1]; continue; }
    if (open && line.trim() === `</${open}>`) { open = null; continue; }
    if (!INTERNAL.test(line)) continue;
    const region = open ? `emitted-document\t${open}` : "instructions\t-";
    console.log(`${skill.name}\t${region}\t${line.trim()}`);
  }
  if (open) console.log(`${skill.name}\tunterminated\t${open}\t-`);
}
JS

run_probe() {
  node "$TMP_ROOT/probe.mjs" "$1" "$PI_ENTRY"
}

test_no_emitted_document_carries_internal_authority() {
  local out leaked
  out=$(run_probe "$ROOT/.pi/skills") || fail "Pi loader failed on $ROOT/.pi/skills"

  printf '%s\n' "$out" | grep -q '\bunterminated\b' \
    && fail "a skill template element is never closed, so the split is unreliable"$'\n'"$out"

  leaked=$(printf '%s\n' "$out" | awk -F'\t' '$2 == "emitted-document"' || true)
  [ -z "$leaked" ] \
    || fail "Firstmate internal operating authority sits inside a recipient-facing document template"$'\n'"$leaked"

  pass "no .pi/skills emitted-document template carries Firstmate internal authority"
}

test_questionnaire_keeps_its_guard_in_the_instructions() {
  local out
  out=$(run_probe "$ROOT/.pi/skills") || fail "Pi loader failed on $ROOT/.pi/skills"

  printf '%s\n' "$out" | awk -F'\t' '$1 == "to-questionnaire" && $2 == "instructions"' | grep -q 'AGENTS\.md' \
    || fail "to-questionnaire no longer states the AGENTS.md authority boundary to the agent"$'\n'"$out"

  pass "to-questionnaire states its authority guard in the instructions Pi delivers"
}

test_probe_detects_a_leaked_authority_line() {
  local dir out
  dir="$TMP_ROOT/fixture"
  mkdir -p "$dir/leaky"
  cat > "$dir/leaky/SKILL.md" <<'MD'
---
name: leaky
description: Fixture skill whose emitted document leaks internal authority.
---

Write the document below.

<report-template>

# <Title>

`AGENTS.md` keeps Firstmate authority over landing and cleanup.

**Purpose:** why this exists.

</report-template>
MD
  out=$(run_probe "$dir") || fail "Pi loader failed on the fixture tree"
  printf '%s\n' "$out" | awk -F'\t' '$2 == "emitted-document"' | grep -q 'AGENTS\.md' \
    || fail "the probe no longer flags an authority line inside a template; it cannot detect the regression"$'\n'"$out"

  pass "an authority line inside an emitted-document template is reported as a leak"
}

test_no_emitted_document_carries_internal_authority
test_questionnaire_keeps_its_guard_in_the_instructions
test_probe_detects_a_leaked_authority_line
