# Asset intake and visual-quality policy

## Hard gates

An asset is not accepted into a distributable build until all of these are recorded:

- Exact source URL and creator.
- Exact license for that asset or pack, including attribution requirements.
- Permission for modification and redistribution inside a game.
- Original file format and size.
- Skeleton/rig, animation, texture, and material details where applicable.
- Import result and any conversion performed.
- Target platform and optimization notes.

A pack page saying "free" is not a license. A collection's general terms do not automatically cover every contributor upload.

## Visual bar

Final characters must have readable anatomy, expressive faces, mature adult proportions, coherent hands and feet, clean silhouettes, and detailed materials. Final clothing and armor need real geometry, believable layering, and race/body compatibility.

Final environments need depth, coherent architecture, material variation, meaningful interiors, terrain silhouettes, and lighting. Repeated flat ground tiles, primitive buildings, and blocky placeholder kits are not final art.

Low-poly assets may be used only for isolated technical tests or invisible prototyping, never presented as the game's finished visual direction.

## Preferred formats

- Characters: VRM, GLB/glTF, or FBX with a documented humanoid rig.
- Static environment assets: GLB/glTF or FBX with PBR textures.
- Textures: PNG, JPEG, or WebP source; optimize and convert for runtime as needed.
- Animations: FBX or glTF with known source skeleton and retargeting terms.

## Initial research candidates (not yet integrated)

- Broadside2037 anime character collection: inspect each model and confirm the individual license before use.
- Poly Haven: CC0 materials, HDRIs, and models; still record exact asset pages.
- Stuffin3D nature collection: verify each asset's CC0 status and inspect geometry/texture size.
- Free character/animation packs: verify license and skeleton compatibility individually.
- Godot VRM importer: evaluate plugin maintenance, supported Godot version, and import correctness before committing it as a dependency.

## Rejection criteria

Reject assets with unclear ownership, missing redistribution rights, incompatible rigs that cannot be economically retargeted, broken topology, obvious clipping, low-quality facial geometry, or a style that conflicts with the established art direction.
