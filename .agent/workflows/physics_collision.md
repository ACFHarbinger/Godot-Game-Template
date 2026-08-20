# Workflow: Physics/Collision Changes

1. Identify which existing layer(s) the new body needs to collide with — check the `Layers` constant table before inventing a new bit.
2. Set `collision_layer` (what this body *is*) and `collision_mask` (what this body *detects*) explicitly in the scene or in `_ready()`.
3. If adding a new layer: append to the constant table, document what it represents in a one-line comment, and re-run `just test::gdscript -- --tags=physics`.
4. Run the scene manually (`just build::editor`) and confirm the new body actually collides/doesn't-collide as intended — layer/mask mistakes are easy to get backwards and don't always throw errors.
