# Corruption: Origin of Chaos

An original third-person 3D fantasy RPG for Android, set in Godseden.

## Project status

**Foundation phase.** The repository is being prepared around the approved world canon and a scalable Godot 4 architecture. No playable build or performance result is claimed yet.

The visual target is detailed anime / semi-realistic 3D: expressive adult characters, properly layered equipment, distinctive inhabited settlements, and environments with depth. Low-end settings may reduce rendering cost, but must not replace the art direction with crude placeholder models.

## Current technical direction

- Engine: Godot 4.
- Initial renderer target: Compatibility (OpenGL), subject to real-device validation.
- Platform priority: Android, with adaptive quality settings.
- World structure: streamed regions rather than one enormous always-loaded scene.
- Gameplay: third-person exploration and combat, flexible skills, equipment, relationships, quests, and local saves.
- No paid APIs, subscriptions, rented servers, or paid asset dependencies.

## Repository map

- `docs/CANON.md`: established Godseden lore. Canon and undecided questions are kept separate.
- `docs/TECHNICAL_ARCHITECTURE.md`: architecture and device constraints.
- `docs/ASSET_POLICY.md`: asset licensing and visual-quality gate.
- `scripts/`: reusable gameplay foundations.

## Non-negotiable project rules

1. Do not contradict established canon.
2. Do not present placeholder art as final game art.
3. Every external asset must have a recorded source and verified license before distribution.
4. Do not claim an APK, playable milestone, or performance result until it has actually been built and checked.
5. Integrate the planned corrections and resources before the single consolidated verification phase.

## Build status

Not built or tested yet. This is intentional during the foundation and asset-integration phase.
