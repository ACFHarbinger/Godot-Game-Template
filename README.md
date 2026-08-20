<div align="center">

# Godot-Game-Template

**A generic Godot 4.x cross-platform project template — clone it, rename `game_template`, start shipping.**
Combines standard Godot project conventions with an "agentic" LLM-assisted dev framework (`.agent/`), multi-forge CI (`.github/`, `.gitea/`, `.forgejo/`, `.gitlab/`), and documentation scaffolding, so a new project starts with governance and CI already solved.

<img alt="PRs Welcome" src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg">
<a href="LICENSE"><img alt="License: AGPL-3.0 / Commercial" src="https://img.shields.io/badge/License-AGPL--3.0%20%2F%20Commercial-blue.svg"></a>

</br>

<img alt="Godot 4" src="https://img.shields.io/badge/Godot-4.3-478cbf?logo=godotengine&logoColor=white">
<img alt="GDScript" src="https://img.shields.io/badge/GDScript-primary-355570?logoColor=white">
<img alt="Just" src="https://img.shields.io/badge/Just-Task_Runner-000000?logoColor=white">
<img alt="Dependabot" src="https://img.shields.io/badge/Dependabot-enabled-025E8C?logo=dependabot&logoColor=white">
<img alt="pre-commit" src="https://img.shields.io/badge/pre--commit-FAB040?logo=pre-commit&logoColor=white">

<p>
  <a href="#what-this-is"><strong>What This Is</strong></a> |
  <a href="#using-this-template"><strong>Using This Template</strong></a> |
  <a href="#repository-layout"><strong>Layout</strong></a> |
  <a href="#getting-started"><strong>Getting Started</strong></a> |
  <a href="#export-targets"><strong>Export Targets</strong></a> |
  <a href="#the-agent-framework"><strong>.agent/ Framework</strong></a> |
  <a href="#contributing"><strong>Contributing</strong></a>
</p>

</div>

---

## What This Is

This is not a game — it is a **starting point for one**. Clone it, do a project-wide rename of `game_template`/`Godot Game Template` to your real project name, and you inherit:

- A minimal, runnable Godot 4.3 project (`core/`) — a main-menu scene wired to a `GameSession` autoload, proving the scene tree/export pipeline works before you write a single line of real gameplay.
- An optional GDExtension example (`core/src/cpp/`) proving the native-code boundary works, for the (most) projects that never need it to delete freely.
- An `.agent/` framework of prompts, rules, workflows, and skills so Claude/Gemini/Copilot-class coding assistants have consistent, enforced guardrails from commit one — tailored to GDScript/GDExtension conventions, not a generic engine-agnostic checklist.
- Multi-forge CI (`.github/`, `.gitea/`, `.forgejo/`, `.gitlab/`) that actually runs on stock hosted runners — Godot's headless binary is small enough to fetch in-job, unlike engines that need a licensed self-hosted runner.
- A `justfile` task runner (`tools/*/justfile`), lint/test/QA tooling, and pre-commit gates.
- Documentation scaffolding (`docs/`, `docs/moon/`) with an ADR, a phased roadmap format, and an architecture doc.

## Using This Template

1. Clone (or use your forge's "use this template" feature).
2. Rename the project: update `core/project.godot`'s `config/name`, the `game_template_core`/`libgame_template_core` names in `core/CMakeLists.txt` and `core/game_template_core.gdextension` (or delete `core/src/` if you don't need GDExtension), `core/export_presets.cfg`'s `package/unique_name`/`application/bundle_identifier`, and `.agent/AGENTS.md` §1.
3. Open the project in the Godot editor once (`just build::editor`) to confirm it imports and runs.
4. Replace this README's pitch section and `.agent/AGENTS.md` §1 with your actual game's concept — everything else (tooling, CI, `.agent/` conventions) is meant to be kept as-is.
5. Decide whether you need `core/src/` (GDExtension) at all — see [`core/BUILD_CPP.md`](core/BUILD_CPP.md) — and delete it if not.

## Repository Layout

```
Godot-Game-Template/
├── core/               # The actual Godot project — scenes/, scripts/, optional src/cpp/, tests/
├── docs/               # ARCHITECTURE.md, adr/, moon/{ROADMAP,CHANGELOG}.md
├── git/                # Repo automation: hooks, board-sync scripts, CODEOWNERS, CONTRIBUTING
├── tools/              # just task-runner sub-modules (build, test, validation, dev, docs, ci, helper)
├── .agent/             # AI-assistant instructions: AGENTS.md, prompts/, rules/, workflows/, skills/
├── .devcontainer/       # Godot headless binary + gdtoolkit + optional C++ toolchain
├── .github/ .gitea/ .forgejo/ .gitlab/   # Multi-forge CI, issue/PR templates
├── justfile            # Root task runner — see `just help`
├── LICENSE             # Dual AGPL-3.0 / commercial (org-standard open-core model)
└── CLAUDE.md / GEMINI.md   # Pointer files to .agent/AGENTS.md
```

## Getting Started

```bash
just dev::setup         # gdtoolkit, pre-commit hooks, git/ hooks
just build::import      # headless asset import (first clone / after adding assets)
just build::editor      # open the project in the Godot editor
just check              # full local gate: lint + headless build + tests
```

## Export Targets

`core/export_presets.cfg` covers Linux/Windows/macOS desktop plus Android/iOS,
all via **Godot's built-in exporter** — this template does not wrap the
Godot core in a hand-maintained native Android/iOS app shell the way
Project-Mobile-Fortress does. That's a
deliberate simplification: most new cross-platform Godot projects don't
need platform-native chrome (custom store/ad SDK integration, native UI)
on day one, and maintaining two extra build systems (Gradle, Xcode) only
pays for itself once a project actually needs it. See
[`core/EXPORT_MOBILE.md`](core/EXPORT_MOBILE.md) for the full tradeoff and
how to add the native wrapper shell later if you do need it.

```bash
just build::export-linux    # (also -windows, -macos, -android, -ios)
just build::all             # GDExtension + all desktop exports
```

## The `.agent/` Framework

`.agent/AGENTS.md` is the authoritative instructions file for AI coding
assistants working on this repo — `CLAUDE.md`/`GEMINI.md` both point to it.
It covers architecture boundaries, coding standards, and a review severity
protocol; `.agent/rules/` and `.agent/workflows/` break that down per domain
(physics, AI, animation, audio, GDScript/GDExtension gameplay, refactor,
review, docs, debug, networking, planning, testing, UI); `.agent/prompts/`
has ready-to-use session-starter prompts; `.agent/skills/` has short
step-by-step playbooks for common tasks; `.agent/{chat,claude,gemini,grok}/`
document cross-agent subagent delegation conventions.

## Contributing

See [`git/CONTRIBUTING.md`](git/CONTRIBUTING.md).
