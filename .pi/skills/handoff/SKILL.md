---
name: handoff
description: Compact the current conversation into a handoff document for another agent to pick up.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

When `AGENTS.md` identifies Firstmate, read [Firstmate compatibility](../FIRSTMATE-COMPATIBILITY.md) before applying this skill.

Use this skill only when the conversation must move to another agent, directory, or colleague.
Use `/stow` instead before a Firstmate context reset or compaction because stow preserves durable knowledge and open work.

Write a handoff document summarising the current conversation so the named recipient can continue the work.
Save it to the operating system's temporary directory rather than the current workspace.

Include a "suggested skills" section in the document, naming which skills the next agent should call the Skill tool for.

Do not duplicate content already captured in other artifacts (specs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.
