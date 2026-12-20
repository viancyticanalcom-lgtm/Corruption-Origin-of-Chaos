# Brackenford structure integration

Status: imported-structure pipeline integrated; source binaries and final architecture remain pending.

## Runtime assembly change

The Brackenford scene no longer calls the procedural building-shell generator. Those shells used box/plane geometry and are not acceptable as final visual architecture. The builder source is retained for reference, but is disconnected from runtime assembly.

The scene now calls `BrackenfordImportedAssetPlacer`, which reads `data/settlements/brackenford_imported_assets.json`, loads only local imported PackedScene/GLB files, applies explicit placements, and records missing or rejected entries in node metadata. Missing files are skipped. There is no procedural fallback.

## Structure anchors

`data/settlements/brackenford_structure_registry.json` records all twelve authored building plots, footprints, district elevations inherited from the site plan, architectural identities and asset gates. The registry preserves the existing site-plan positions and prevents generic model duplication from becoming the town's final architecture.

## Current imported model candidates

- Merchant stall: CC0 1.0 GLB, 29,975 reported triangles, 7.3 MB. One primary placement only; the model binary is not yet in the repository.
- Timber-framed cottage: CC0 1.0 GLB, 20,308 reported triangles with LOD variants. Ferryman's Cottage candidate; scale and fit remain unverified and the binary is not yet in the repository.

Other plots remain intentionally unfilled until distinct, visually acceptable imported models are sourced and reviewed. A missing building is preferable to presenting crude proxy geometry as finished art.

## Verification boundary

No Godot editor import, scene run, collision/navigation validation, build or Android performance test has been run. This integration is source-level only. The scene remains a composition scaffold, not a finished playable town.
