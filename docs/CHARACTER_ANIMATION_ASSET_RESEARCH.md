# Character and animation asset research

Status: researched candidates, not downloaded, imported, or approved for final use. Check licences and inspect actual files before integration.

## Feryn wolf base candidates

### Animal Animator: Northwestern Gray Wolf v6
Source: https://animalanimator.com/free-3d-male-gray-wolf/
- GLB, rigged quadruped, 116 joints, 10 clips at 30 fps: idle, walk, trot, gallop, sniff, sit, lie, howl, snarl, bite.
- About 31,600 fur hair cards, five PBR materials and a 4K alpha-masked fur atlas.
- Download is free for members; attribution to AnimalAnimator.com is required.
- Best current candidate for a first rig/animation inspection because it already has quadruped locomotion and expression support.
- Mobile adaptation required: inspect overdraw from hair cards, downscale the 4K atlas to 1K or 2K where quality permits, create LODs, simplify distant fur and measure draw cost.
- Feryn transformation required: substantially enlarge and reshape anatomy, increase shoulder/chest/neck mass, create a distinct head silhouette, replace coat colour, and add category-specific elemental VFX. Do not ship it as an ordinary grey wolf.
- The source page describes a hybrid AI-assisted and human-crafted workflow. This is not a disqualifier by itself, but record provenance and inspect mesh quality.

### Mint realistic Wolf
Source: https://mint.gg/free-3d-models/wolf
- GLB, 19,494 triangles, 3.1 MB, one mesh, one material, three embedded textures.
- CC0 1.0, commercial use and modification permitted, no attribution required.
- Static mesh only: no skeleton and no animations. It is a visual/base-mesh candidate, not a ready character.
- Delivered bounds are 0.469 × 1.36 × 1.9 m; inspect orientation and proportions before scaling. Do not assume the longest axis is height.
- Lower-risk licensing and smaller texture payload than the Animal Animator candidate, but requires full rigging and animation work.
- Same Feryn transformation is mandatory: scale and remodel, recolour coat, create distinct elemental presentation and mobile LODs.

### Rejected as final Feryn art
- Sketchfab WildMesh demo wolf: free preview is non-commercial; full animation pack is paid. Not suitable for the no-cost commercial game pipeline.
- Sketchfab low-poly wolf and VoxiGen voxel dire wolf: visual style conflicts with Godseden's approved art direction.

## Humanoid NPC animation base

### KinemIQ Free Game Animations
Source: https://github.com/Kinemiq/free-game-animations
- 35 CC0 humanoid clips, FBX and GLB, one 66-bone skeleton, 30 fps.
- Includes idle, walk, run, sprint, crouch, jumps, roll, punches, hit reactions, death, get-up, sit/stand, dance, climb, pick-up and sword actions.
- Suitable as a starter locomotion and general interaction library, subject to retargeting and actual preview.
- The wider 460-clip library contains mixed CC0 and attribution licences. Check each clip's embedded source/licence before use.
- The 35-clip CC0 set does not by itself solve NPC work loops such as smithing, sewing, fishing, cooking, carrying cargo, sweeping, serving, or detailed conversations. Those need additional compatible clips or authored animation.

## Integration priorities

1. Obtain and inspect the Animal Animator wolf file first; verify member download, source licence details and whether its fur/material setup can be optimized.
2. Keep Mint Wolf as the CC0 fallback if the rigged wolf is inaccessible or too expensive in rendering cost.
3. Use KinemIQ's 35 CC0 clips as a humanoid baseline, not as a complete living-town solution.
4. Build activity-specific NPC animation coverage and state transitions before populating a crowded town.
5. Do not claim any candidate is imported, rigged, retargeted, or running in Godot until the actual file is in the repository and verified.
