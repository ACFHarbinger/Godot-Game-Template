# Rule: UI/HUD Conventions

**Scope:** `Control`-derived nodes under `game/scenes/` and `game/scripts/ui/`.

## Enforced

1. UI reads simulation/gameplay state via signals or a read-only autoload accessor — it never mutates gameplay state directly (§3.1 of `.agent/AGENTS.md`).
2. Use unique-name access (`%NodeName`, enabled per-node via "Access as Unique Name" in the editor) for UI child-node references, not brittle `get_node()` paths.
3. Anchors/containers (`VBoxContainer`, `CenterContainer`, etc.) over manual `position`/`size` on `Control` nodes — manual positioning breaks on different viewport sizes/aspect ratios.
4. Reusable UI (buttons, dialogs, HUD elements used in 2+ places) becomes its own scene, not copy-pasted node trees.

## Rejected on sight

- A `Control` script that calls into `GameSession`/gameplay autoloads to *set* state rather than just read it, bypassing an event/signal path that exists for that purpose.
- Manually positioned UI elements with no container, where a container would handle resizing correctly.
