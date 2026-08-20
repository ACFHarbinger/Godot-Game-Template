// Native C++ suite (no Godot process / godot-cpp) for logic that doesn't
// need the engine running — mirrors Project-Mobile-Fortress's
// core/tests/native pattern. Add doctest as a CMake FetchContent dependency
// (see core/CMakeLists.txt) once there's real native logic to test; this
// placeholder just documents the convention.

#include <cassert>

int main() {
    // Replace with doctest once core/src/ has logic worth unit-testing in
    // isolation from the Godot engine.
    assert(1 + 1 == 2);
    return 0;
}
