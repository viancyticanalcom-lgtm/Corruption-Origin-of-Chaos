# Brackenford architecture and facade system

Status: provisional production guide. It refines the twelve building plots without changing Godseden canon.

## Architectural identity

Brackenford is a working river port, not a theme-park medieval village. Its buildings share a believable construction language—stone footings, timber framing, lime plaster, weathered slate or shingles—but each has a distinct massing, roofline, opening rhythm and working purpose.

The full per-building facade grammar is in `data/settlements/brackenford_facades.json`. It defines each building's identity, massing, signature details, materials and functional constraints.

## Visual quality rules

- Model windows, doors, balcony rails, roof edges and chimneys with real depth.
- Use material response and localized wear rather than flat color blocks.
- Keep rooflines, timber patterns and window spacing unique to each building.
- Use believable scale and structural logic. A forge chimney must connect to the forge; a stable needs working doors and turning clearance.
- Do not promote primitive blockout meshes, low-poly kits or repeated prefab facades to final art.
- Any free asset must pass both a license review and a close-up visual inspection before inclusion.

## Modular construction

Reusable parts are limited to construction grammar: wall bays, stone bases, timber frames, openings, roof forms and trim. Reuse is allowed, but facade composition must be authored per building. The market hall, Lantern House and shrine are landmark assets and receive bespoke silhouettes.

## Mobile performance

The guide sets provisional LOD and visibility targets, not measured results. Preserve the defining geometry and reduce distant detail, shadows, resolution and effects first. Textures and district dressing should stream by proximity.

## Boundary

This is an architecture authoring specification. No building meshes, textures, scenes or device performance results are included yet.
