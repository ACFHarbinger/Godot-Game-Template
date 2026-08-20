# Rule: Documentation Conventions

**Scope:** `docs/`, `.agent/`, and `##` doc-comments in `core/`.

## Enforced

1. One source of truth per fact: `docs/moon/ROADMAP.md` is the phased plan, `docs/moon/CHANGELOG.md` is the completed-work log — a completed roadmap item moves out of ROADMAP.md into CHANGELOG.md, it isn't left duplicated in both.
2. `##` doc-comments on public `class_name` scripts and non-obvious exported members — see `.agent/rules/gdscript_gameplay.md` §5.
3. Any design decision with a real tradeoff (not a mechanical rename) that a future contributor could plausibly reverse without context gets a short rationale note, either inline or in `docs/`.

## Rejected on sight

- A completed roadmap item left checked-off in ROADMAP.md without a corresponding CHANGELOG.md entry.
- A multi-paragraph docstring on a self-explanatory function — see the org's general terse-comments convention.
