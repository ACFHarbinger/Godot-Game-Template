# Workflow: Animation Changes

1. Check whether the target node already has an `AnimationTree` — if it has 2+ states already, extend the state machine rather than adding a parallel `play()` call from gameplay code.
2. Add gameplay-triggering hooks as method-call/signal tracks inside the animation itself, not as `_process()` frame-position polling.
3. Preview the animation in the editor before wiring gameplay to it — confirm the trigger frame lines up with the visual moment it's meant to represent.
4. Run `just test::gdscript -- --tags=animation` if a test exists for the triggered gameplay effect (e.g. a hit-frame damage application).
