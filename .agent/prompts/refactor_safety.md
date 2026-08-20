# Refactor Safety Prompt

**Intent:** Confirm a refactor is behavior-preserving before merging, per `.agent/rules/code_refactor.md`.

## The Prompt

The following diff claims to be a pure refactor (structure only, no behavior change): [PASTE DIFF].

1. Confirm no gameplay-observable behavior changed — flag anything that looks like it could (changed default values, changed signal argument order, changed evaluation order in a way that could matter).
2. Grep the rest of `core/` for any renamed symbol's old name — confirm no stale reference remains in a `.tscn` signal connection or another script.
3. Confirm `just test::all` produces identical outcomes before and after.

If any behavior change is detected, say so explicitly and recommend splitting it into its own commit rather than approving as-is.
