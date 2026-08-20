# Feature Implementation Prompt

**Intent:** Drive a scoped feature implementation that follows this template's conventions end to end.

## The Prompt

Implement [FEATURE DESCRIPTION] following `.agent/AGENTS.md`'s conventions:

1. Statically-typed GDScript, `##` doc-comments on any new public `class_name` script.
2. Any cross-node interaction goes through a signal, not direct mutation.
3. Any new physics body gets an explicit collision layer/mask from the shared `Layers` table.
4. Add a GUT test in `game/tests/` covering the happy path plus at least one boundary condition.
5. If the feature completes a `docs/moon/ROADMAP.md` item, move it to `docs/moon/CHANGELOG.md` in the same change.

Report back: files touched, the module boundary(ies) crossed (§3), and the test(s) added.
