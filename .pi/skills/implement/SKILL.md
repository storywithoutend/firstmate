---
name: implement
description: Route implementation authorized from a spec or approved work items through Firstmate's normal project workflow.
disable-model-invocation: true
---

# Implement

`AGENTS.md` keeps Firstmate authority over delegation, project writes, implementation authorization, validation, landing, and cleanup.

Implementation requires an explicit captain request to build the named outcome.
A discussion, specification, recommendation, prototype verdict, or ticket breakdown alone is not implementation authorization.

## Process

1. Identify the authorized specification or work items and preserve their user-visible acceptance criteria, constraints, exclusions, and dependencies.
2. Confirm each item is an independently shippable vertical slice, or split it before dispatch when the accepted scope permits that refinement.
3. Let Firstmate resolve the project, routing, delivery path, and approval posture for each item.
4. Record the authorized items and genuine dependencies in Firstmate's work queue.
5. Dispatch every unblocked item through Firstmate's normal isolated project workflow.
6. Ask the implementation worker to use `/tdd` where executable behavior and an agreed testing seam make it appropriate.
7. Keep typechecking and focused tests in the implementation loop, then run the repository's complete required checks.
8. Let the project's configured validation and review path own review, fixes, pushing, pull requests, and checks.
9. Return each completed result to Firstmate for the required approval, landing, and cleanup steps.

Do not edit, commit, review, push, or merge project work from the Firstmate primary session merely because this skill was invoked.
