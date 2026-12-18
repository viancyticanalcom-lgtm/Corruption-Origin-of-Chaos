# Asset candidates: reviewed sources

Research snapshot: 2026-12-17. These are candidates, not imported game assets. Each model must still be inspected and its own license checked before inclusion.

## Characters

### Broadside 2037 - free anime characters
- Source: https://broadside2037.com/free-3d-anime-characters
- License: CC0 1.0 for characters explicitly marked Free (CC0). Other characters on the same site are not covered by this permission.
- Reported format: individual free downloads include VRM 0.x; grouped free packs also advertise VRM, GLB, and FBX.
- Reported technical properties: humanoid rig, 17 facial expressions. The pack page describes 67-69 bones and four 1024x1024 textures.
- Animation clips: not included in the free avatar packs reviewed.
- Decision: strong source for candidate anime humanoids and facial-expression tests. Do not assume every character is CC0; inspect the individual badge and bundled README. Check the actual model silhouette, face, clothing, and topology before accepting it as Godseden art.

### Broadside 2037 - soldier pack
- Source: https://broadside2037.com/free-3d-soldier-characters
- License: CC0 1.0.
- Reported pack size: VRM 86.8 MB, GLB 82.1 MB, FBX 55.4 MB.
- Reported geometry: 9,101-10,935 triangles per character, 69 bones, 17 expressions.
- Decision: technically useful for rig and animation pipeline tests, but near-future streetwear is not a final fantasy character set.

### Cyber-Fantasy Avatar Pack #1
- Source: https://sdesharches.itch.io/cyber-fantasy-avatar-pack-1
- License: advertised as CC0.
- Four rigged avatars in VRM and Godot 4 GLB, with 15 facial expressions and SpringBones.
- Reported geometry: 27.6k-38.2k triangles per character, 129-162 bones.
- Decision: useful visual/technical comparison for detailed rigs and accessory physics. Cyber-fantasy styling does not automatically fit Godseden; inspect the files before any adoption.

### Mint anime and chibi collection
- Source: https://mint.gg/free-3d-models/collection/anime-and-chibi-characters
- License: collection page advertises CC0 1.0.
- 132 GLB models; listed geometry range is 18,302-20,000 triangles.
- Decision: inspect individually. Chibi proportions may conflict with the project's mature anime/semi-realistic target, so this is not pre-approved final art.

## Godot VRM import pipeline

### AzPepoze / godot-vrm
- Source: https://github.com/AzPepoze/godot-vrm
- License: MIT, with separate license terms for sample VRM models.
- Stated compatibility: Godot 4.3+.
- Features advertised: VRM import/export, MToon shader, spring-bone physics, wind and environment collision.
- Decision: leading candidate for VRM import and secondary motion. Do not vendor it until the exact release, Godot version, Android GDExtension binaries, and license notices are checked. Sample models are not automatically cleared for reuse.

## Environment and material sources to inspect

### Poly Haven
- Source: https://polyhaven.com/
- License: CC0 for published assets.
- Candidate use: PBR materials, HDRIs, and selected environment models. Record exact asset pages and optimize textures for mobile.

### Stuffin3D nature collection
- Source: https://stuffin3d.com/free-nature-3d-models
- Collection advertises CC0 GLB nature assets.
- Candidate use: foliage, rocks, and terrain dressing. Inspect per-asset polygon count, texture resolution, LOD availability, and actual license metadata before inclusion.

### Enchanted Wilds free forest pack
- Source: https://ritzman99.itch.io/enchanted-wilds-free-forest
- Candidate use: forest-scene study and Godot integration reference.
- Status: license and asset-level redistribution terms must be rechecked before packaging.

## Intake checklist

- [ ] Download source files and inspect their contents.
- [ ] Confirm the exact license inside the download, not only the collection page.
- [ ] Inspect model quality, topology, UVs, textures, skeleton, blendshapes, and scale.
- [ ] Test import and retargeting in the chosen Godot version.
- [ ] Measure Android memory and rendering cost.
- [ ] Record accepted files, source URLs, license notices, and any modifications.
- [ ] Only then copy assets into the game project.

No candidate in this document is represented as already downloaded, imported, or tested.
