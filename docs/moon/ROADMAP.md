# Godot Game Template — Master Roadmap

*Template roadmap. Replace the milestone table below with your actual game's phased plan; keep the "How to Use This Document" section as scaffolding.*

Completed items move to [`CHANGELOG.md`](CHANGELOG.md) as they land — see [`.agent/rules/documentation.md`](../../.agent/rules/documentation.md) for the one-source-of-truth rule.

---

## How to Use This Document

This document defines the **phased execution sequence**. Each phase links to the relevant `.agent/rules/` and `.agent/workflows/` files for domain-specific conventions rather than maintaining separate per-domain roadmap files — a smaller template repo doesn't need that extra layer of indirection until a real project's roadmap actually grows past what one file can hold.

Phases are ordered by dependency. Items within a phase are independent and can be parallelized unless a dependency is noted.

---

## Phase 0 — Prototype on Placeholder Scenes (Priority 0)

Prove core movement/collision/AI logic on placeholder `ColorRect`/primitive scenes before any real art or animation integration — skipping this and building on an unproven foundation is the highest-risk mistake a new Godot project can make.

| # | Item | Status | Effort | Rule/Workflow Link |
| --- | --- | --- | --- | --- |
| 0.1 | Placeholder scene with basic movement (`CharacterBody2D`/`3D`) | 🔄 `core/scenes/main_menu.tscn` + `GameSession` autoload scaffolded — no real gameplay scene yet | ~2d | [gdscript_gameplay.md](../../.agent/rules/gdscript_gameplay.md) |
| 0.2 | Collision layer/mask taxonomy defined | ⬜ Not started | ~1d | [physics_collision.md](../../.agent/rules/physics_collision.md) |
| 0.3 | Debug visualization for core interactions | ⬜ Not started | ~1d | — |
| 0.4 | Validate the prototype runs stably headlessly over an extended period | ⬜ Not started — blocked on 0.1–0.3 | ~1d | [testing_qa.md](../../.agent/rules/testing_qa.md) |

---

## Phase 1 — Playable MVP (Milestone 1)

**Core deliverable**: the core loop is playable end-to-end with placeholder art.

| # | Item | Effort | Rule/Workflow Link |
| --- | --- | --- | --- |
| 1.1 | Core game-state/rules subsystem (autoload) | ~1w | [gdscript_gameplay.md](../../.agent/rules/gdscript_gameplay.md) |
| 1.2 | AI state machine for any non-player actors | ~1w | [ai_behavior.md](../../.agent/rules/ai_behavior.md) |
| 1.3 | Navigation validated (`NavigationAgent2D/3D`), pathing clumping avoidance | ~1w | [ai_behavior.md](../../.agent/rules/ai_behavior.md) |
| 1.4 | Headless smoke-test harness (`just build::run`) | ~2d | [testing_qa.md](../../.agent/rules/testing_qa.md) |

---

## Phase 2 — Core Systems (Milestone 2)

**Core deliverable**: all gameplay-critical subsystems (physics, rules, AI) are feature-complete against placeholder art.

| # | Item | Effort | Rule/Workflow Link |
| --- | --- | --- | --- |
| 2.1 | Full collision layer/mask matrix, tested per body type | ~1w | [physics_collision.md](../../.agent/rules/physics_collision.md) |
| 2.2 | Core rules engine / state machine | ~2w | [gdscript_gameplay.md](../../.agent/rules/gdscript_gameplay.md) |
| 2.3 | Save/load and persistence design spike | ~1w | — |
| 2.4 | Multiplayer design spike (if the game needs it) | [Research] | [networking_multiplayer.md](../../.agent/rules/networking_multiplayer.md) |
| 2.5 | Decide GDExtension scope: keep the example, extend it, or delete `core/src/` entirely | ~1d | [gdscript_gameplay.md](../../.agent/rules/gdscript_gameplay.md) |

---

## Phase 3 — Vertical Slice (Milestone 3)

**Core deliverable**: one fully rendered scene, real art, functional UI, spatial audio.

| # | Item | Effort | Rule/Workflow Link |
| --- | --- | --- | --- |
| 3.1 | `AnimationTree` state-machine setup for the primary actor | ~1w | [animation_rigging.md](../../.agent/rules/animation_rigging.md) |
| 3.2 | Core HUD/UI | ~1w | [ui_hud.md](../../.agent/rules/ui_hud.md) |
| 3.3 | Audio bus layout + spatial SFX | ~1w | [audio.md](../../.agent/rules/audio.md) |
| 3.4 | One fully art-dressed scene via the real asset pipeline | [Research] | — |

---

## Phase 4 — Alpha & Beta (Milestone 4)

**Core deliverable**: full feature set, progression systems, mobile export validated on real devices.

| # | Item | Effort | Rule/Workflow Link |
| --- | --- | --- | --- |
| 4.1 | Progression/meta systems | [Long-term] | — |
| 4.2 | Android export validated on a real device (see `core/EXPORT_MOBILE.md`) | ~1w | — |
| 4.3 | iOS export validated on a real device (requires macOS host) | ~1w | — |
| 4.4 | Automated QA / adversarial headless testing | ~2w | [testing_qa.md](../../.agent/rules/testing_qa.md) |

---

## Phase 5 — Advanced / Post-Launch (Research Required)

| # | Item | Effort | Rule/Workflow Link |
| --- | --- | --- | --- |
| 5.1 | Full multiplayer with server-authoritative reconciliation | [Long-term] | [networking_multiplayer.md](../../.agent/rules/networking_multiplayer.md) |
| 5.2 | Revisit native Android/iOS wrapper-app approach if platform-native chrome becomes necessary (see `core/EXPORT_MOBILE.md`) | [Research] | — |

---

## Dependency Notes

- Phase 0 must be validated stable before any Phase 1 AI tuning begins — tuning against an unstable physics foundation produces misleading results.
- Phase 2's collision matrix (2.1) should be finalized before Phase 3 art/animation integration — reopening it after animation-triggered hit detection is built risks silent regressions.
- Phase 5.1 (networking) is explicitly gated on Phase 2's core systems being stable — see [`.agent/workflows/networking_multiplayer.md`](../../.agent/workflows/networking_multiplayer.md).
