# game/

The actual Godot 4.x project — open `project.godot` in the Godot editor, or
build/export it headlessly via the root `justfile` (`just build::*`).

Ships with no starter scene: `run/main_scene` is intentionally unset in
`project.godot` (see the comment there). Build your first scene against the
design docs under `docs/design/` rather than a placeholder menu that would
just get deleted anyway.

| Path | Purpose |
| --- | --- |
| `project.godot` | Engine config. No `run/main_scene` set yet — see above. |
| `scripts/` | GDScript, by feature (`autoload/` today; add more as scenes land). |
| `src/cpp/` | Optional GDExtension native code — see `BUILD_CPP.md`. Delete freely if unused. |
| `src/schema/` | Data/resource schema definitions (save format, level data) — see `src/schema/README.md`. |
| `bin/` | Compiled GDExtension binaries (see `.gitignore` — committed for template convenience; build in CI for a real project instead). |
| `tests/` | GDScript (GUT) and native C++ (doctest) test suites — see `tests/README.md`. |
| `export_presets.cfg` | Cross-platform export target definitions — see `EXPORT_MOBILE.md` for the Android/iOS tradeoff this template made. |

## First run

```bash
just build::editor      # opens the project in the Godot editor
```

There's no scene to headless-run yet (`build::run` needs `run/main_scene`
set) -- that lands once a project built from this template has a real
first scene.
