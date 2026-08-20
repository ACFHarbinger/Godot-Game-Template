# Skill: Run the Test Suite

1. `just test::gdscript` — headless GUT run over `core/tests/`.
2. `just test::cpp` — doctest run over `core/tests/native/` (only relevant if `core/src/` exists).
3. `just test::all` — both, plus whatever `just check` bundles for the full local gate.
4. Tag-filtered runs: `just test::gdscript -- --tags=physics` (or `ai`, `gameplay`, etc.) for a faster iteration loop on one domain.
