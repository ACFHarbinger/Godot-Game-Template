cmake_minimum_required(VERSION 3.22)
project(GodotGameTemplateCore CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

# GDExtension is optional: most games never need it, GDScript covers gameplay
# logic fine. This target only exists to prove the native-code path works —
# add real dependencies (physics libs, ECS, codecs...) as your game needs them.
include(FetchContent)
FetchContent_Declare(
    godot-cpp
    GIT_REPOSITORY https://github.com/godotengine/godot-cpp.git
    GIT_TAG        godot-4.3-stable
)
FetchContent_MakeAvailable(godot-cpp)

file(GLOB_RECURSE SOURCES "src/cpp/*.cpp" "src/cpp/*.h" "src/cpp/*.hpp")

add_library(game_template_core SHARED ${SOURCES})
target_link_libraries(game_template_core PRIVATE godot::cpp)

# Output straight into bin/ with the platform/arch suffix the .gdextension
# file expects (mirrors the naming convention below) — no manual copy step.
set_target_properties(game_template_core PROPERTIES
    LIBRARY_OUTPUT_DIRECTORY "${CMAKE_SOURCE_DIR}/bin"
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_SOURCE_DIR}/bin"
)
