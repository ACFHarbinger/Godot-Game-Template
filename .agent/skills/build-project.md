# Skill: Build the Project

1. `just build::import` — headlessly import all assets (needed on a fresh clone before anything else works).
2. `just build::cpp` — build the optional GDExtension, if `core/src/` is present.
3. `just build::editor` — open the project in the Godot editor, or `just build::run` for a headless smoke run.
4. `just build::export-linux` (or `-windows`/`-macos`/`-android`/`-ios`) — produce a distributable export using `core/export_presets.cfg`.
