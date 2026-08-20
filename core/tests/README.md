# Tests

GDScript tests use [GUT](https://github.com/bitwes/Gut) (Godot Unit Test) —
not vendored here to keep this template dependency-free; install it via the
AssetLib panel or `git submodule add https://github.com/bitwes/Gut addons/gut`
before `just test::gdscript` will find anything to run.

`native/` holds the C++ doctest suite for the optional GDExtension core
(only relevant if you keep `core/src/`) — see `test-cpp` in
`tools/test/justfile`.

Naming convention: `test_<thing_under_test>.gd`, one `extends GutTest`
class per file, mirroring the layout of `scripts/`.
