# Architecture

See [`.agent/AGENTS.md`](../.agent/AGENTS.md) §3 for the authoritative module-boundary reference — this file exists so `docs/` has a place to record *why* the boundaries are shaped the way they are, without duplicating AGENTS.md's day-to-day operational content.

## Module layout

```
core/
├── scenes/            # .tscn scene files, mirrored by scripts/
├── scripts/
│   ├── autoload/       # Singletons registered in project.godot [autoload]
│   └── ui/              # Control-node scripts
├── src/cpp/           # Optional GDExtension native code
└── tests/             # GUT (GDScript) + doctest (native) suites
```

## Why GDScript-first, GDExtension-optional

Most Godot games never need native code — GDScript is fast enough for the vast majority of gameplay logic, and the iteration loop (no compile step, hot reload) is worth more than the native code would save. `core/src/cpp/` exists in this template purely to prove the GDExtension path works (`ExampleNode.ping()`) so a project that *does* need it has a starting point — not as a suggestion that new projects should default to writing gameplay in C++.

## Why no native Android/iOS wrapper apps

Project-Mobile-Fortress wraps its Godot core in native `android/`/`ios/` shell apps to embed platform-native UI, store, and ad SDKs around the Godot view. This template ships without that shell — see `core/EXPORT_MOBILE.md` for the full tradeoff — because most new cross-platform Godot projects don't need platform-native chrome on day one, and maintaining two extra build systems (Gradle, Xcode) has a real ongoing cost that only pays for itself once a project actually needs it.

## Architecture Decision Records

Non-obvious, hard-to-reverse decisions get an ADR under [`docs/adr/`](adr/) — see [`docs/adr/0001-record-architecture-decisions.md`](adr/0001-record-architecture-decisions.md).
