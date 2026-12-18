# Brackenford original asset import gate

The previous generated market, quay, street-furniture and shrine dressing made from primitive meshes has been removed from runtime assembly. It is not approved game art.

The scene now accepts only imported GLB scenes from `assets/3d/brackenford/`. Missing source files are deliberately skipped and reported in node metadata. No boxes, cylinders, spheres or other procedural proxies are created as replacements.

## Selected original assets

- **Medieval Merchant Stall**: CC0 1.0, 7.3 MB GLB, 29,975 triangles, three embedded PBR maps up to 2K. Source: https://stuffin3d.com/en/model/medieval-market-stall
- **Timber-Framed House**: CC0 1.0, 2.0 MB GLB, 20,308 triangles with three LODs. Furnished walk-in ground floor, opening door and shutters. Source: https://tevy.dev/models/timber-frame-house

The sources and license terms were checked. The binary downloads could not be transferred into this repository in this execution environment, so neither asset is falsely marked imported. Their exact target paths and placement records are ready in `data/settlements/brackenford_imported_assets.json`.

## Required next import checks

1. Add the original GLB files at the exact paths in the manifest.
2. Inspect the models in Godot and confirm real-world scale and pivot.
3. Fit the cottage into the Ferryman's Cottage plot without blocking its entrance.
4. Confirm the three stalls preserve the five-metre plaza crossing.
5. Validate collision, materials, texture memory and LOD selection before any Android build.

No procedural substitute is permitted.
