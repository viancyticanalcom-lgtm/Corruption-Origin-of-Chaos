# Brackenford Shoreline Geometry

## Purpose
Adds a first geometric pass for the two distinct riverbanks described in the river alignment:
- **North quay bank:** a low stone retaining-wall blockout, deliberately interrupted around proposed pier approaches.
- **South natural bank:** a wider gravel shelf reserved for mud, pebbles, reeds and willow clusters.
- **North upper transition:** a narrow raised ribbon above the quay wall.

## Integration
`BrackenfordShorelineBuilder.build_shoreline(alignment, wall_material, gravel_material, mud_material)` returns a node group composed after river and harbor geometry. The wall has collision; shelf ribbons are visual only.

## Explicit limitations
- Centerline, pier positions and elevations remain provisional.
- Shelf ribbons are not sculpted terrain and are not guaranteed to meet generated terrain without seams.
- Wall is blockout masonry, not final authored stonework.
- No final shoreline textures, rock scatter, reeds, willow trees, wetness response, foam, reflections or erosion decals are included.
- Material slots must be assigned before visual completion.
- Geometry has not been built or tested in Godot and is not a playable scene.

## Quality gate
Final art must use detailed, varied masonry, layered shoreline deposits, non-repeating pebble/rock placement, authored reeds and terrain-conforming transitions. Flat-color strips are not acceptable as final art.
