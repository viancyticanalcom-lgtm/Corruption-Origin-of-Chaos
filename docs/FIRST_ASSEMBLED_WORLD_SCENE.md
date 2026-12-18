# First assembled Godseden scene

The project main scene now opens the Brackenford world assembly scene at `res://scenes/world/brackenford.tscn`.

## What the scene assembles

- Continuous elevation terrain from the authored district anchors.
- The eight-edge street network with material assignments and collision.
- River water surface and submerged bed.
- Three harbor piers.
- Provisional quay wall and both bank transition strips.
- Directional sunlight, procedural sky, and a high overview camera.

## Important status

This is the first assembled world scene, not a finished playable town. Building shells, final shoreline sculpting, vegetation, navigation baking, player controls, NPCs, imported hero assets and Android profiling are still outstanding. The current geometry builders are blockout foundations. The scene and scripts have not yet been run in Godot; they are queued for the single consolidated verification phase after the remaining world assembly is integrated.

## Visual policy

No low-poly village kit is being used as final architecture. Candidate models are integrated only after their appearance, scale, license, and fit against authored plots have been checked. The scene's terrain, stone and timber materials are first-pass world materials and will be refined during the art pass.
