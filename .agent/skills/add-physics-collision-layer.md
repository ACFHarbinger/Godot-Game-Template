# Skill: Add a New Physics Collision Layer

1. Open the shared `Layers` constant table (autoload or `const` dict) referenced from `.agent/rules/physics_collision.md`.
2. Append the new bit with a one-line comment describing what it represents — never reuse or renumber an existing bit.
3. Set `collision_layer`/`collision_mask` explicitly on every body that should participate in the new layer.
4. Add/update a GUT test tagged `physics` covering the new interaction, then manually confirm in `just build::editor`.
