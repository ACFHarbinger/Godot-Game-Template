# Godot Game Template — Changelog

*Completed items are archived here from [`ROADMAP.md`](ROADMAP.md), most recent first. An item lives in exactly one of the two documents at a time — see [`.agent/rules/documentation.md`](../../.agent/rules/documentation.md).*

---

## Unreleased

Template scaffolding established:

- `game/` — minimal Godot 4.3 project (`project.godot`, `main_menu.tscn` + `main_menu.gd`, `game_session.gd` autoload), proving the scene tree/autoload/export pipeline works end to end.
- `game/src/cpp/` — optional GDExtension example (`ExampleNode.ping()`) via CMake `FetchContent` of `godot-cpp`; deletable if a project never needs native code.
- `game/export_presets.cfg` — Linux/Windows/macOS/Android/iOS export target shapes, using Godot's built-in exporter rather than a hand-maintained native app shell (see `game/EXPORT_MOBILE.md` for the tradeoff vs. Project-Mobile-Fortress's `android/`/`ios/` wrapper approach).
- `.agent/` — AI-assistant instructions (AGENTS.md, prompts, rules, workflows, skills, cross-agent chat delegation) adapted from Unreal-Game-Template's structure to Godot/GDScript/GDExtension conventions.
- `git/` — repo-automation dir (ProjectV2 board-sync scripts, git hooks, CODEOWNERS, CONTRIBUTING).
- `.devcontainer/` — Godot headless binary + gdtoolkit + optional C++ toolchain, no licensed-engine dependency (unlike the Unreal-Engine-based siblings).
- `.github/`/`.gitea/`/`.forgejo`/`.gitlab` CI workflows, pre-commit config, `.editorconfig`, `.gitignore`, `.gitmessage`, `justfile` + `tools/*/justfile`.

See [`.agent/cache/scaffold_build_report.md`](../../.agent/cache/scaffold_build_report.md) for the full build report, design decisions, and what a human reviewer should double-check.

---

*Nothing shipped yet. This file's format follows [Keep a Changelog](https://keepachangelog.com/): each dated entry cites concrete files/functions/config keys changed, not vague summaries — see prior entries as they accumulate for the expected level of detail.*
