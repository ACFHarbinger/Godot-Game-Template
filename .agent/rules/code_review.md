# Rule: Code Review Conventions

**Scope:** Applies to every PR against `main`.

## Enforced

1. Apply the severity protocol in `.agent/AGENTS.md` §7 — CRITICAL/HIGH findings block merge, MEDIUM/LOW are noted but non-blocking.
2. A review that touches physics/collision, AI state machines, or GDExtension bound methods must explicitly confirm the corresponding domain rule file (`.agent/rules/physics_collision.md`, `ai_behavior.md`, `gdscript_gameplay.md`) was followed, not just that the diff "looks fine."
3. Flag any new script missing type hints, any new physics body missing an explicit layer/mask, and any cross-node mutation that should have been a signal.

## Rejected on sight

- A review approval with no mention of whether CI (`just check`) passed.
- Rubber-stamping a diff that introduces untyped GDScript or default collision layers without comment.
