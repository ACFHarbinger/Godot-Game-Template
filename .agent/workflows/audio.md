# Workflow: Audio Changes

1. Pick (or create) the right bus for the new sound's category (SFX/Music/UI/Voice) in the Audio Bus Layout before wiring playback code.
2. For one-shot SFX, reuse a pooled player or connect `finished -> queue_free` on a spawned one — confirm in the editor's remote scene tree that instances aren't piling up after repeated triggers.
3. For spatial audio, set `max_distance`/attenuation deliberately and test at the actual in-game distances the sound will play at, not just at the origin.
4. Playtest with the target bus muted/soloed to confirm the new sound landed where intended.
