# game/src/schema/

Data/resource schema definitions for this game: save-file format, level/entity
data, and any other structured data the game reads or writes. Keep the schema
as the single source of truth and generate/validate against it rather than
letting save-file or level-data shape drift implicitly across scripts.

Suggested formats, pick what fits the project:

- **JSON Schema** (`*.schema.json`) for data validated at load time via a
  GDScript or native validator.
- **Godot `Resource` scripts** (`class_name`-annotated `.gd` under `resources/`
  elsewhere) when the schema *is* the Godot type itself.
- **FlatBuffers** (`*.fbs`) if the project needs a compact binary save format
  with backward-compatible schema evolution (see Project-Mobile-Fortress's
  `game/src/schema/simulation_state.fbs` for a real example of this pattern).

Empty by default -- add schema files here as the game's data shapes solidify.
