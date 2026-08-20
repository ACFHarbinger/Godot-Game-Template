# Rule: Physics & Collision Conventions

**Scope:** All `RigidBody2D/3D`, `CharacterBody2D/3D`, `Area2D/3D` nodes under `game/scenes/` and `game/scripts/`.

## Enforced

1. Every new physics body sets `collision_layer`/`collision_mask` explicitly — never leave the engine default (layer 1, mask 1, "collides with everything").
2. Layer/mask bit values live as named constants in one place (an autoload or a `const Layers` dictionary), not as bare integers scattered across scenes.
3. Player-controlled bodies use `move_and_slide()` (2D/3D `CharacterBody`), not manual `position +=` — manual position mutation skips collision response entirely.
4. Any RNG feeding physics (spawn jitter, impulse direction) that a replay or networked session will replay uses a seeded `RandomNumberGenerator`, never the global `randi()`/`randf()`.
5. `Area2D/3D` signals (`body_entered`, `area_entered`) are connected explicitly per use — don't leave unused monitoring enabled on nodes that don't need it; it costs a broadphase check every physics frame.

## Rejected on sight

- A new body type with no entry in the layer/mask constant table.
- Renumbering an existing layer bit without a documented migration (every scene's saved bitmask breaks silently).
- Physics-affecting logic inside `_process()` instead of `_physics_process()` — the former runs at a variable framerate, the latter at the fixed physics tick.
