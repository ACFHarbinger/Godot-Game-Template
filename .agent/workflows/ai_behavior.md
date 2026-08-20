# Workflow: AI Behavior Changes

1. Confirm which decision shape the actor already uses (check the `##` header comment) before adding a new transition — don't mix an ad-hoc `if/elif` into a script that already documents itself as a formal state machine.
2. Add the new state/transition, wire it through `_set_state()`, and confirm `state_changed` fires with the right argument in a quick manual test.
3. If adding a new utility-scoring consideration, normalize its output to `[0.0, 1.0]` and note the curve shape in a comment next to it.
4. Run `just test::gdscript -- --tags=ai` and manually observe the actor in `just build::editor` for at least one full state cycle — deadlocked/looping transitions are easy to miss in a unit test alone.
