# Documentation Update Prompt

**Intent:** Keep `docs/` and `.agent/` in sync with a landed change, per `.agent/rules/documentation.md`.

## The Prompt

The following change just landed: [DESCRIBE CHANGE / PASTE COMMIT]. Update documentation:

1. If it completes a `docs/moon/ROADMAP.md` item, move that row to `docs/moon/CHANGELOG.md`.
2. If it changes `game/`'s module boundaries, update `docs/ARCHITECTURE.md`.
3. If it introduces a new public `class_name` script, confirm it has a `##` doc-comment.
4. If it reflects a real design tradeoff, add a short ADR entry under `docs/adr/`.

Keep every addition terse — one sentence of "why," not a restatement of the diff.
