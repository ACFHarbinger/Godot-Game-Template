# Technical Design Document (TDD): [Your Game's Title]

Describes *how* `game_design_document.md`'s design gets implemented in
Godot. Where the GDD says what the game does, this says how the engine does
it — scene structure, autoloads, native code boundaries, data flow.

---

## 1. System Architecture

[Describe the high-level architecture: scene tree shape, which systems are
autoloads vs. per-scene nodes, and how `game/src/cpp/` (if used) fits in.
Reference `.agent/AGENTS.md` §3 (Core Architectural Boundaries) rather than
re-deriving those rules here.]

### 1.1 Core Components

| Component | Responsibility | Location |
| --- | --- | --- |
| [Autoload name] | [What it owns] | `game/scripts/autoload/` |
| [Manager/system] | [What it owns] | `game/scripts/` |

---

## 2. Native Code (GDExtension)

[Delete this section if the game stays pure GDScript. If using
`game/src/cpp/`, describe what's implemented natively and why (performance,
existing C++ library, determinism requirements) — see `game/BUILD_CPP.md`
for the build itself.]

---

## 3. Data & Save Format

[Reference `game/src/schema/` for the authoritative schema definitions.
Describe the save-file strategy: what's persisted, versioning/migration
approach for save-format changes across updates.]

---

## 4. Networking & Synchronization

[Delete if single-player. If networked, describe the authority model,
serialization format, and reconciliation/interpolation strategy on the
client.]

---

## 5. Performance Budgets

[Target frame time, memory ceiling per platform (mobile is usually the
binding constraint), and the profiling method used to verify these —
reference `qa_test_plan.md` §3.]

---
*Document Version: 0.1*
*Authoritative Reference: `.agent/AGENTS.md`*
