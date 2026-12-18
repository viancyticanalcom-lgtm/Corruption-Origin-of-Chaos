# Brackenford walkable interior asset audit

Research status: 2026-12-18. This is an asset-screening document, not an import record. No model in this audit has been downloaded, opened in Godot, collision-tested, or approved for final production.

## Quality and integration rules

- Preserve Brackenford's authored building identities, plot dimensions, entrance directions, and interior blueprints. A candidate is a reference or a possible base, never permission to silently replace a custom building.
- A walkable interior must be checked for real openings, continuous floors, stair slope/width/headroom, door clearance, camera clearance, collision, scale, and navigation. A render or a model listing does not prove these.
- Keep exterior and interior separate when that helps streaming. Use authored collision/navigation rather than assuming imported meshes provide either.
- Reject low-poly, miniature, cutaway/dollhouse, or visibly mismatched styles as final hero assets. They may be useful only as blockout/reference material.
- Keep imported source files and license/attribution records together. No bulk packs until each chosen model has passed visual and technical inspection.
- Target Android budgets with LODs and texture reduction, but do not sacrifice the semi-realistic visual direction.

## Candidates

### A. Medieval Building with Interior — Pedro de Santi / Sketchfab
- Source: https://sketchfab.com/3d-models/medieval-building-with-interior-2d995df46dd4420093925736f411077b
- Listing reports three floors, 12.8k triangles, separated interior/window/door/detail objects, and stairs.
- License: Creative Commons Attribution (CC BY); creator attribution is required. Preserve creator and license details in credits if used.
- Status: **high-priority inspection candidate**, not approved.
- Checks required: downloadable format and material integrity; whether floors, stairs and doors are truly separate and traversable; real-world scale; door swing/openings; collision; missing ceilings/walls; camera clearance; exact CC BY version and attribution string.
- Potential use: structural reference for multi-floor residential or commercial interior. Do not assign to a specific Brackenford building until it fits that building's authored plan.

### B. Blacksmith Forge — Tevy
- Source: https://tevy.dev/models/blacksmith-forge
- Pinned GLB: https://tevy.dev/models/blacksmith-forge/v1/lod0.glb
- CC0 1.0. Listing reports 9,334 triangles, 1.8 MB, three LODs, dimensions 9.39 × 7.34 × 7.03 m, open-fronted workshop, forge, bellows, anvil, quench trough, racks and grindstone.
- Status: **strong visual/function candidate for reference or selective use**, pending inspection.
- Important mismatch: its listed size may exceed some custom workshop footprints. It is open-fronted, so it is not a complete enclosed building. Treat it as a forge-work-area candidate, not a drop-in replacement for Red Anvil.
- Checks required: scale/pivot, texture/material quality, forge effects, moving-part behavior, collision and fit against Red Anvil's authored plot and interior plan.

### C. Medieval Medium House Interior — AnyRPG / OpenGameArt
- Source: https://getassetpack.com/asset/oga-medieval-medium-house-interior
- CC0 listing; BLEND format; 10,196 triangles. Described as a modular explorable multi-floor house with stair layout, two roof configurations, two heights, plaster/brick skins, wide/narrow doors and chimney options.
- Status: **high-priority structural candidate**, pending source inspection and conversion.
- Checks required: confirm original source/license chain, inspect Blender hierarchy and modular pieces, convert to GLB/glTF, verify scale, stair collision, door openings, wall/roof variants and whether the interior is genuinely open and traversable.
- Potential use: modular construction grammar for multiple distinct interiors, with authored material/facade variations. Avoid repeating the same layout visibly.

### D. Medieval Building with Interior 02 — Pedro de Santi / Sketchfab
- Source: https://sketchfab.com/3d-models/medieval-building-with-interior-02-41172abc325741b1bf2d7b927fe2e51f
- Listing reports four floors, 14.2k triangles, separate interior/window/door objects and stairs.
- License: Creative Commons Attribution (CC BY); attribution required.
- Status: **secondary inspection candidate**. Same technical and license checks as candidate A. Do not assume the second model is compatible with the first.

### E. Blacksmith workshop corner — Innerscene
- Source: https://www.innerscene.com/tools/library/3d-parts/blacksmith-s-workshop-corner-4bce5d7b
- CC0; GLB; 4.8 MB; stated real-world size approximately 4.23 × 3.23 × 3.00 m. Includes forge, hood, anvil, quench tank, vise bench, hammers, tongs and tools.
- Status: **selective prop/room-dressing candidate**, not a complete building.
- Checks required: inspect geometry and texture density, compare scale to Red Anvil's work area, check duplicate props and performance.

### F. Medieval cutaway house interior — Mint
- Source: https://mint.gg/free-3d-models/cutaway-house-interior
- CC0; GLB 2.1 MB; 19,906 triangles; two-story half-timbered cutaway with stairs and furniture.
- Status: **rejected as a direct playable building** because it is cut open as a dollhouse/cutaway. Useful only as a visual reference for room dressing and vertical arrangement.

## Decisions for Brackenford

1. Inspect A and C first for genuinely walkable multi-floor architecture.
2. Inspect B and E for Red Anvil's forge/workshop layout, while retaining the custom building's identity and plot.
3. Keep D as a backup architecture candidate.
4. Do not use F as a playable scene.
5. No assets are yet downloaded, imported, collision-tested, or integrated. This audit records research only.

## Source references
- Sketchfab listing A: 12.8k triangles, three floors, separate interior/doors/windows, stairs, CC Attribution.
- Tevy forge: CC0 1.0, dimensions, LODs, file size and forge contents.
- AnyRPG modular house: CC0 listing, BLEND format, modular variants, stairs and multiple floors.
- Innerscene workshop corner: CC0, GLB, stated dimensions and workshop contents.
- Mint cutaway: CC0, GLB size, triangle count and cutaway layout.
