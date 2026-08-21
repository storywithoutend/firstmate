---
name: to-spec
description: Turn the current conversation into a draft specification, then publish it only when the captain explicitly requests that project artifact.
disable-model-invocation: true
---

`AGENTS.md` keeps Firstmate authority over delegation, project writes, implementation authorization, validation, landing, and cleanup.

This skill takes the current conversation context and established project evidence and produces a specification.
Synthesize what is already known rather than reopening the discussion.
The specification is a knowledge deliverable and does not authorize implementation.

Under Firstmate, a project tracker is optional for drafting.
Publication requires an explicit captain request for that outward-facing artifact.

## Process

1. Use project evidence already established in the conversation or commission a Firstmate planning scout when codebase facts are still required.
Use the project's domain glossary vocabulary throughout the spec and respect relevant ADRs.

2. Sketch the seams at which the feature will be tested.
Prefer existing seams, use the highest practical seam, and minimize the number of seams.
Present any unresolved seam as a captain decision before finalizing the specification.

3. Write the specification using the template below.
Return it in chat or the requested Firstmate planning artifact by default.
When the captain explicitly requested publication, route publication through the normal project workflow and link the resulting issue or document from Firstmate's durable record.
Do not label the specification ready for implementation unless the captain separately authorized implementation.

<spec-template>

## Problem Statement

The problem that the user is facing, from the user's perspective.

## Solution

The solution to the problem, from the user's perspective.

## User Stories

A LONG, numbered list of user stories. Each user story should be in the format of:

1. As an <actor>, I want a <feature>, so that <benefit>

<user-story-example>
1. As a mobile bank customer, I want to see balance on my accounts, so that I can make better informed decisions about my spending
</user-story-example>

This list of user stories should be extremely extensive and cover all aspects of the feature.

## Implementation Decisions

A list of implementation decisions that were made. This can include:

- The modules that will be built/modified
- The interfaces of those modules that will be modified
- Technical clarifications from the developer
- Architectural decisions
- Schema changes
- API contracts
- Specific interactions

Do NOT include specific file paths or code snippets. They may end up being outdated very quickly.

Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it within the relevant decision and note briefly that it came from a prototype. Trim to the decision-rich parts — not a working demo, just the important bits.

## Testing Decisions

A list of testing decisions that were made. Include:

- A description of what makes a good test (only test external behavior, not implementation details)
- Which modules will be tested
- Prior art for the tests (i.e. similar types of tests in the codebase)

## Out of Scope

A description of the things that are out of scope for this spec.

## Further Notes

Any further notes about the feature.

</spec-template>
