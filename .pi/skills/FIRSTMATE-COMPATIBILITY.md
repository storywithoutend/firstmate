# Firstmate compatibility

This file owns the adaptation of the locally copied Matt Pocock skills when `AGENTS.md` identifies the active agent as Firstmate.
The repository's `AGENTS.md` remains authoritative for approval, delegation, project writes, durable records, validation, landing, and cleanup.
The Matt skill supplies its discussion, design, decomposition, testing, or review method inside those boundaries.

## Operating split

- Firstmate may conduct the captain-facing discussion and may manage its own durable work queue.
- Firstmate routes project-specific investigation, planning, implementation, review, and project-file changes to a scout, worker, or fitting second mate through the normal Firstmate lifecycle.
- A discussion, diagnosis, prototype, review, plan, recommendation, spec, or ticket breakdown is a knowledge deliverable until the captain separately authorizes implementation.
- A Matt skill's request for a subagent or background agent maps to Firstmate's normal scout or worker dispatch and supervision procedure.
- `bin/fm-subagent-pretool-check.sh` is the single owner of that boundary: it denies delegation-shaped tool names in a genuine Firstmate primary home and is inert in a crewmate or scout task worktree, where a worker using delegation tools is legitimate. Under Pi it is reached through the `tool_call` handler in `.pi/extensions/fm-primary-turnend-guard.ts`, which checks every tool the primary is about to run. See `docs/subagent-guard.md` for the contract and its verification state. Do not restate or duplicate that policy in tracked project settings, which linked worktrees inherit and which would disarm legitimate crewmates.
- A Matt skill's request to edit project documentation maps to a project change after the captain authorizes that documentation outcome.
- Firstmate's durable work queue and scout reports remain authoritative for work and investigation state.
- Publishing or changing external issues is an additional outward-facing result and occurs only when the captain explicitly requests it.
- The project's selected validation and review path owns implementation review, pushing, pull requests, and checks.
- Merge, discard, destructive, irreversible, credential, and security-sensitive decisions retain the approval boundaries in `AGENTS.md`.

## Discussion and decomposition

Use `grilling` as the captain-facing discussion method.
Ask the whole currently answerable decision frontier in numbered rounds, provide a recommendation for each decision, and leave project facts to a Firstmate scout rather than asking the captain to investigate.
Do not begin implementation when the discussion reaches agreement.
Summarize the agreed problem, outcome, decisions, testing seams, exclusions, and unresolved decisions before offering decomposition.

Use the tracer-bullet method from `to-tickets` to form Firstmate work items.
Each item must deliver a narrow end-to-end behavior, carry observable acceptance criteria, fit one focused implementation context, and name only genuine blockers.
Record approved items in Firstmate's work queue rather than `.scratch` files or external issues unless the captain explicitly requested those external artifacts.
A ticket breakdown does not itself authorize any item for implementation.

## Skill-specific mappings

- `grill-me` and `grilling` run directly as discussion methods.
- `grill-with-docs` runs the discussion directly, but routes glossary and ADR changes through a separately authorized project change instead of editing inline.
- `domain-modeling` may sharpen terminology during discussion, but captures project glossary and ADR changes through a project worker after authorization.
- `to-spec` drafts the spec from established context and publishes it only when the captain explicitly asks for publication.
- `to-tickets` drafts and confirms vertical slices, then records approved implementation items in Firstmate's work queue by default.
- `implement` hands authorized items to Firstmate for normal dispatch and delivery rather than editing or committing from the primary session.
- `tdd` uses testing seams already accepted in the specification or task instructions; an unresolved seam becomes a decision routed through Firstmate.
- `diagnosing-bugs`, `research`, `prototype`, `code-review`, and `improve-codebase-architecture` are scout-shaped knowledge work unless implementation was separately authorized.
- `handoff` is for portability to another agent, directory, or colleague; `/stow` owns preservation before a Firstmate context reset.

## Guarded skills

`setup-matt-pocock-skills`, `triage`, and `wayfinder` assume direct ownership of project or issue-tracker state and do not run literally from the Firstmate primary session.
Use their artifact shapes inside a separately scoped Firstmate investigation or project task, and make every outward issue-tracker mutation explicit.

`resolving-merge-conflicts` applies only inside the worker that already owns the conflicted project branch.
It must yield to an active validation run and to Firstmate's unlanded-work and discard protections.

`wizard` may describe human-only setup, but creating a committed wizard is a project task and every credential, destructive, irreversible, or security-sensitive step retains the captain's explicit approval boundary.

## Completion

A Matt flow is integrated when its useful method is preserved, every resulting decision or work item has the Firstmate-owned durable record required by `AGENTS.md`, and no skill has taken over Firstmate's project or delivery authority.
