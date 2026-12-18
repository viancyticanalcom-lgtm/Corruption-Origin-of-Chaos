# Technical architecture

## Target

An original third-person 3D RPG for Android, with a scalable anime / semi-realistic art direction. The initial device class is low-to-mid Android hardware. A low setting may reduce resolution, shadow distance, foliage density, effects, and view distance; it must not replace detailed character and environment assets with crude shapes.

## Engine and renderer

- Godot 4 is the current engine direction.
- Start with the Compatibility renderer (OpenGL) as the broad-compatibility candidate.
- Keep renderer-specific features behind small interfaces so a Vulkan Mobile renderer can be evaluated on capable devices later.
- No performance guarantee is made until an actual Android build is profiled on target hardware.

## World structure

- Divide Godseden into authored regions with explicit metadata and neighbour links.
- Load only the active region and a controlled set of adjacent streaming cells.
- Keep persistent world state separate from transient scene nodes.
- Use region transitions as memory and performance boundaries.
- Do not create one giant always-loaded scene.

## Runtime layers

1. **Core state:** story flags, current region, global progression, settings.
2. **World:** region definitions, streaming coordinator, spawn registries, time/weather interfaces.
3. **Characters:** reusable profiles, appearance data, race identifiers, equipment slots, animation profile references.
4. **Gameplay:** interaction, combat, quests, inventory, flexible skill acquisition and assignment.
5. **Social:** relationship state and NPC schedules; local deterministic logic, no paid cloud AI dependency.
6. **Persistence:** versioned local save data with validation and migration hooks.
7. **Presentation:** third-person camera, touch controls, animation, materials, lighting, and adaptive quality.

## Character pipeline

- Prefer rigged VRM/GLB/FBX sources only after checking topology, skeleton, facial blendshapes, texture quality, and license.
- Normalize skeleton and scale conventions through import profiles.
- Keep race/body/face/hair/outfit data modular.
- Separate innate abilities from acquired skills.
- Equipment visuals are layered data, not hard-coded to one character class.
- Cloth, hair, tails, capes, and accessories may use secondary motion only where performance permits.
- Do not assume that every humanoid rig or animation is compatible; retarget and inspect each one.

## Gameplay principles

- Third-person movement and camera, not visual-novel navigation.
- Touch controls are a first-class interface.
- No fixed class lock; skills can be acquired and shared according to gameplay rules.
- NPC memory must be local, bounded, and deterministic at first.
- Story paths and optional secrets remain separate from the basic exploration loop.
- Main quest is not forced at the opening.

## Low-end performance policy

- Profile actual draw calls, triangle counts, texture memory, animation cost, physics cost, and scene memory.
- Use LODs, occlusion, instancing, baked lighting where appropriate, and streaming.
- Scale render resolution, shadow quality, foliage density, and effects before degrading model silhouettes or replacing assets.
- Avoid expensive real-time cloth simulation on every character.
- Keep NPC simulation distance-based: full behaviour nearby, simplified schedules farther away, dormant state outside the active region.
- A target of approximately 30 FPS is an objective, not a measured result.

## Build and verification discipline

- Do not trigger build/test/publish workflows while the requested resource set and core corrections are still being integrated.
- Once integration is complete, run one consolidated verification phase: parse/import, automated checks, Android export, install/startup, and profiling on representative hardware.
- Record failures honestly. Never describe a source scaffold as a playable game or verified APK.
