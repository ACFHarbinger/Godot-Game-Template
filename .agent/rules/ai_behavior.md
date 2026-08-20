# Rule: AI Behavior Conventions

**Scope:** Any AI-controlled node's script under `core/scripts/`.

## Enforced

1. Every AI-controlled script documents its decision shape (finite state machine, behavior tree, or utility scoring) in a `##` comment at the top of the file.
2. State transitions go through a single `_set_state(next: StringName)` entry point that emits a `state_changed` signal — never mutate the state variable directly from an arbitrary call site.
3. `NavigationAgent2D/3D` path requests are re-issued only on target change, not every frame — polling `get_next_path_position()` every physics frame is fine, re-requesting the full path every frame is not.
4. Utility-scoring curves (if used) are normalized to `[0.0, 1.0]` and documented with their shape (linear/quadratic/logistic/decay).

## Rejected on sight

- A deep `if/elif` chain making a decision an existing state machine or behavior-tree node already owns for that actor.
- Direct state-variable mutation bypassing `_set_state()`.
- Per-frame `NavigationAgent` path re-requests with an unchanged target.
