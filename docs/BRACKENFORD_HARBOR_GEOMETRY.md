# Brackenford harbor pier blockout

## Included

`BrackenfordHarborBuilder` reads the three pier dimensions from the exterior manifest and the provisional north-bank locations from the river alignment. Each pier derives its orientation from the river's local tangent, so it turns with the bend instead of assuming the river is perfectly straight.

The builder creates:
- A structural deck and walkable deck collision.
- Individually spaced plank overlays.
- Timber support piles beneath the deck.
- Mooring posts at the outer corners.

## Scope and quality

This is structural geometry, not final harbor art. The current timber meshes use simple profiles and need authored weathered-oak materials, varied pile wear, rope fenders, bollards, crane, fishing racks, cargo clutter and lighting. No final shoreline wall or natural bank transition is created yet.

All three placements remain provisional. Their positions must be reconciled with the final riverbed, terrain, quay apron and building access before the final consolidated verification. The builder intentionally does not add a boat navigation system or invisible water collision.
