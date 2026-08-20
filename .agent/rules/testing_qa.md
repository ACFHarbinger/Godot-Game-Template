# Rule: Testing & QA Conventions

**Scope:** `game/tests/` (GUT for GDScript, doctest for native C++).

## Enforced

1. New gameplay logic gets a GUT test in `game/tests/` named `test_<thing_under_test>.gd`, mirroring the `game/scripts/` layout it tests.
2. Tests must run headlessly (`just test::gdscript`) — no test that only passes inside the interactive editor.
3. Any bug fix lands with a regression test that fails on the pre-fix code and passes after — a fix with no accompanying test is unverified by definition.
4. Native C++ logic in `game/src/cpp/` gets a doctest case in `game/tests/native/` for anything beyond trivial glue code.

## Rejected on sight

- A bug fix PR with no new/updated test.
- A test that depends on manual editor interaction to pass.
