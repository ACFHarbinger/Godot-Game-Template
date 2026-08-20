# Scaffold Build Report — Godot-Game-Template

Built 2026-08-20. Two attempts to delegate this build to the external `agy`
CLI (Antigravity/Claude) both failed — the first hit `agy`'s default 5-minute
print-mode timeout mid-research, the second ran to a clean exit but had
written nothing to disk (stopped mid-research again). This build was done
directly instead, no further delegation.

## What was built

- `game/` — a minimal but real Godot 4.3 project: `project.godot`, a
  `main_menu.tscn`/`main_menu.gd` scene wired to a `GameSession` autoload
  (`game/scripts/autoload/game_session.gd`), proving the scene tree +
  autoload + export pipeline work end to end. `game/icon.svg` is a
  placeholder, not real art.
- `game/src/cpp/` — an optional GDExtension example (`ExampleNode.ping()`
  returning `"pong"`), built via CMake `FetchContent` of `godot-cpp` only
  (no ECS/serialization libraries) — see the tradeoff note below.
- `game/export_presets.cfg` — Linux/Windows/macOS/Android/iOS export preset
  shapes.
- `.agent/` — full AI-assistant directory: `AGENTS.md` (13-section reference
  mirroring Unreal-Game-Template's structure), `rules/`+`workflows/` for 13
  domain topics (physics, AI, animation, audio, gdscript_gameplay, refactor,
  review, documentation, debug, networking, planning, testing, UI), 5
  `skills/`, 7 `prompts/`, and the `chat/claude/gemini/grok` cross-agent
  subagent-delegation directories (copied from Unreal-Game-Template with
  engine-specific text swapped — those files were already engine-agnostic
  in substance).
- `git/` — repo automation (ProjectV2 board-sync `scripts/`, git `hooks/`,
  `config/`, `messages/`, `CODEOWNERS`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`,
  `codecov.yaml`) — copied from Unreal-Game-Template's `Git/` (the Python
  scripts were already engine-agnostic) with `Docs/Moon` → `docs/moon`
  path fixups and lowercase directory naming to match Mobile-Game-Template/
  Project-Mobile-Fortress's convention rather than Unreal-Game-Template's
  PascalCase outlier.
- Multi-forge CI: `.github/`, `.gitea/`, `.forgejo/`, `.gitlab/` — `ci.yml`
  actually runs on stock hosted runners (lint via gdformat/gdlint, headless
  import/GDExtension-build/run/test), unlike Unreal-Game-Template's version
  which is gated behind a `[self-hosted, ue5]` runner label. `agent_sync`/
  `agent-sync` mirrors the board-sync workflow with path fixups.
- `docs/` — `ARCHITECTURE.md`, `adr/0001-record-architecture-decisions.md`,
  `moon/ROADMAP.md` (5 phases, links straight to `.agent/rules/*.md` instead
  of a separate `docs/moon/roadmaps/` subtree), `moon/CHANGELOG.md`.
- `.devcontainer/` — vendors the Godot headless binary directly (unlike
  Unreal Engine, small/redistributable enough to fetch in a Dockerfile), plus
  gdtoolkit and an optional C++ toolchain for GDExtension work.
- Root files: `justfile` + `tools/{build,test,validation,dev,docs,ci,helper}/
  justfile`, `LICENSE` (dual AGPL-3.0/commercial, copied verbatim from
  Unreal-Game-Template with the project name swapped), `README.md`,
  `CLAUDE.md`/`GEMINI.md`, `.editorconfig`, `.gitignore`, `.gitmessage`,
  `.pre-commit-config.yaml`, `pyproject.toml` (for `git/scripts/`'s deps).

## Design decisions

**GDExtension is optional, GDScript-first.** `game/src/cpp/` exists only to
prove the native-code boundary works — most Godot games never need it.
Kept deliberately dependency-light (godot-cpp only) rather than mirroring
Project-Mobile-Fortress's EnTT/FlatBuffers-based ECS core, since that's
PMF-specific architecture, not generic template material.

**No native Android/iOS wrapper apps — the biggest tradeoff.**
Project-Mobile-Fortress wraps its Godot core in native `android/` (Gradle)
and `ios/` (Xcode+Swift) shell apps to embed platform-native UI/store/ad
SDKs. This template exports straight from Godot's built-in exporter
instead (`game/export_presets.cfg` presets 3/4, documented in
`game/EXPORT_MOBILE.md`). Reasoning: maintaining two extra build systems
and native-language glue code is real ongoing cost that only pays for
itself once a project actually needs platform-native chrome — most new
cross-platform Godot projects don't, on day one. If a project does need it,
PMF's `android/`/`ios/` directories are the reference implementation to
copy from later (Phase 5.2 in `docs/moon/ROADMAP.md`).

**Lowercase directory convention (`game/`, `git/`, `tools/`, `docs/`), not
Unreal-Game-Template's PascalCase (`Source/`, `Git/`, `Tools/`, `Docs/`).**
Matched Mobile-Game-Template/Project-Mobile-Fortress instead, since those
are the closer siblings for a non-Windows-centric, cross-platform engine.

## What was deliberately left out or simplified

- **No docs website** (Unreal-Game-Template ships a full `Docs/Website/`
  Vue+Vite site and a GitLab Pages mkdocs job). Skipped for scope — a
  template repo's docs don't need a published site until a real project
  actually wants one. `tools/docs/justfile` has a placeholder comment
  noting this.
- **No Structurizr C4 workspace** (Unreal-Game-Template has one under
  `Docs/Structurizr/`). Skipped — premature for an unbuilt game.
- **No `docs/moon/roadmaps/*.md` per-domain subtree.** `ROADMAP.md` links
  directly to `.agent/rules/*.md` for domain rationale instead. A template
  repo's roadmap doesn't need that extra layer of indirection until a real
  project's backlog actually outgrows one file.
- **No GUT (Godot Unit Test) addon vendored.** `game/tests/README.md`
  documents installing it via `git submodule add` or the AssetLib panel —
  not vendored here to keep the template dependency-free by default.
  `just test::gdscript` will fail with a clear message until it's installed.
- **`game/tests/native/example_node_test.cpp` is a bare-assert placeholder,
  not a doctest suite.** No doctest CMake target is wired into
  `game/CMakeLists.txt` — `game/tests/README.md` and `tools/test/justfile`'s
  `cpp` recipe both document this as intentional until there's real native
  logic worth testing in isolation.
- **`docs/Design/*` (game/audio/technical design docs, pitch deck) not
  included.** Those are meaningful once a real game concept exists; a
  template repo has nothing to put in them yet.

## What a human reviewer should double-check

1. **`game/export_presets.cfg` UUIDs/paths.** Written by hand as a
   plausible starting shape (see the file's own header comment) — open
   Project > Export in the actual Godot editor once and let it rewrite the
   file with real preset UUIDs before relying on it for a real export.
2. **`game/main_menu.tscn`'s embedded `uid://` value** was hand-authored,
   not generated by the Godot editor — open the project once and let Godot
   regenerate/validate it; a hand-typed UID could theoretically collide,
   though the odds are astronomically low.
3. **`.devcontainer/Dockerfile`'s Godot download URL/version pin** — verify
   `godot-4.3-stable` is still the intended pin by the time this template
   is actually used; Godot ships new stable releases regularly.
4. **`git/scripts/*.py` were copied, not re-tested** — they're already
   engine-agnostic (GitHub/Gitea/GitLab ProjectV2 board automation), but
   verify `agent_tools.py`'s GraphQL calls still work against current API
   schemas before relying on `git/scripts/sync_backlog.py` in production.
5. **CI's `GODOT_VERSION_STABLE` env var is duplicated** across
   `.github/workflows/ci.yml`, `.gitea/.forgejo` copies, `.gitlab/.gitlab-ci.yml`,
   and `.devcontainer/Dockerfile` — bumping the Godot version means editing
   all four/five, there's no single source of truth for it yet.
6. **No actual git remote was configured or pushed by this build** — per
   the task instructions, that's reserved for the orchestrating session.
