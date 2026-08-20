# Rule: Reasoning & Planning Conventions

**Scope:** How an AI assistant should approach non-trivial tasks in this repo.

## Enforced

1. Before implementing a multi-file change, state the plan in terms of `core/` module boundaries (§3 of `.agent/AGENTS.md`) — which scripts/scenes are touched and why, not just "implement feature X."
2. Prefer the smallest change that satisfies the actual request — no speculative abstraction, no unrequested refactor bundled into a feature change (see `.agent/rules/code_refactor.md`).
3. When a design decision has a real tradeoff (e.g. GDExtension vs. pure GDScript for a hot path), name the alternative considered and why it was rejected, in a commit message or doc note — not just the choice made.

## Rejected on sight

- A "while I was in there" refactor bundled into an unrelated feature commit.
- A plan that skips stating which `core/` boundary (§3) a change crosses, for anything touching more than one script.
