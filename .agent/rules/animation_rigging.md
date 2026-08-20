# Rule: Animation Conventions

**Scope:** `AnimationPlayer`/`AnimationTree` usage under `core/scenes/`.

## Enforced

1. Prefer `AnimationTree` state-machine blending over manually calling `AnimationPlayer.play()` from gameplay code once an actor has more than 2-3 animation states — manual `play()` calls scattered across a script are how animation logic and gameplay logic end up tangled.
2. Animation-driven gameplay events (hit frames, footstep triggers) use `AnimationPlayer` method-call or signal tracks, not a hardcoded frame-number check in `_process()`.
3. Blend times are named constants, not magic numbers repeated at each `travel()`/`blend_animation()` call site.

## Rejected on sight

- Gameplay logic that infers animation progress by polling `AnimationPlayer.current_animation_position` instead of using a signal/method-call track.
- Skeleton/bone-name string literals repeated across multiple scripts instead of a shared constant.
