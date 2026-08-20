# Skill: Update Architecture Documentation

1. When a change alters `core/`'s module boundaries (§3 of `.agent/AGENTS.md`) — a new top-level `scripts/` subfolder, a new autoload, a new GDExtension class — update `docs/ARCHITECTURE.md` in the same PR.
2. Move any now-completed roadmap item from `docs/moon/ROADMAP.md` to `docs/moon/CHANGELOG.md`.
3. If the change reflects a real design tradeoff, add a short Architecture Decision Record under `docs/adr/` (copy the numbering convention of the existing entry).
