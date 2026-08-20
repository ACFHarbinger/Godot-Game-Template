# Contributing to This Project

[![Godot 4](https://img.shields.io/badge/Godot-4.3-478cbf?logo=godotengine&logoColor=white)](https://godotengine.org/)
[![Just](https://img.shields.io/badge/Just-Task_Runner-000000?logoColor=white)](https://github.com/casey/just)

> **Version**: 1.0
> **Last Updated**: 2026-08-20

Thank you for your interest in contributing! This document covers setup, code style, the GDScript/GDExtension boundary, git workflow, and the PR process for a project cloned from Godot-Game-Template.

---

## 1. Getting Started

### 1.1 Prerequisites

- Godot 4.3+ (editor for interactive work, headless binary for CLI/CI — see `.devcontainer/Dockerfile`)
- Git
- [`just`](https://github.com/casey/just)
- [`pre-commit`](https://pre-commit.com/)
- `gdtoolkit` (`pip install "gdtoolkit==4.*"`) for local `gdformat`/`gdlint`

### 1.2 Finding Issues to Work On

Check `docs/moon/ROADMAP.md` for the current phase's open items, or the repo's issue tracker (labels defined in `git/config/project_labels.json`).

### 1.3 First-Time Setup

```bash
git clone <your-fork-url>
cd <repo>
pre-commit install
bash git/hooks/install.sh
just build::import   # headless asset import
just build::editor   # open the project
```

---

## 2. The GDScript/GDExtension Boundary

GDScript is the default for all gameplay logic — readable, hot-reloadable, no compile step. Reach for the optional `core/src/cpp/` GDExtension only for work GDScript genuinely can't keep up with (see `.agent/rules/gdscript_gameplay.md`). Crossing the boundary happens only through `_bind_methods()`-declared methods.

---

## 3. Code Style

- GDScript: static typing on everything new, formatted with `gdformat`, linted with `gdlint` — see `.agent/AGENTS.md` §6.1.
- C++ (if `core/src/` present): `clang-format`, C++20, no exceptions/RTTI across the GDExtension boundary.
- Run `just validation::gdscript` (and `just validation::cpp` if applicable) before opening a PR.

---

## 4. Git Workflow

1. Branch from `main`.
2. Commit messages: plain, terse, explain *why* not *what* where non-obvious — no emoji.
3. `pre-commit run --all-files` before pushing.
4. Open a PR against `main`; CI (`just check`) must pass.

---

## 5. Testing Requirements

Every bug fix ships with a regression test; every new feature ships with at least a happy-path GUT test. See `.agent/rules/testing_qa.md`.

---

## 6. Community Standards

See `git/CODE_OF_CONDUCT.md`.
