# Workflow: Planning a Non-Trivial Change

1. Restate the request in terms of which `game/` boundary it touches (scenes/scripts/autoload/src) — if it's not obvious, that's a sign the request needs breaking down further.
2. List the files that will change before writing code; if the list grows past what the request actually needs, cut back rather than "improving while you're in there."
3. For anything with a real design tradeoff, write the alternative and rejection reason down (commit message is enough) — future-you or a teammate will ask "why not X" eventually.
4. Implement, test (`.agent/AGENTS.md` §11), and only then consider follow-on cleanup as a separate, explicitly-scoped change.
