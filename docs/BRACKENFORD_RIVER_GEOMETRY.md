# Brackenford river and harbor geometry

## Current addition

The provisional river alignment lives in `data/settlements/brackenford_river_alignment.json`. It translates the exterior brief into a curved east-to-west centerline south of Market Ward and a westward harbor basin. The points, depths, widths and pier offsets are **layout proposals**, not locked canon or surveyed geography.

`BrackenfordRiverBuilder` generates:
- A continuous water-surface ribbon at the quay datum.
- A submerged riverbed ribbon with a static trimesh collision floor.
- Interpolated bends between authored control points.

## Not yet implemented

This is deliberately not being presented as a finished river. It does not sculpt the terrain into a basin, create visible bank slopes, retaining walls, reeds, shoreline stones, water shaders, reflections, foam, current simulation, boat movement or dock structures. Those need their own geometry/material work and must be reconciled with final building access and town terrain.

The water mesh is visual only. The bed collision is a blockout floor, not a swimming/wading system. The next production step is to establish the north-bank quay edge and build the three piers against the local river tangent, then add the shore transition meshes.
