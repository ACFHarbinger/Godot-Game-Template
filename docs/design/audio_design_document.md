# Audio Design Document (ADD): [Your Game's Title]

---

## 1. Acoustic Identity & Design Philosophy

[Describe the instrumentation and overall sonic identity — reference points,
what mood each major game state should evoke, and what to avoid.]

---

## 2. Dynamic Audio Systems

[Describe adaptive/dynamic music or ambience — state-driven transitions
(e.g. combat vs. exploration), and how those states map to Godot's
`AudioStreamPlayer`/`AudioBus` setup.]

### 2.1 State Transition Loops

[List the game states that trigger an audio transition and what the
transition should sound like (hard cut, crossfade, stinger).]

---

## 3. Spatial / Combat Audio

[Delete if not applicable. Describe 3D audio attenuation rules, priority
system for simultaneous SFX (what gets ducked when too many sounds fire at
once), and any per-platform mixing differences.]

### 3.1 SFX Cue List

| Event | Cue | Priority |
| --- | --- | --- |
| [Trigger] | [Sound description] | [High/Med/Low] |

---
*Document Version: 0.1*
*Authoritative Reference: `.agent/AGENTS.md`*
