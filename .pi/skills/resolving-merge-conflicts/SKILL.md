---
name: resolving-merge-conflicts
description: "Use when you need to resolve an in-progress git merge/rebase conflict."
---

`AGENTS.md` keeps Firstmate authority over delegation, project writes, implementation authorization, validation, landing, and cleanup.

Use this skill only inside the project worker that already owns the conflicted branch.
If an active validation process owns the branch, return to that process instead of editing or continuing the merge or rebase.
Preserve all unlanded work and escalate any action that would discard it.

1. **See the current state** of the merge/rebase. Check git history, and the conflicting files.

2. **Find the primary sources** for each conflict. Understand deeply why each change was made, and what the original intent was. Read the commit messages, check the PRs, check original issues/tickets.

3. **Resolve each hunk.** Preserve both intents where possible. Where incompatible, pick the one matching the merge's stated goal and note the trade-off. Do not invent new behavior. Continue only while the intended resolution is supported by primary-source evidence. Stop and escalate rather than aborting, resetting, or discarding work when that intent cannot be established.

4. Discover the project's **automated checks** and run them — typically typecheck, then tests, then format. Fix anything the merge broke.

5. **Finish the merge/rebase.** Stage everything and commit. If rebasing, continue the rebase process until all commits are rebased.
