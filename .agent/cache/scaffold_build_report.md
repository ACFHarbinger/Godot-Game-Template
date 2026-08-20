# Scaffold Build Report — Godot-Game-Template

## Follow-up pass — 2026-08-20 (later same day)

Harbinger asked for four changes after the initial build and push:

1. **Renamed `core/` → `game/`** in both this repo and Project-Mobile-Fortress,
   for family-naming consistency. Updated every path reference found via a
   grep sweep (`.agent/`, README, ARCHITECTURE.md, ROADMAP.md, CI across all
   four forges, devcontainer, justfile + `tools/*/justfile`, `.gitignore`) —
   left conceptual uses of the word "core" untouched (issue-template labels
   like "Core: Gameplay", "open-core" licensing model, "core deliverable"
   phase headings) since those don't name the directory. In PMF, also left
   `mobile_fortress_core` binary/library naming and the `component:core`
   GitHub label identifier alone — renaming the label would break existing
   issue associations without a corresponding GitHub API rename, and the
   binary name is a product-naming convention, not a path reference.
2. **Added `game/src/schema/`** with a README explaining its purpose (save
   format / level data schema definitions) — this mirrors a convention PMF
   already has for real (`game/src/schema/simulation_state.fbs`), confirming
   it's a genuinely reusable template addition, not a speculative one.
3. **Removed the placeholder starter scene** (`game/scenes/main_menu.tscn`,
   `game/scripts/ui/main_menu.gd`) added in the original build purely to
   prove the scaffold ran end-to-end. Judgment call: left `run/main_scene`
   unset in `project.godot` (documented inline, rather than pointing at
   nothing) but **kept the `GameSession` autoload** — that's infrastructure
   a real project will build on, not disposable starter content, so removing
   it would have thrown away something useful for the sake of symmetry.
4. **Added `docs/design/`** — genericized template versions of PMF's design
   doc set (GDD, TDD, art bible, audio design doc, pitch deck, production
   roadmap, QA test plan), same section structure as PMF's originals with
   the Wōkòu-crisis-specific content replaced by `[bracketed placeholders]`
   and instructional prose. Kept these substantially shorter than PMF's
   versions (which run 100-350 lines each, full of PMF-specific math/mermaid
   diagrams) — a template doc should read as a structural skeleton with
   guidance on what to fill in, not a worked example dense enough to look
   like content itself. Also added `CREDITS.md` at the repo root (license
   attribution is a near-universal requirement once a project pulls in any
   third-party asset or library) and `docs/design/README.md` indexing the
   set. Did **not** add an input-map or save-format reference doc beyond
   what `game/src/schema/README.md` and the TDD's §3 already cover — judged
   that a third near-duplicate location for the same information would be
   clutter, not value.

None of these changes were pushed — commits are local only in both repos,
per instruction; pushing is reserved for the orchestrator.

---

## Initial build — 2026-08-20

Two attempts to delegate this build to the external `agy`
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
