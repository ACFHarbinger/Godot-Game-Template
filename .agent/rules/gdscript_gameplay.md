# Rule: GDScript / GDExtension Gameplay Conventions

**Scope:** All GDScript under `game/scripts/`, and the optional C++ under `game/src/cpp/`.

## Enforced

1. Static typing on every new script (`class_name`, `: Type` on vars/params, `-> Type` on funcs) — GDScript's type checker catches real bugs at parse time and enables editor autocomplete.
2. Signals over direct cross-node mutation — a node reaching into a parent/sibling/child and setting its state directly is the GDScript equivalent of a global-state hack.
3. `@onready var` or unique-name (`%NodeName`) references over `get_node("../../deep/path")` — deep paths break silently on scene restructure.
4. If using GDExtension (`game/src/cpp/`): no C++ exceptions, no raw pointers into GDScript-side scene state — the bound method surface (`_bind_methods()`) is the only crossing point.
5. 100-column soft line length, tabs for indentation (GDScript/`gdformat` convention), `##` doc-comments on public `class_name` scripts and non-obvious exported members.

## Rejected on sight

- A new script with untyped `func`/`var` declarations.
- Cross-node mutation bypassing a signal where one already exists for that purpose.
- A GDExtension class that stores a raw pointer/reference into GDScript-managed `Node` state across calls instead of looking it up fresh or passing it explicitly.
