# Phase boundaries

A **phase** is a chunk of work inside a session — the discussion, the decomposition, the supervision of an authorized implementation. The definition is fuzzy on purpose: a phase ends when you think *"ok, we're done with that"*.

The **phase boundary** is the gap between two phases, and it is the only place this decision belongs. Mid-phase there is no decision to make — continue. Resetting or compacting mid-phase makes the session lose the thread.

## The four moves

| Move | What it does |
| ---- | ------------ |
| **Continue** | Stay in the session. No context switch at all. |
| **Firstmate scout** | Send a bounded question to its own context through the normal scout lifecycle and get a scout report back. |
| **`/handoff`** | Write a portable markdown file and seed a session in another agent, directory, or colleague's hands. |
| **`/stow` then reset** | Record durable knowledge and open work, then let Firstmate reset or compact the context. |

## The tree

Work top to bottom at the boundary. The first **yes** wins.

**1. Can you continue in this session?** Two things make the answer yes: the next phase needs this phase as a **primary source**, or you have enough context left for the next phase to fit. Discussion → decomposition is the standard yes: the decomposition wants the reasoning verbatim, not a summary of it. Continue costs nothing and loses nothing, so rule it out before anything else.

**2. Can a bounded question be answered independently?** If the next piece of work is scoped tightly enough to run without steering — project investigation, a cited research question, a prototype that answers one design question, an explicitly requested standalone review — commission a **Firstmate scout** and leave this session untouched. The scout report is the durable record of what it found.

**3. Do you need portability?** `/handoff` is narrow. You need it only when the work is travelling to a **different agent or harness**, a **different directory or repository**, or a **colleague**. If nothing is travelling, you don't need it.

**4. Otherwise the boundary is a context reset.** `/stow` owns preservation: run it *before* Firstmate clears or compacts, so durable knowledge, decisions, and open work survive as Firstmate-owned records rather than as a summary that may flatten them. Never rely on a compaction summary to carry a decision that has no durable record — a fresh session that is confidently wrong about a flattened decision is the failure mode this ordering exists to prevent.

Nothing here overrides `AGENTS.md`. A phase boundary is a context decision, not authorization to implement, land, or discard anything.

## Primary and secondary sources

Every move that ends this session's context turns a **primary source** into a **secondary source** — the session as it happened, replaced by a record of it. Commissioning a scout is not one of them: this session keeps its primary context and gains a report. The trade for the two lossy moves is always the same shape:

| Source | Information | Noise | Room to move |
| ------ | ----------- | ----- | ------------ |
| Primary (Continue, with or without a scout) | Full | Lots | Little |
| Secondary (`/handoff`, `/stow` + reset) | Lossy | Less | Lots |

This is why question 1 comes first. You only pay the lossiness when staying costs more than it saves.

## These are judgement calls

The questions are not objective — each has taste in it, and the same boundary can go two ways on two days. The value is in asking them **in order**, at the boundary rather than in the middle of the work.
