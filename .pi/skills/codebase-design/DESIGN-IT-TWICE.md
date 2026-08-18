# Design It Twice

When the captain wants alternative interfaces for a chosen deepening candidate, use parallel Firstmate planning scouts.
The method follows Ousterhout's "Design It Twice" principle because the first plausible interface is unlikely to be the strongest.

Use the vocabulary in [SKILL.md](SKILL.md): **module**, **interface**, **seam**, **adapter**, **leverage**, and **locality**.
The result is a knowledge deliverable and does not authorize implementation.

## Process

### 1. Frame the problem space

Before dispatch, write a captain-facing explanation of the problem space:

- The constraints every interface must satisfy.
- The dependencies involved and their categories from [DEEPENING.md](DEEPENING.md).
- A rough illustrative code sketch that makes the constraints concrete without proposing a winner.

Present that explanation, then proceed with every independent design scout unless the captain changes the scope.

### 2. Commission independent design scouts

Use Firstmate's normal scout dispatch and supervision procedure to commission at least three independent designs.
Give each scout the same project evidence and vocabulary but a different design constraint:

- Scout 1 minimizes the interface and aims for one to three entry points with high leverage.
- Scout 2 maximizes flexibility across the accepted use cases and extension needs.
- Scout 3 optimizes for the most common caller and makes the default path trivial.
- Scout 4, when relevant, designs ports and adapters for cross-seam dependencies.

Each scout report must provide:

1. The interface, including types, methods, parameters, invariants, ordering, and error modes.
2. A usage example showing how callers use it.
3. The implementation complexity hidden behind the seam.
4. The dependency and adapter strategy from [DEEPENING.md](DEEPENING.md).
5. The trade-offs in depth, leverage, locality, and seam placement.

The scouts leave project files unchanged.

### 3. Present and compare

Present the designs sequentially so the captain can absorb each one.
Compare them in prose by depth, locality, seam placement, and fit to the accepted constraints.
Recommend the strongest design and explain why.
When a hybrid is stronger, name exactly which elements combine and why they remain coherent.
Route any resulting implementation or project-documentation work through a separate Firstmate authorization and project task.
