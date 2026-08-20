# core/

The actual Godot 4.x project — open `project.godot` in the Godot editor, or
build/export it headlessly via the root `justfile` (`just build::*`).

| Path | Purpose |
| --- | --- |
| `project.godot` | Engine config. `run/main_scene` points at `scenes/main_menu.tscn`. |
| `scenes/` | `.tscn` scene files. |
| `scripts/` | GDScript, mirroring `scenes/` by feature (`ui/`, `autoload/`). |
| `src/cpp/` | Optional GDExtension native code — see `BUILD_CPP.md`. Delete freely if unused. |
| `bin/` | Compiled GDExtension binaries (see `.gitignore` — committed for template convenience; build in CI for a real project instead). |
| `tests/` | GDScript (GUT) and native C++ (doctest) test suites — see `tests/README.md`. |
| `export_presets.cfg` | Cross-platform export target definitions — see `EXPORT_MOBILE.md` for the Android/iOS tradeoff this template made. |

## First run

```bash
just build::editor      # opens the project in the Godot editor
just build::run         # headless-runs main_scene, confirms nothing is broken
```
