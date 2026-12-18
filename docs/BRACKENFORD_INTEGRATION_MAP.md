# Brackenford integration map

Status: production handoff map for the first settlement. All coordinates and asset choices remain provisional until reviewed in a real scene.

## Source-of-truth files

| Concern | File | Owns |
|---|---|---|
| Districts, streets, river, piers and sightlines | `data/settlements/brackenford_exterior.json` | Exterior spatial graph |
| Elevations, building footprints and clearances | `data/settlements/brackenford_site_plan.json` | Terrain and plot placement |
| Building identity and facade construction grammar | `data/settlements/brackenford_facades.json` | Twelve unique architectural profiles |
| District loading policy | `data/settlements/brackenford_scene_package.json` | Chunk ownership, dependencies and memory rules |
| NPCs and services | `data/settlements/brackenford.json` | Adult NPC identities, schedules' source data and quest hooks |
| Interior room plans | `data/settlements/brackenford_interiors.json` | Room-level layout targets |

## Integration contracts

- Exterior district IDs must match the district chunk IDs.
- Every building plot must have exactly one facade profile.
- Street edges must resolve to existing street nodes.
- District chunks must preserve neighbor links and protect active interactions, quest-critical actors and the player's current district.
- Terrain, river and navigation remain continuous across district boundaries.
- NPC schedules and persistent quest state must not live only inside unloadable scene nodes.

## Automated data gate

`scripts/world/brackenford_production_gate.gd` cross-checks the four exterior production manifests. It checks IDs, references, anchors, pedestrian widths, district dependencies and essential unload protections.

It does not inspect mesh quality, collision, navigation baking, scene imports, frame rate or Android compatibility. Those require the consolidated verification phase with actual scene assets and a device build.

## Scene assembly order

1. Continuous river basin and terrain profile.
2. District terrain surfaces, retaining walls and drainage.
3. Street network, ramps, stairs and navigation surfaces.
4. Bespoke building shells and real openings.
5. Landmark roofs, balcony, shrine and gate sightlines.
6. Piers, shoreline transitions and water.
7. Collision and navigation bake.
8. District dressing, lighting and ambience.
9. NPC spawn anchors and schedule integration.
10. LOD, streaming and Android profiling.

## Art gate

No building is accepted because it merely occupies its footprint. Each must pass a street-level inspection for distinct silhouette, believable scale, real opening depth, material response, roof construction, contact points and absence of visible intersections. Low-poly or primitive placeholder kits are not final assets.
