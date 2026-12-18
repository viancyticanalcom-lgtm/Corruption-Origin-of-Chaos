# Brackenford — free environment asset research

Research date: 2026-12-17. These are candidates, not assets already imported or approved for the game. Each candidate still needs a visual inspection, download review, import review and mobile performance assessment.

## Quality gate
Brackenford's final environment must keep the approved high-quality anime / semi-realistic 3D direction. A free license is not enough. Reject assets whose final in-engine appearance reads as toy-like, flat-shaded low-poly, primitive, or materially poorer than the target. Texture resolution alone does not guarantee quality.

## Strongest candidates to inspect

### Lau Studio — Medieval Timber Village Buildings with Interiors (free sample)
- Source: https://lau-studio.itch.io/medieval-timber-village-buildings-with-interiors-free-sample
- Two complete buildings: a two-storey bakery and a multi-storey blacksmith forge.
- GLB, FBX and OBJ; shared 2K PBR base-color, roughness and normal textures; stated real-world scale.
- Listing states Godot 4, Unity, Unreal Engine 5 and Blender testing.
- Download listed as 168 MB.
- License statement allows personal and commercial games, animations and renders; credit appreciated but not required. It prohibits reselling or redistributing the assets as standalone 3D assets and AI training.
- Decision: **priority visual-inspection candidate**, especially for the Red Anvil and a future bakery. The page tags the style as low-poly, so it is not accepted automatically. Inspect the actual meshes, material response, proportions and in-game appearance before use.
- Evidence: https://lau-studio.itch.io/medieval-timber-village-buildings-with-interiors-free-sample

### izanai — Half-Timbered House, procedural PBR
- Source: https://izanai.itch.io/ (linked from the GetAssetPack listing)
- One two-storey half-timbered house in GLB, listed as CC0.
- 2K embedded PBR color, normal and ORM maps; geometry detail for stone, plaster and tiled roof; weathering such as moss, lichen, cracks and peeling plaster.
- Listed download size: 41 MB for one building.
- Decision: **high-priority single-building inspection candidate** for Brackenford's residential architecture. The source listing and file must be checked directly; 41 MB is large for a mobile game and would need a measured optimization pass without stripping the detail.
- Evidence: https://getassetpack.com/asset/half-timbered-house-procedural-pbr-model

### 3DAssets.dev — medieval realistic architecture catalogue
- Source: https://3dassets.dev/assets?category=buildings&tag=realistic&theme=medieval
- Catalogue reports 59 medieval building GLBs, each under 25 MB, and states CC0 / commercial use / modification without attribution.
- Examples include timber-frame wall modules, shop fronts, stable doors, forge hearths, chimneys and monastery architectural pieces.
- Some individual pages disclose AI-generated assets. Inspect each model's page and geometry individually; do not treat the catalogue as one uniform quality level.
- Decision: **modular detail and prop candidate pool**, not a ready-made town. Several items have low triangle counts, so accept only pieces whose close-up materials, geometry and silhouette meet the visual bar. Avoid assembling a whole town from repetitive modules.
- Evidence: https://3dassets.dev/assets?category=buildings&tag=realistic&theme=medieval

## Rejected as final-art sources

### Quaternius — Medieval Village MegaKit
- Source: https://quaternius.itch.io/medieval-village-megakit
- 300+ modular pieces, GLTF/FBX/OBJ, Godot source project and CC0. Standard download is listed as 153 MB; source project as 675 MB.
- Decision: **not final art**. Its stylized/low-poly appearance conflicts with the user's explicit visual requirement. Do not use it to populate Brackenford just because it is convenient or free. It may be used only for invisible layout tests if needed.

### EmaceArt — Slavic Medieval Village Free
- Source: https://assetstore.unity.com/packages/3d/environments/fantasy/slavic-medieval-village-free-modular-environment-kit-167010
- 220+ low-poly assets, Unity Asset Store EULA, free starter pack.
- Decision: **rejected for final art** due to low-poly art direction and Unity-specific licensing/import overhead for this Godot project.

## Integration policy
1. Inspect actual model previews and downloaded files, not just marketing screenshots.
2. Record exact per-asset license and whether embedding in a commercial game is allowed.
3. Keep source assets separate from runtime-optimized exports; never redistribute source packs as a standalone asset bundle.
4. Inspect scale, normals, UVs, material maps, collision, interior walkability and door pivots.
5. Build a representative street corner and one complete interior before accepting a pack for the whole town.
6. Measure draw calls, texture memory, mesh cost and loading size on target hardware later. Do not run partial builds or tests while the resource set is still being integrated.
7. Preserve the intended visual quality through LODs, mesh batching, texture atlases and streamed interiors; do not replace detailed art with crude low-poly substitutes.

## Current status
No candidate in this document has been downloaded, imported, optimized, or tested in the project. This document records research and a shortlist only.
