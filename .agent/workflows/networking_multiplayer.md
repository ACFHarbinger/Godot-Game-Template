# Workflow: Networking Changes

1. Confirm single-player/local gameplay is already validated for the feature being networked — don't build multiplayer on top of unproven gameplay logic (mirrors `docs/moon/ROADMAP.md`'s phase ordering).
2. Design the authority model first (which peer decides what) before writing any `@rpc` code.
3. Test with at least two local instances (`just build::run --headless` twice, or two editor instances) before considering a networked feature done — single-instance testing can't catch sync bugs.
4. Confirm determinism-sensitive state uses a seeded RNG synced at session start, per `.agent/rules/networking_multiplayer.md`.
