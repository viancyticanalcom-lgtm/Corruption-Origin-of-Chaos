# Visual asset audit — Brackenford and character pipeline

Research snapshot: 17 December 2026. This is a quality and compatibility audit, not a claim that any asset has been downloaded or integrated.

## Non-negotiable art direction
High-quality anime / semi-realistic 3D. Characters need expressive mature faces, believable anatomy, detailed hair, layered clothing and clean silhouettes. Buildings need varied silhouettes, textured materials, believable scale, trim, roofs, windows, interiors and coherent lighting. No voxel, blocky, toy-like or obvious low-poly final art. A free license never overrides the visual-quality requirement.

## Character sources

### Broadside 2037 — 50 hand-made rigged anime characters
Source: https://broadside2037.com/free-3d-anime-characters
- Individual characters marked Free (CC0) are public domain; do not assume other entries have the same license.
- The 50-character starter pack is hand-made, explicitly states no AI, has 9,082–13,933 triangles per character, 67–69 bones and 17 facial expressions.
- Available pack sizes reported by the source: FBX 186 MB, GLB 284.3 MB, VRM 299.2 MB. Individual VRM downloads are available from character pages.
- VRM 0.x can be converted through Blender to glTF/FBX for Godot, but import, skeleton mapping, facial expression mapping, material conversion and Android runtime cost still need validation.
- Visual risk: the collection shares proportions and a recognizable avatar aesthetic. It may work for a consistent NPC base, but must not become the entire cast without redesign and variation.
- Verdict: **best character pipeline candidate to inspect first**. Select a small number of individually CC0 characters, inspect their faces, hair, clothing and topology, then test retargeting and customization. Do not download the 186 MB pack until the sample passes.

### Mint — Semi Realistic Anime Girl
Source: https://mint.gg/free-3d-models/semi-realistic-anime-girl
- CC0 1.0, 19,968 triangles, 2 MB GLB, one mesh, one material and three embedded textures.
- The page describes a semi-realistic anime appearance and provides front, side, back and wireframe views.
- The published model is static, not rigged. It is a useful visual reference or a possible non-animated prop/portrait model, not a ready-to-use NPC.
- The page describes the subject as a young woman. For this game's adult cast, only use models whose appearance clearly reads as adult; this specific model is not pre-approved for an adult NPC.
- Verdict: **visual reference only until rigging and adult appearance are independently assessed**.

## Environment sources

### Lau Studio — Medieval Timber Village Buildings with Interiors (free sample)
Source: https://lau-studio.itch.io/medieval-timber-village-buildings-with-interiors-free-sample
- Two walkable buildings: bakery and blacksmith forge. GLB/FBX/OBJ, shared 2K base-color, roughness and normal textures, 1 m units, doors that open, tested for Godot 4.
- Personal and commercial games allowed; do not resell or redistribute standalone assets; no AI training.
- Download is 168 MB. Listing includes a low-poly tag, despite the PBR materials and interior detail.
- Verdict: **inspect only, not approved**. Reject if close-up geometry, silhouette or material quality reads as low-poly. It is not the default building set.

### Vinish.Dev — 14 medieval village models
Source: https://vinish.dev/free-3d-models/medieval-village
- CC BY 4.0, GLB/glTF/OBJ/STL, ZIP reported at 4.5 MB. Models include cottage, half-timbered house, inn, smithy, mill, stable and gatehouse.
- Example triangle counts: inn 19,559; half-timbered house 7,235; smithy 2,053.
- The page provides browser model viewers and separate part nodes on some models.
- Verdict: **not accepted as final environment art by default**. Low triangle counts and visual simplicity may conflict with the target. Inspect individual models; use only as distant silhouettes or small background props if they pass visual review and attribution is included.

### 50 Medieval Props — AgentOnAir
Source: https://agentonair.itch.io/50-medieval-props-free-3d-pack
- CC0, GLB/FBX, embedded PBR, 1K maps, about 5,000 triangles per model.
- Includes home/tavern furniture, weapons, tools, lights and market props.
- Verdict: **candidate for secondary props**, not hero architecture. Inspect texture style and mesh quality before acceptance.

## Explicit exclusions
- Voxel, blocky, chibi, primitive low-poly and flat-shaded assets are not final art.
- Do not use the Quaternius or Avramania low-poly kits as visible final architecture or characters.
- Do not use a static model as an NPC without a real rig, skin weights, compatible skeleton and animation plan.
- Do not use a model marked for a youthful appearance as an adult romance or adult-content character.

## Next acceptance workflow
1. Inspect individual model previews from multiple angles and, where possible, inspect the actual GLB/VRM.
2. Verify exact license at the individual asset level.
3. For character candidates, check adult appearance, topology, facial quality, hair, outfit quality, skeleton, skin weights and expression support.
4. For buildings, check close-up material quality, mesh silhouette, interior walkability, door pivots, collisions and scale.
5. Create one representative street corner and one fully dressed interior using only assets that pass.
6. Only after the resource set is integrated, perform the single consolidated import/build/performance verification phase. Do not run piecemeal builds.

## Current status
This document records researched candidates and explicit rejections. No listed model is claimed to be downloaded, imported, optimized or tested in-game.
