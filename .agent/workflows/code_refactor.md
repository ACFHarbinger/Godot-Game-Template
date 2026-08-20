# Workflow: Refactor Changes

1. Grep the whole `game/` tree (scripts, `.tscn`, `.tres`) for the symbol being renamed/moved before touching it.
2. Make the structural change alone — resist bundling in an unrelated fix.
3. Open the affected scene(s) in the editor and confirm no broken signal-connection warnings appear in the output panel.
4. Run `just test::all` — a refactor with no behavior change should leave every test outcome identical.
