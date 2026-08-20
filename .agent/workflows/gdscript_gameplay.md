# Workflow: GDScript/GDExtension Gameplay Changes

1. Add type hints as you write, not as a cleanup pass afterward — `gdlint` will flag anything missed, but catching it live is faster.
2. If the new logic needs to affect another node, check for an existing signal first; add one (documented, named in past tense for "this happened" events — `died`, `selected`, `phase_changed`) if none exists.
3. Run `just validation::gdscript` before committing.
4. If touching `game/src/cpp/`: rebuild (`just build::cpp`) and confirm the change is visible from GDScript before considering it done — a GDExtension change that only compiles but was never actually loaded/tested from the Godot side is not verified.
