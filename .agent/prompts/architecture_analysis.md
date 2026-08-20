# Architecture Analysis Prompt

**Intent:** Get an AI assistant to analyze a proposed change against `core/`'s module boundaries before implementation.

## The Prompt

Given the following proposed change: [DESCRIBE CHANGE], analyze it against `.agent/AGENTS.md` §3 (Core Architectural Boundaries):

1. Which `core/` module(s) does this change touch (`scenes/`, `scripts/{autoload,ui,gameplay,data}`, `src/cpp/`)?
2. Does it introduce a new autoload? Justify why the state is genuinely global rather than passable by reference.
3. Does it cross the GDScript/GDExtension boundary? If so, confirm the crossing is through `_bind_methods()`-declared methods only.
4. Does it introduce or modify a physics collision layer? Note the layer name and what it should/shouldn't collide with.
5. Flag anything that would violate §3.1's UI/gameplay separation or §8.3's determinism requirement.

Produce a short module-boundary map before any code is written.
