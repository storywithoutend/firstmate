---
name: ask-matt
description: Ask which Matt Pocock method fits a Firstmate discussion, investigation, decomposition, or implementation request.
disable-model-invocation: true
---

# Ask Matt

`AGENTS.md` keeps Firstmate authority over delegation, project writes, implementation authorization, validation, landing, and cleanup.

Use this router to select Matt Pocock's method while Firstmate keeps authority over project work and delivery.

## Main flow: idea to authorized work

1. Use `/grill-me` to sharpen the idea through numbered decision rounds.
2. Use `/grill-with-docs` when project vocabulary or durable architecture decisions matter, while routing any glossary or ADR edit through a separately authorized project change.
3. Use a Firstmate scout with `/research` or `/prototype` when a decision needs primary-source evidence or a runnable artifact.
4. Use `/to-spec` to synthesize the agreed discussion into a draft specification.
5. Publish the specification only when the captain explicitly requests an external issue or another project artifact.
6. Use `/to-tickets` to propose tracer-bullet vertical slices with observable acceptance criteria and genuine blocking edges.
7. Record the captain-approved slices in Firstmate's work queue by default.
8. Treat approval of the breakdown as approval of its shape, not authorization to implement it.
9. Once the captain authorizes implementation, use `/implement` to hand the authorized slices back to Firstmate for normal dispatch, validation, review, and delivery.

Keep discussion, specification, decomposition, and implementation as distinct outcomes.
A finished plan never silently becomes code.

## On-ramps

### Reported bug

Use `/diagnosing-bugs` inside a Firstmate scout when the cause is uncertain or the reproduction is difficult.
The diagnosis is a knowledge deliverable until the captain separately authorizes a fix.
If implementation is already authorized, keep bounded diagnosis with the implementation worker and turn the reproduction into a regression test.

### Huge or foggy effort

`/wayfinder` is guarded under Firstmate because its upstream process assumes direct ownership of issue-tracker state and subagents.
Use its destination, frontier, fog-of-war, and one-decision-at-a-time concepts inside a Firstmate planning scout.
Route unresolved captain decisions through Firstmate's durable decision process.
Collapse the resolved map into `/to-spec` and `/to-tickets` before requesting implementation.

### Incoming issues or pull requests

`/triage` is guarded under Firstmate because it changes labels, comments, issue state, and sometimes project files.
Use it only for an explicitly requested triage outcome, and perform its investigation and outward mutations through the normal Firstmate project workflow.

## Standalone methods

- `/grill-me` runs the discussion method without asking for project documentation changes.
- `/grill-with-docs` combines discussion with domain-modeling proposals whose project-file changes are routed separately.
- `/tdd` supplies red-green vertical-slice discipline inside an authorized implementation.
- `/code-review` creates a standalone knowledge review only when the captain explicitly requests one; the configured delivery path owns routine implementation review.
- `/codebase-design` supplies deep-module and testing-seam vocabulary.
- `/domain-modeling` sharpens project language and proposes glossary or ADR changes.
- `/improve-codebase-architecture` is a planning scout, not authorization to refactor.
- `/research` is a cited Firstmate scout report.
- `/prototype` is a Firstmate scout that answers one design question and leaves a self-contained report.
- `/to-questionnaire` prepares questions for a person whose knowledge is required.
- `/wizard` is guarded for human-only setup and retains every Firstmate security and approval boundary.
- `/resolving-merge-conflicts` runs only inside the worker that already owns the conflicted branch and only when no active validation process owns it.
- `/handoff` creates a portable artifact for another agent, directory, or colleague.
- `/stow` remains the owner of preserving Firstmate knowledge and open work before a context reset.
- `/wait-what`, `/teach`, and `/writing-for-agents` retain their focused methods inside the same compatibility boundary.

## Phase boundaries

Continue in the same discussion while the decision tree still benefits from its primary context.
Use a Firstmate scout when a bounded question can be answered independently.
Use `/handoff` only when portability to another agent, directory, or colleague is the goal.
Use `/stow` before a Firstmate context reset or compaction so durable knowledge and open work remain recorded.

[PHASE-BOUNDARIES.md](./PHASE-BOUNDARIES.md) holds the ordered decision tree and the primary-versus-secondary-source trade behind these four moves.

## Setup

Do not run `/setup-matt-pocock-skills` literally from the Firstmate primary repository.
When a target project genuinely needs Matt-specific issue-tracker or domain-document conventions, scope that setup as a normal project documentation change and let the project owner review it.
