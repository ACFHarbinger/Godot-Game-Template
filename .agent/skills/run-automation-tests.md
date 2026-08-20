# Skill: Run the Test Suite

1. `just test::gdscript` — headless GUT run over `game/tests/`.
2. `just test::cpp` — doctest run over `game/tests/native/` (only relevant if `game/src/` exists).
3. `just test::all` — both, plus whatever `just check` bundles for the full local gate.
4. Tag-filtered runs: `just test::gdscript -- --tags=physics` (or `ai`, `gameplay`, etc.) for a faster iteration loop on one domain.
