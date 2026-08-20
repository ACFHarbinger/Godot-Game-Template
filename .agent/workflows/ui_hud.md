# Workflow: UI/HUD Changes

1. Lay out with containers first, positioned content second — resize the game window during editor preview to confirm the layout holds at multiple aspect ratios (this template's `window/stretch` mode is `canvas_items`/`expand`, see `game/project.godot`).
2. Wire reads from gameplay state through a signal connection or a read-only autoload getter — never a direct write back into `GameSession`/gameplay state from a `Control` script.
3. Mark child nodes the script references as "Access as Unique Name" and use `%Name` instead of a `get_node()` path.
4. If the element will be reused, extract it to its own scene before duplicating the node tree a second time.
