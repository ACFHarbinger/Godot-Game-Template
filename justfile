# Godot-Game-Template - Root Justfile
# https://github.com/casey/just
# Entry point. All recipes delegate to sub-modules via `mod`.
# Invoke sub-module recipes directly with double-colon notation: just build::editor
# Or use the root shorthands defined below.

set shell := ["bash", "-c"]
set unstable := true

red := '\033[0;31m'
green := '\033[0;32m'
yellow := '\033[0;33m'
blue := '\033[0;34m'
purple := '\033[0;35m'
cyan := '\033[0;36m'
bold := '\033[1m'
reset := '\033[0m'

# --- Submodules ---

mod build 'tools/build'
mod ci 'tools/ci'
mod dev 'tools/dev'
mod docs 'tools/docs'
mod helper 'tools/helper'
mod test 'tools/test'
mod validation 'tools/validation'

# --- Default target ---

default: help

# --- Help ---

help: helper::_print_header
    @echo -e "{{bold}}Setup{{reset}}"
    @echo "  just dev::setup                  Install tooling, pre-commit hooks, git/ hooks"
    @echo "  just build::import                Headless asset import (needed after a fresh clone)"
    @echo ""
    @echo -e "{{bold}}Build{{reset}}"
    @echo "  just build::cpp                   Build the optional GDExtension (game/src/)"
    @echo "  just build::export-linux          (also -windows, -macos, -android, -ios)"
    @echo "  just build::all                   GDExtension + all desktop exports"
    @echo ""
    @echo -e "{{bold}}Run{{reset}}"
    @echo "  just build::editor                Open the project in the Godot editor"
    @echo "  just build::run                   Headless-run the main scene (smoke test)"
    @echo ""
    @echo -e "{{bold}}Test / QA{{reset}}"
    @echo "  just test::gdscript               Headless GUT run"
    @echo "  just test::cpp                    Native C++ suite (if game/src/ present)"
    @echo "  just test::all                    Both"
    @echo ""
    @echo -e "{{bold}}Lint / Format{{reset}}"
    @echo "  just validation::gdscript         gdformat/gdlint --check"
    @echo "  just validation::fix              gdformat -i"
    @echo ""
    @echo -e "{{bold}}Maintenance{{reset}}"
    @echo "  just clean                        Remove .godot/, build/, exports/"
    @echo ""
    @echo "Run 'just <module>::' with no recipe to list that module's recipes, e.g. 'just build::'"

# --- Shorthands ---

# Full local pre-PR gate: lint, headless build, all tests
check: validation::gdscript build::import build::cpp build::run test::all
    @echo -e "{{green}}✓ All local checks passed.{{reset}}"

# Remove all engine-regenerated build artifacts
clean: dev::clean
