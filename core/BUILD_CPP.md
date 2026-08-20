# Building the optional GDExtension

The C++ under `src/cpp/` is entirely optional — delete `CMakeLists.txt`,
`src/`, and `game_template_core.gdextension` if your game never needs native
code. GDScript alone covers most gameplay logic; reach for GDExtension only
for CPU-bound work GDScript can't keep up with (large-scale simulation,
custom physics, codec/format bindings).

```bash
cmake -S core -B core/build -DCMAKE_BUILD_TYPE=Release
cmake --build core/build --parallel
```

The build writes `libgame_template_core.<platform>.<arch>.<ext>` straight
into `core/bin/`, matching the paths `game_template_core.gdextension`
expects — no manual copy step. Open the project in the Godot editor (or run
`just build::export-linux` etc.) afterward and `ExampleNode.ping()` should
return `"pong"` from GDScript.

First build fetches `godot-cpp` via CMake `FetchContent` and compiles it —
expect several minutes on a cold build; subsequent builds are incremental.
