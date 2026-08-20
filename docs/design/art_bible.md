# Art Bible: [Your Game's Title]

The single source of truth for visual direction — an artist (human or AI
assistant) should be able to produce on-model work from this document alone.

---

## 1. Visual Style & Art Direction

[Describe the target style concretely: reference art, rendering approach
(pixel art / hand-painted 2D / stylized 3D / etc.), and what it should
never look like. Vague adjectives ("vibrant", "immersive") are not
direction — cite reference images or comparable shipped games instead.]

### 1.1 Color Palette Guidelines

[Define the palette rules: primary/accent colors, how palette shifts
communicate state (e.g. danger, success), and any accessibility constraints
(contrast ratios, colorblind-safe pairings).]

---

## 2. UI/UX Wireframe Guidelines

[Layout conventions for HUD and menus — safe-area margins for mobile,
touch-target minimum sizes, how the UI should read across the export
targets in `../ARCHITECTURE.md`.]

### 2.1 HUD Layers

[List the HUD layers from back to front and what each communicates.]

---

## 3. Sprite / Model Requirements

[Delete whichever doesn't apply. For 2D: spritesheet dimensions, animation
frame-rate conventions, naming conventions matching `game/scripts/`'s asset
lookup expectations. For 3D: poly budget per asset class, texture atlas
conventions.]

### 3.1 Animation States

[List the required animation states per entity type (idle, move, attack,
hit, death, etc.) so animators and engineers agree on the contract up
front.]

---
*Document Version: 0.1*
*Authoritative Reference: `.agent/AGENTS.md`*
