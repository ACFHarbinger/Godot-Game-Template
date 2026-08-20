# Rule: Networking/Multiplayer Conventions

**Scope:** Applies once §2.5 of `docs/moon/ROADMAP.md`'s networking design spike actually starts — this template ships single-player only.

## Enforced

1. Use Godot's high-level multiplayer API (`MultiplayerAPI`, `MultiplayerSpawner`, `MultiplayerSynchronizer`, `@rpc` annotations) — don't hand-roll a socket protocol unless the high-level API has been proven insufficient for a specific, documented reason.
2. Anything server-authoritative uses `@rpc("authority")`, not a client-trusted RPC, for any value that affects other players' outcomes.
3. Any RNG/state-machine transition a network peer replays deterministically must use a seeded `RandomNumberGenerator` synced at session start — see `.agent/AGENTS.md` §8.3.

## Rejected on sight

- A gameplay-affecting RPC callable by any peer (`@rpc("any_peer")`) with no server-side validation of the payload.
- Hand-rolled `WebSocketPeer`/raw `PacketPeerUDP` code where `MultiplayerAPI` already covers the use case.
