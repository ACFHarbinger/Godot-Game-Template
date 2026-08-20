### Target Issue
<!-- Required. Exactly one issue number, e.g. Closes #123 -->
Closes #

### Component Impacted
<!-- Exactly one of the values below. Must match a Project Board "Component" option verbatim. -->
- [ ] Core: Gameplay
- [ ] Core: Physics & Collision
- [ ] AI: State Machine / Behavior
- [ ] Animation
- [ ] Audio
- [ ] UI / HUD
- [ ] Networking
- [ ] GDExtension (game/src/)
- [ ] Tooling / CI

### Priority
<!-- Exactly one of the values below. Must match a Project Board "Priority" option verbatim. -->
- [ ] Tier 1: Playable MVP
- [ ] Tier 2: Core Systems
- [ ] Tier 3: Vertical Slice
- [ ] Tier 4: Alpha & Beta / Backburner

### Summary of Changes
<!-- What changed and why, in 1-3 bullet points. -->
-

### Dependencies
<!-- Other issues/PRs this depends on, or that depend on this. "None" if not applicable. -->

### Test Plan
<!-- Bulleted checklist of how this was verified. Reference the specific just recipes run. -->
- [ ] `just validation::gdscript`
- [ ] `just test::gdscript` (or a tag-filtered subset: `--tags=physics` / `ai` / `gameplay`)
- [ ] `just test::cpp` (if `game/src/` was touched)

### Agent Declaration
<!-- Filled by the authoring agent. Leave "manual" if a human wrote this PR. -->
- Author: <!-- agent | manual -->
- Model / Agent ID: <!-- e.g. claude-sonnet-5, or "n/a" -->
- Autonomous: <!-- yes | no -->
