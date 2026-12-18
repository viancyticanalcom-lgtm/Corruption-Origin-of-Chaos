# Brackenford Shoreline Asset Research

Research date: 2026-12-18

## Selection rule
The project targets detailed anime/semi-realistic 3D, not low-poly or flat-shaded village art. Free assets are candidates only after visual inspection, license review and import validation. Triangle count alone does not establish visual quality. Do not silently promote stylized or low-poly assets to final-art status.

## Strong material candidate: weathered stone PBR

### PolyScan — Weathered Stone Wall Texture
- Page: https://polyscann.com/asset/weathered-stone-wall-texture-66f9a9
- Reported source: photogrammetry.
- Seamless PBR; albedo, AO, glossiness, roughness, height and normal maps.
- Up to 8K; CC0.
- Intended use: stone wall material source for quay masonry, subject to preview inspection and mobile downscaling.
- Mobile policy: do not ship 8K maps by default. Prepare 2K hero materials and 1K/512px LOD or distant variants after actual import tests.

### PolyScan — Stone Wall
- Page: https://polyscann.com/asset/stone-wall-texture-c93045
- Photogrammetry, seamless PBR, 8K source; albedo, normal, roughness, height and AO.
- Reported CC0.
- Candidate for rough-cut masonry, not yet visually approved or downloaded.

### PolyScan — Weathered Stacked Stone Wall
- Page: https://polyscann.com/asset/weathered-stacked-stone-wall-515cd5
- Photogrammetry; seamless PBR; albedo, AO, roughness, height and normal.
- Reported CC0.
- Candidate for irregular quay stones, not yet visually approved or downloaded.

## Vegetation candidates

### tevy — Common Reed Clump
- Page: https://tevy.dev/models/common-reed
- 17,108 triangles, 1.2 MB LOD0; three LODs (17,108 / 4,040 / 72 triangles).
- CC0 1.0; wind sway/flutter data documented.
- Pinned GLB: https://tevy.dev/models/common-reed/v1/lod0.glb
- Strong technical candidate for south-bank reed clusters. Inspect actual render and import before approval.

### Grab3D — Cattail
- Page: https://grab3d.com/models/nature/cattail/
- 9,380 triangles, 2K base color/roughness/metallic/normal textures; GLB 904 KB and FBX 1.6 MB.
- CC0 1.0; Godot 4 import is documented.
- Stylized rather than photorealistic. Candidate for controlled use if its appearance fits the chosen art direction.

### 3DAssets.dev — Crack Willow Pollard
- Page: https://3dassets.dev/assets/temperate-forest-ecology-crack-willow-pollard-41b030b4
- About 1.5k triangles; CC0 1.0.
- Likely too simplified for close-up hero vegetation. Consider only distant/background silhouettes after preview review.

## Harbor geometry candidates

### Vinish.Dev — Harbor Kit
- Page: https://vinish.dev/free-3d-models/harbor-kit
- 12 models, GLB/glTF/OBJ/STL, CC BY 4.0, no login.
- Includes quay sections, quay stairs, timber pier, portal crane, capstan, warehouse, harbor hut, pontoon, gangway, beacon and lobster pots.
- Reported range: 507–7,130 triangles; individual files 86–711 KB.
- Useful as technical/blockout reference and possible distant props. Geometry density and material fidelity are not sufficient evidence for close-up final art. Attribution required.

### 3DAssets.dev — Pirate Port and Tall Ships
- Page: https://3dassets.dev/packs/pirate-port-and-tall-ships
- 31 GLB models, 4.8 MB total, CC0 1.0; includes stone quay sections, quay stairs, timber jetty, bollards, ships, boats and port fittings.
- Original AI-assisted geometry. The pack is coherent and light, but visual quality must be inspected; not automatically approved as hero art.
- Godot 4 reads GLB directly according to the publisher.

### PolyFork — Quay Wall Run
- Page: https://polyfork.dev/asset/quay-wall-run-cec8c1
- 4 m modular wall, 1,146-triangle flat version and a 4,547-triangle / 8-material detailed edition (3.1 MB).
- Commercial use allowed; no attribution required for the game asset; redistribution restrictions apply.
- The more detailed edition is worth previewing, but low geometry count means it must not be assumed to deliver close-up stone detail without strong maps/materials.

## Rejected as final-art shortcuts
- Free low-poly harbour starter kits and low-poly quay/prop sets are not approved for close-up use. They may serve as temporary blockout only.
- Any source with unclear license terms stays out of the project until clarified.
- No candidate in this report has been downloaded, imported, optimized or tested in Godot.

## Next gate
1. Inspect actual 3D previews and texture channels.
2. Confirm each asset's license from its source page and preserve attribution where required.
3. Prefer photogrammetry/PBR source materials and detailed modular meshes for hero shoreline sections.
4. Downscale and create LODs for Android without flattening the visual style.
5. Import only after the asset set and shoreline geometry are ready for the single consolidated verification phase.
