# AGENTS.md - Instructions for Coding Assistant LLMs

[![Godot 4](https://img.shields.io/badge/Godot-4.3-478cbf?logo=godotengine&logoColor=white)](https://godotengine.org/)
[![GDScript](https://img.shields.io/badge/GDScript-primary-355570?logoColor=white)](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/index.html)
[![Just](https://img.shields.io/badge/Just-Task_Runner-000000?logoColor=white)](https://github.com/casey/just)
[![CI](https://github.com/YOUR_ORG/Godot-Game-Template/actions/workflows/ci.yml/badge.svg)](https://github.com/YOUR_ORG/Godot-Game-Template/actions/workflows/ci.yml)

> **Version**: 1.0
> **Last Updated**: 2026-08-20
> **Purpose**: Comprehensive guide for AI coding assistants working on a project cloned from Godot-Game-Template

This document is the authoritative reference for AI assistants (Claude, Gemini, Copilot, etc.) working on a game built from this template. It covers mission, architecture, coding standards, and operational guidelines for a generic cross-platform Godot 4.x game project. **Replace the placeholder pitch in §1 with your actual game's concept** — everything else is meant to be kept largely as-is.

---

## Table of Contents

1. [Project Overview & Mission](#1-project-overview--mission)
2. [Technical Stack & Governance](#2-technical-stack--governance)
3. [Core Architectural Boundaries](#3-core-architectural-boundaries)
4. [Key CLI Entry Points (Operational Playbook)](#4-key-cli-entry-points-operational-playbook)
5. [External Access and Tool Usage Rules](#5-external-access-and-tool-usage-rules)
6. [Domain-Specific Coding Standards](#6-domain-specific-coding-standards)
7. [AI Review & Severity Protocol](#7-ai-review--severity-protocol)
8. [Known Constraints & "No-Go" Areas](#8-known-constraints--no-go-areas)
9. [Usage Note](#9-usage-note)
10. [Data Formats & Schemas](#10-data-formats--schemas)
11. [Testing Guidelines for AI](#11-testing-guidelines-for-ai)
12. [Common Patterns & Anti-Patterns](#12-common-patterns--anti-patterns)
13. [Appendix: Quick Reference](#13-appendix-quick-reference)

---

## Detailed Module Documentation

This document provides a high-level overview. For deep dives, consult [`.agent/workflows/`](workflows/) (domain playbooks), [`.agent/rules/`](rules/) (enforced constraints), and [`docs/moon/roadmaps/`](../docs/moon/roadmaps/) (design options and rationale per subsystem).

---

## 1. Project Overview & Mission

**Godot Game Template** is a generic cross-platform Godot 4.x game project scaffold. Replace this section with your actual game's core concept, mission statement, and key capabilities table before starting real development — an accurate §1 is what makes `.agent/prompts/master_context.md` and `.agent/prompts/architecture_analysis.md` useful; a placeholder pitch here produces generic, low-value AI assistance.

### 1.1 Mission Statement (template)

Deliver [your game's core promise], where:

1. [Design pillar 1 — a concrete, testable property of the shipped game].
2. [Design pillar 2].
3. [Design pillar 3].

### 1.2 Key Capabilities (Target) — template

| Capability | Description |
| --- | --- |
| **[Capability]** | [What it does, in one sentence]. |
| **[Capability]** | [What it does, in one sentence]. |

---

## 2. Technical Stack & Governance

### 2.1 Runtime Environment

| Component | Specification | Notes |
| --- | --- | --- |
| **Engine** | Godot 4.3+ (Forward+ renderer) | See `core/project.godot` `config/features`. |
| **Scripting** | GDScript | Primary language for all gameplay logic — readable, hot-reloadable, no compile step. |
| **Native code (optional)** | C++20 via GDExtension (`core/src/cpp/`) | Only for work GDScript genuinely can't keep up with. Not required — delete `core/src/` if unused. |
| **Build/Export** | Godot's headless CLI (`godot --headless --export-release ...`) | Invoked via `just build::*` (see [`tools/build/justfile`](../tools/build/justfile)). |
| **VCS** | Git | Binary assets (textures, audio, models) are small enough in most 2D/lightweight-3D Godot projects to live in plain git; switch to Git LFS if your project accumulates large source-art files. |

### 2.2 Primary Systems

| System | Technology | Purpose |
| --- | --- | --- |
| Physics | Godot's built-in 2D/3D physics servers, collision layers/masks | See [`.agent/rules/physics_collision.md`](rules/physics_collision.md). |
| AI | State machines, `NavigationAgent2D/3D`, optional behavior-tree addon (e.g. LimboAI) | See [`.agent/rules/ai_behavior.md`](rules/ai_behavior.md). |
| Animation | `AnimationPlayer`, `AnimationTree` state machines | See [`.agent/rules/animation_rigging.md`](rules/animation_rigging.md). |
| Audio | `AudioStreamPlayer`/`AudioStreamPlayer2D/3D`, audio buses | See [`.agent/rules/audio.md`](rules/audio.md). |
| Networking (optional) | Godot's high-level multiplayer API (`MultiplayerAPI`, `MultiplayerSpawner`) | Only build out once single-player/local gameplay is validated. |

### 2.3 Quality Control Tools

| Tool | Purpose | Command |
| --- | --- | --- |
| **gdformat / gdlint** (gdtoolkit) | GDScript style enforcement | `just validation::gdscript` / `just validation::fix` |
| **GUT** (Godot Unit Test) | GDScript test framework, run headless | `just test::gdscript` |
| **doctest** | Native C++ suite for the optional GDExtension core | `just test::cpp` |
| **pre-commit** | gdformat/gdlint, clang-format (if `core/src/` exists), large-file gate, markdown link check | `pre-commit run --all-files` |

---

## 3. Core Architectural Boundaries

Maintain **strict separation of concerns** under `core/`:

```
core/
├── scenes/            # .tscn scene files, mirrored by scripts/
├── scripts/
│   ├── autoload/       # Singletons registered in project.godot [autoload]
│   ├── ui/              # Control-node scripts (HUD, menus)
│   ├── battle/ or gameplay/  # (add when needed) per-feature gameplay scripts
│   └── data/             # (add when needed) resource/save/progression logic
├── src/cpp/           # (optional) GDExtension native code
└── tests/             # GUT (GDScript) + doctest (native) suites
```

Only introduce a subfolder when its corresponding roadmap phase actually starts — don't scaffold speculative empty modules ahead of time (mirrors `docs/moon/ROADMAP.md`'s phased approach).

### 3.1 Critical Boundaries

| Boundary | Rule |
| --- | --- |
| Gameplay systems → UI | Core gameplay/simulation state must not depend on UI state; UI (`scripts/ui/`) reads simulation state via signals/autoloads, it doesn't drive it. |
| Autoload discipline | Autoloads are for genuinely global, single-instance concerns (session state, settings, audio bus control) — not a dumping ground for anything that's inconvenient to pass by reference. |
| GDExtension boundary | Native code (`src/cpp/`) exposes a narrow, `_bind_methods()`-declared API; it must never reach back into GDScript-side scene state directly — pass data in/out through method calls and signals only. |
| Determinism | Random seeds must be standardized/deterministic wherever the outcome is observed by more than one client (replay, networked play — see `RandomNumberGenerator` with an explicit seed, not the global `randi()`). |

---

## 4. Key CLI Entry Points (Operational Playbook)

Always reference these when proposing changes or workflows (full recipe list: `just help`):

### 4.1 Setup & Build

| Action | Command |
| --- | --- |
| Build the optional GDExtension | `just build::cpp` |
| Import/re-import all assets headlessly | `just build::import` |
| Export Linux/Windows/macOS/Android/iOS | `just build::export-linux` (etc., see `tools/build/justfile`) |
| Build everything (GDExtension + desktop exports) | `just build::all` |

### 4.2 Run

| Action | Command |
| --- | --- |
| Open the Editor | `just build::editor` |
| Headless-run the main scene (smoke test) | `just build::run` |

### 4.3 Test & QA

| Action | Command |
| --- | --- |
| Full GDScript suite (GUT, headless) | `just test::gdscript` |
| Native C++ suite (if `core/src/` present) | `just test::cpp` |
| Everything | `just test::all` |

### 4.4 Lint / Format

| Action | Command |
| --- | --- |
| Check GDScript formatting/lint | `just validation::gdscript` |
| Auto-fix GDScript formatting | `just validation::fix` |
| Full pre-commit run | `just validation::pre-commit` |

### 4.5 Full Local Gate

| Action | Command |
| --- | --- |
| Lint + build + test | `just check` |

---

## 5. External Access and Tool Usage Rules

### 5.1 Web Search Authorization

| Purpose | Authorization Level |
| --- | --- |
| **Godot 4.x API docs** | ✅ Authorized — verify APIs against the exact engine version in `core/project.godot`'s `config/features` (Godot's API has shifted meaningfully between 4.0/4.1/4.2/4.3). |
| **Bug investigation** | ✅ Authorized — Godot's GitHub issues, official Q&A. |
| **Domain/genre research** | ✅ Authorized — cite sources when implementing rules or mechanics based on external references. |

### 5.2 Restricted Actions

| Action | Status | Reason |
| --- | --- | --- |
| Hand-edit `.tscn`/`.tres` UID or resource IDs | ⚠️ Requires review | High risk of breaking scene references; prefer editing through the Godot editor. |
| Commit `.godot/` (editor cache) | ❌ Restricted | Regenerated locally; excluded via `.gitignore`. |
| Push to `main` | ❌ Restricted | Requires PR review. |
| Renumber existing physics/collision layers | ⚠️ Requires review | Breaks every scene's saved layer/mask bitmask silently. |

---

## 6. Domain-Specific Coding Standards

### 6.1 GDScript Conventions

```gdscript
# CORRECT: typed, signal-driven, narrow public surface
class_name UnitToken
extends Node2D

signal selected(unit: UnitToken)

@export var max_health: int = 10
var _current_health: int = max_health

func take_damage(amount: int) -> void:
    _current_health = clampi(_current_health - amount, 0, max_health)
    if _current_health == 0:
        queue_free()

# WRONG: untyped, mutates sibling/parent state directly instead of emitting
func take_damage(amount):
    current_health -= amount          # ❌ no type hints
    get_parent().score += amount      # ❌ reaches across the scene tree instead of signaling
```

**Rules**:
- Static typing (`: int`, `-> void`, `class_name`) on every new script — GDScript's type checker catches real bugs at parse time, and untyped code doesn't get editor autocomplete.
- Prefer signals over a node reaching into a parent/sibling and mutating its state directly — mirrors §3.1's UI boundary rule, applied within gameplay code too.
- `@onready var` / unique-name (`%NodeName`) node references over `get_node("../../Some/Deep/Path")` — the latter breaks silently on any scene restructure.
- One `class_name` per file, PascalCase, matching the filename in snake_case (`unit_token.gd` → `class_name UnitToken`).

### 6.2 Physics & Collision

```gdscript
# CORRECT: an explicit, documented collision layer/mask per body
$Hitbox.collision_layer = Layers.PLAYER_HITBOX
$Hitbox.collision_mask = Layers.ENEMY_PROJECTILE

# WRONG: leaving default layer 1/mask 1 on every body silently makes
# everything collide with everything — always be explicit for gameplay-critical bodies.
```

- Centralize layer/mask bit constants in one autoload or `const` dictionary (see [`.agent/rules/physics_collision.md`](rules/physics_collision.md)) — magic numbers scattered across scenes are how layer collisions silently regress.
- Use `CharacterBody2D/3D.move_and_slide()` for player-controlled motion, not manual `position +=` — it's what keeps collision response correct.

### 6.3 Gameplay Systems

Keep gameplay-critical state machines and rules subsystems isolated from UI (§3.1). A subsystem that "holds state and emits a signal" is generally easier to reason about, test, and replay than one that directly pokes UI/other nodes the instant a condition is met — prefer the former shape unless the design explicitly calls for immediate action.

### 6.4 AI: State Machines / Behavior Trees

Document the shape (finite state machine vs. behavior tree vs. utility scoring) a given AI-controlled node uses in a comment at the top of its script — see [`.agent/rules/ai_behavior.md`](rules/ai_behavior.md). Never hardcode a decision by a deep `if/elif` chain where a state machine or behavior-tree node already exists for that actor — that reintroduces the "spaghetti transitions" a structured AI layer exists to avoid.

### 6.5 Code Style

- **Formatting**: `gdformat` (gdtoolkit), enforced via `just validation::gdscript` — tabs for indentation (GDScript convention, not spaces).
- **Linting**: `gdlint` — unused variables, shadowed names, missing type hints.
- **Comments**: `##` doc-comments on public `class_name` scripts and exported members that aren't self-evident from naming; no restating of the signature in prose.

---

## 7. AI Review & Severity Protocol

### 7.1 CRITICAL (Must Fix Immediately)

- Gameplay subsystems mutating another node's state directly instead of going through signals, where signals exist for a reason (auditability, decoupling, testability).
- Non-deterministic RNG seeds where determinism is observed (replay, networked play).
- `.godot/` or other editor-regenerated cache committed to git.
- A GDExtension method that mutates GDScript-side scene state directly instead of through its bound method surface.

### 7.2 HIGH (Fix Before Merge)

- Missing/default collision layer or mask on a new physics body.
- Untyped `func`/`var` declarations in new GDScript.
- Deep `get_node("../../...")` path traversal instead of `@onready`/unique names.
- Test regressions in CI (`just test::all`).

### 7.3 MEDIUM (Fix Soon)

- Missing `##` doc-comments on public `class_name` scripts.
- Inefficient per-frame allocations in `_process`/`_physics_process` hot paths.
- Magic-number collision layers instead of named constants.

### 7.4 LOW (Nice to Have)

- Naming-convention inconsistencies in helper scripts.
- Documentation typos.
- Minor UI/HUD styling.

---

## 8. Known Constraints & "No-Go" Areas

### 8.1 Engine-Regenerated Directories

| Path | Rule |
| --- | --- |
| `core/.godot/` | Never edit or commit — regenerated by the editor, excluded via `.gitignore`. |
| `core/build/`, `core/bin/*.so`/`*.dll`/`*.dylib` | GDExtension build output — see `.gitignore`; only hand-edit if you understand the build is about to be overwritten. |

### 8.2 Physics Sensitivity

Collision layer/mask assignments in `core/scripts/` and scene files directly govern which bodies interact. Renumbering an existing layer silently breaks every scene's saved bitmask — see [`.agent/rules/physics_collision.md`](rules/physics_collision.md); changes here require re-testing every scene that references the touched layer.

### 8.3 Determinism for Replays & Multiplayer

Any state-machine transition logic and randomness that is observed by more than one client (replay buffer, networked reconciliation) must be reproducible. Never call the global `randi()`/`randf()` in a path replay or network reconciliation will replay — use a seeded `RandomNumberGenerator` instance instead.

### 8.4 Protected Files

| File/Directory | Protection Level |
| --- | --- |
| `core/project.godot` `[autoload]` section | Coordinate before reordering — autoload init order is load-bearing if one autoload references another in `_ready()`. |
| `.tscn`/`.tres` files | Text-based but editor-managed UIDs — prefer editing through the Godot editor over hand-editing. |
| `.env`, keystore/signing files | Never commit. |

---

## 9. Usage Note

### 9.1 Session Initialization

```bash
# 1. Import assets headlessly (first clone / after adding new assets)
just build::import

# 2. Build the optional GDExtension, if core/src/ is present
just build::cpp

# 3. Open the Editor
just build::editor
```

### 9.2 Reference Files

| File | Purpose |
| --- | --- |
| `CLAUDE.md` / `GEMINI.md` | Pointer files to this document. |
| `docs/moon/ROADMAP.md` | Phased execution backlog. |
| `docs/ARCHITECTURE.md` | System design documentation. |
| `docs/moon/CHANGELOG.md` | Completed-work log. |

---

## 10. Data Formats & Schemas

### 10.1 Generic Gameplay Event (template)

```gdscript
class_name GameplayEvent
extends RefCounted

var timestamp_sec: float
var source: WeakRef
var target: WeakRef
var event_type: StringName
```

### 10.2 Headless Telemetry Output (per simulated run) — template

```json
{
  "run_id": "sim_000482",
  "seed": 482,
  "duration_sec": 300,
  "events": 14,
  "outcome": "win"
}
```

---

## 11. Testing Guidelines for AI

### 11.1 Before Making Changes

```bash
# Changing physics bodies / collision layers?
just test::gdscript -- --tags=physics

# Changing AI state machines?
just test::gdscript -- --tags=ai

# Changing core gameplay-rules logic?
just test::gdscript -- --tags=gameplay
```

### 11.2 After Making Changes

```bash
just validation::gdscript
just test::all
```

### 11.3 Edge Cases That Must Have Explicit Coverage

- Boundary conditions of any state machine (e.g. a rule that fires exactly at a threshold).
- Determinism: same seed, same replayed output.
- Collision-response completeness: every new body type has an explicit layer/mask, not the Godot default.
- Signal contracts: every signal a test depends on is actually emitted, with the documented argument shape.

---

## 12. Common Patterns & Anti-Patterns

### 12.1 Preferred Patterns

```gdscript
# ✅ Typed export + signal, narrow public surface
@export var speed: float = 300.0
signal died

# ✅ Seeded RNG for anything replay/network observes
var rng := RandomNumberGenerator.new()
rng.seed = match_seed

# ✅ Timestamp every event a rules/gameplay subsystem consumes
GameSession.record_event(Time.get_ticks_msec() / 1000.0, event_context)

# ✅ Gate heavy per-frame work behind an explicit interval where fidelity allows
if Engine.get_physics_frames() % 4 == 0:
    _recompute_expensive_thing()
```

### 12.2 Anti-Patterns to Avoid

```gdscript
# ❌ Don't reach across the scene tree to mutate a sibling/parent directly
get_parent().get_node("HUD").score += 10  # use a signal instead

# ❌ Don't leave collision layer/mask at the engine default for gameplay bodies
# (collision_layer = 1, collision_mask = 1 — collides with everything)

# ❌ Don't use the global RNG where a replayed/networked path needs determinism
var dmg = randi() % 10  # ❌ use a seeded RandomNumberGenerator instance

# ❌ Don't leave a new script untyped
func take_damage(amount):  # ❌ add `: int` and `-> void`
    pass
```

---

## 13. Appendix: Quick Reference

### 13.1 Key File Locations

| Purpose | Location |
| --- | --- |
| Engine config | `core/project.godot` |
| Scenes | `core/scenes/` |
| Scripts | `core/scripts/` |
| Optional GDExtension | `core/src/cpp/` |
| Test suites | `core/tests/` |
| Task runner recipes | `tools/*/justfile` |

### 13.2 Environment Variables

| Variable | Purpose |
| --- | --- |
| `GODOT_BIN` | Path to the Godot 4.x editor/export binary used by `tools/build/justfile`. Defaults to `godot4` on `PATH`. |

---

**This guide is the authoritative reference for AI assistants working on a project cloned from Godot-Game-Template. Keep it updated as the codebase evolves — and replace the placeholder §1 pitch before treating any of the domain-specific guidance as gospel for your actual game.**
