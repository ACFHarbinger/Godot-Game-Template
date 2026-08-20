# Workflow: Adding/Running Tests

1. Write the failing test first when fixing a bug — confirm it actually fails against current `main` before applying the fix.
2. Run `just test::gdscript` (and `just test::cpp` if `core/src/` was touched) locally before pushing.
3. For a new feature, cover at minimum: the happy path, one boundary condition, and one determinism check if RNG/state machines are involved (see `.agent/AGENTS.md` §11.3).
4. CI (`.github/.gitea/.forgejo/.gitlab` workflows) re-runs the same `just test::all` gate — a change that passes locally but not in CI usually means an environment/import-order assumption snuck in.
