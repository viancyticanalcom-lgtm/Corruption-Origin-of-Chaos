# Brackenford Workshop Asset Audit

## Best candidate found: Tevy Blacksmith Forge

Source: https://tevy.dev/models/blacksmith-forge  
Pinned GLB: https://tevy.dev/models/blacksmith-forge/v1/lod0.glb  
License: CC0 1.0.

Published specifications:
- LOD0: 9,334 triangles, 1.8 MB.
- LOD1: 6,480 triangles, 647 KB.
- LOD2: 1,570 triangles, 145 KB.
- Dimensions: 9.39 × 7.34 × 7.03 m.
- Moving parts: bellows and grindstone.

The model is an open-fronted medieval workshop beneath an oak-shingle roof. The described dressing includes a stone forge hearth with glowing coals and hooded flue, leather bellows, an anvil on a stump, quench trough, tool racks, grindstone and charcoal heap.

**Decision:** strongest current candidate for the working forge area and interior activity of Red Anvil. The three LODs are especially useful for the mobile target.

**Important limitation:** this is an open-fronted workshop, not a verified complete enclosed blacksmith building with a full accessible interior. Do not replace Red Anvil's unique facade, building shell or street identity with this asset. Integrate it as a workshop module only if its actual preview, scale, pivots, materials and collision pass inspection.

## Secondary candidate: 3DAssets.dev Village Smithy

Source: https://3dassets.dev/assets/blacksmith-forge-and-armoury-blacksmith--bb9e9c8a-starter-scene  
License: CC0 1.0. Published at 42,072 triangles, 12 materials, 2 textures and 1.9 MB. The open-fronted smithy is approximately 16.42 × 4.97 × 17.478 m. The listing reports AI-assisted production.

**Decision:** useful comparison/reference only. It is much heavier than Tevy's forge and its actual look and geometry need direct inspection. Do not adopt solely from listing specs.

## Rejected building shortcut

Mint Medieval Blacksmith Shop is explicitly labeled low-poly, so it remains rejected as final close-up architecture even though it is CC0 and lightweight. It must not be used to lower the visual standard.

## Integration conditions

Before any asset enters the project:
1. Download the exact pinned source and preserve its license/source record.
2. Inspect the GLB preview and actual geometry, materials, texture resolution, scale, pivots and moving parts.
3. Check Godot 4 import, collision and draw cost during the single consolidated verification phase.
4. Ensure the forge module fits Red Anvil's existing site plan without blocking its yard, pedestrian routes or neighboring plots.
5. Keep the custom Red Anvil facade and building identity intact.

## Honest status

Research only. No model was downloaded or imported. No scene was changed. No builds or tests were run. This preserves the project's rule to integrate the full set of corrections and resources before one consolidated verification phase.
