# Brackenford district scene and streaming plan

Status: provisional scene-package plan derived from the exterior blockout and site plan.

## District ownership

The six chunks are River Quay, Market Ward, Lantern Row, Craft Lane, Shrine Court and East Gate. Each has a load anchor, radius, contents, neighbor dependencies and safe unload conditions in `data/settlements/brackenford_scene_package.json`.

Market Ward is the central navigation hub. River Quay and Craft Lane remain linked to it; the other districts retain their adjacent route connections. The river and terrain must remain visually and physically continuous across chunk boundaries.

## Runtime invariants

- Never unload the player's current chunk.
- Never unload an active interaction or quest-critical actor.
- NPC schedules and task state belong to persistent world state, not disposable scene nodes.
- Keep navigation links across neighboring chunks.
- Use preload margin and unload hysteresis to prevent rapid load/unload oscillation.
- Treat the four-chunk simultaneous limit as an initial memory budget to profile, not a verified device capability.

## Build sequence

Create continuous terrain and river first, then district layers, streets and vertical routes, building shells, landmark silhouettes, harbor structures, collisions/navigation, dressing, NPC anchors and finally LOD/streaming integration.

## Device honesty

The Compatibility renderer and 30 FPS objective remain candidates. Nothing in this document proves the scene runs on the Infinix X6515. The final profile must be measured on-device after a real scene exists.
