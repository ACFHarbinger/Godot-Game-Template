# QA Test Plan: [Your Game's Title]

---

## 1. Quality Assurance Testing Methodologies

[Overall testing philosophy — what's covered by automated tests
(`just test::*`, see `.agent/rules/testing_qa.md`) vs. manual playtesting.]

### 1.1 Automated Headless Runs

[What gets exercised via `just build::run` / GUT / doctest in CI, and what
by design can't be (e.g. rendering-dependent behavior, platform-specific
input).]

### 1.2 Invariant Assertions

[List gameplay invariants that should always hold and are worth asserting
in tests — e.g. "every generated level must have a solvable path", "save
files must round-trip without data loss".]

---

## 2. Network Replication / Synchronization

[Delete if single-player. If networked, describe how desync is detected and
what latency/packet-loss conditions get tested before each release.]

---

## 3. On-Device Profiling Standards

[Target platforms and their profiling budgets — memory ceiling, thread
budget, frame-time target. Mobile is usually the binding constraint; see
`../../game/EXPORT_MOBILE.md` for the export side of this.]

### 3.1 Memory Targets

| Platform | Budget |
| --- | --- |
| [Platform] | [MB] |

### 3.2 Frame-Time Targets

| Platform | Target FPS |
| --- | --- |
| [Platform] | [FPS] |

---
*Document Version: 0.1*
