# Rule: Refactor Conventions

**Scope:** Any structural change to existing GDScript/C++ under `game/`.

## Enforced

1. A refactor commit touches only structure (renames, extraction, reorganization) — no behavior change bundled in the same commit as a pure refactor, so a regression can be bisected to one or the other.
2. Renaming a `class_name`, signal, or exported property requires grepping the whole `game/` tree for the old name first — Godot doesn't error at parse time on a stale string reference in a `.tscn` signal connection.
3. Extracting a shared autoload/utility only after the same logic appears in 3+ places (mirrors the org's general "three similar lines beats a premature abstraction" rule) — don't pre-abstract a pattern seen twice.

## Rejected on sight

- A refactor PR that also changes observable gameplay behavior without calling that out explicitly.
- A rename that leaves a scene file's signal connection pointing at a since-renamed method (Godot fails silently/warns at scene load, not at edit time).
