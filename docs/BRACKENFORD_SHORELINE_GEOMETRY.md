# Brackenford Shoreline Geometry

## Purpose
Adds a first geometric pass for the two distinct riverbanks described in the river alignment:
- **North quay bank:** a low stone retaining-wall blockout, deliberately interrupted around the three proposed pier approaches.
- **South natural bank:** a wider gravel shelf that can later receive mud, pebbles, reeds and willow clusters.
- **North upper transition:** a narrow raised ribbon to reserve the landward transition above the quay wall.

## Integration
`BrackenfordShorelineBuilder.build_shoreline(alignment, wall_material, gravel_material, mud_material)` returns a node group intended to be composed after the river and harbor geometry.

The wall is collision-backed. The two shelf ribbons are visual geometry only and must not be treated as navigation or terrain collision.

## Explicit limitations
- Centerline, pier positions and elevations remain provisional.
- The shelf ribbons are not sculpted terrain and are not guaranteed to meet the generated terrain without seams.
- The wall is a continuous blockout masonry strip with pier openings, not final authored stonework.
- No final mud/gravel textures, rock scatter, reed meshes, willow trees, wetness response, foam, water reflections or erosion decals are included.
- Material slots must be assigned before the shoreline can be considered visually complete.
- The geometry has not been built or tested in Godot and is not yet a playable scene.

## Quality gate
Final art must replace the plain blockout wall and shelf materials with detailed, varied masonry, layered shoreline deposits, non-repeating pebble/rock placement, authored reeds and terrain-conforming transitions. Do not accept flat-color strips as final art.
