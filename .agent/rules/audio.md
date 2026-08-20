# Rule: Audio Conventions

**Scope:** `AudioStreamPlayer`/`AudioStreamPlayer2D/3D` usage and the audio bus layout.

## Enforced

1. Every `AudioStreamPlayer*` sets an explicit `bus` (never left on the implicit `"Master"` bus) — buses are how mix/ducking/mute-by-category works, and everything landing on Master defeats that.
2. One-shot SFX use a pooled/reused `AudioStreamPlayer` (or `AudioStreamPlayer.finished` auto-`queue_free()` on a spawned instance) — never a bare `AudioStreamPlayer` left in the tree accumulating instances.
3. Spatial audio (`AudioStreamPlayer2D/3D`) sets `max_distance`/`attenuation` deliberately per sound category — footsteps and UI blips should not use the same falloff curve as an explosion.

## Rejected on sight

- New sound playback with no bus assignment.
- A new `AudioStreamPlayer` instantiated per play-call without a cleanup path (`finished` signal or explicit `queue_free()`).
