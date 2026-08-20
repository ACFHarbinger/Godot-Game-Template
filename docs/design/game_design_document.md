# Game Design Document (GDD): [Your Game's Title]
*[One-line pitch — the elevator version of what this game is and why it's fun.]*

---

## 1. Executive Summary & Vision Statement

[Describe your game's core loop here] — what genre, what makes it distinct, and
the one-sentence promise a player would repeat to a friend. State the target
platforms (this template ships Godot's built-in exporter for Linux/Windows/
macOS/Android/iOS — see `../ARCHITECTURE.md`).

### 1.1 The Gameplay Hybridization Imperative

If your game combines two or more loops (e.g. an action loop feeding a
meta-progression loop), diagram how they feed each other:

```mermaid
graph TD
    A[Loop A] -->|Unlocks/Rewards| B(Loop B)
    B -->|Generates Currency/Progress| A
```

Delete this subsection if there's only one loop.

### 1.2 Target Demographics & Motivations

[Who is this for, and what psychological/hedonic need does it meet? Keep this
grounded in something you can playtest against, not aspirational marketing
copy.]

---

## 2. Thematic Direction & Aesthetics

### 2.1 Visual Art Style

[Describe the visual identity in terms concrete enough that an artist could
start from this paragraph alone — reference points, palette philosophy, what
it should never look like.]

### 2.2 Auditory Landscape

[Instrumentation, mixing philosophy, ambient soundscape direction. See
`audio_design_document.md` for the full spec once this is decided.]

---

## 3. Core Gameplay Loop & Mechanics

### 3.1 Moment-to-Moment Loop

[What does a player do in the first 60 seconds, and what do they do on
minute 30? Walk through the loop concretely — this is the section every
other document (art, audio, TDD, QA) derives its scope from.]

### 3.2 Systems & Progression

[Currencies, unlocks, difficulty curve, session length target. List the
systems, don't just name them — a reader unfamiliar with the game should be
able to reconstruct roughly how a session plays out.]

---

## 4. Multiplayer / Networking

[Delete this section entirely if the game is single-player. If networked,
describe the authority model (client-authoritative vs server-authoritative),
synchronization strategy, and reference `technical_design_document.md` for
the implementation.]

---

## 5. Procedural Content / Level Generation

[Delete if all content is hand-authored. If procedural, describe what's
generated, the constraints that must always hold (e.g. "every level must
have a solvable path from spawn to goal"), and the validation strategy.]

---

## 6. Difficulty & Player Modeling

[Delete if difficulty is static/hand-tuned. If dynamic, describe the signal
the system reads (player performance, session telemetry) and what it
adjusts in response.]

---

## 7. LiveOps, Retention & Monetization

[Delete if not applicable — many games built from this template won't need
this section at all. If applicable, keep it honest about what's actually
been validated vs. aspirational.]

---

## 8. Codebase Analysis & Integration Roadmap

Track the gap between this document and the actual `game/` implementation
here, so the GDD doesn't silently drift out of sync with the code. Update
this section as reality changes; don't let it become aspirational fiction.

### 8.1 Current State

[What's actually implemented today in `game/`, in one or two sentences.]

### 8.2 Gaps

[What's designed here but not yet built, ordered by what blocks what.]

---
*Document Version: 0.1*
*Authoritative Reference: `.agent/AGENTS.md`*
