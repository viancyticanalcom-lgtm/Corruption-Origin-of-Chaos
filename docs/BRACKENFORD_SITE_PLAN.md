# Brackenford site plan and terrain terraces

Status: provisional placement plan for the first exterior scene pass. It refines the exterior blockout; it does not change world canon.

## Terrain

The quay is the zero-metre datum. The town climbs in a sequence of terraces: lower residential lanes at about 1.5 m, Market Ward at 3 m, Craft Lane at 5 m, Shrine Court at 7 m and East Gate at 9 m. The river remains the lowest continuous landform. Retaining walls are used only where the town presses against the bank; elsewhere the bank can soften into gravel, reeds and grass.

Drainage follows the natural fall toward the river. Street channels must not discharge through door thresholds or create permanent puddles across primary routes.

## Building placement

All twelve building footprints from the settlement manifest now have provisional centers, footprints, orientation, entrance direction, storey count and clearance needs in `data/settlements/brackenford_site_plan.json`.

The placement reserves:
- a visible harbor-facing balcony for the Lantern House;
- a separated working yard for the Red Anvil;
- drying space for the Netmaker's Loft;
- a quiet forecourt around the shrine;
- a turning yard at the stables;
- lookout space around the Quay Watch House.

These are layout reservations, not finished architecture.

## Scene-authoring sequence

Sculpt the river basin and terraces first, then roads and retaining walls, then building footprints and entrances. Docks and shoreline transitions follow. Only after circulation and silhouettes are stable should the environment receive detailed props, vegetation, lighting and LODs.

## Quality guard

The final scene must not use repeated prefab facades or primitive placeholder buildings as finished art. Roof silhouettes, material variation, weathering, drainage, window depth and believable scale are required. Performance reductions should target distant detail and effects before the defining architecture.

No terrain mesh, building model, collision, navmesh, shader or playable town scene is included in this data-only milestone.
