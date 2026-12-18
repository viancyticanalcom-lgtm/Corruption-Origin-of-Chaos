# Brackenford building assembly pass

This commit adds a procedural architectural shell pass for all 12 authored building plots and connects it to the main Brackenford scene.

## What is now assembled by the scene

- Twelve named building roots, placed from the site-plan centers and district elevations.
- Per-building massing follows the existing facade profile identity.
- Stone foundation/plinths, wall planes, entrance opening and door frame.
- Upper-floor window reveals, sills, lintels and jambs.
- Separate pitched roof planes and ridge beams.
- Timber frame trim on non-masonry buildings.
- Identity details for Red Anvil, Lantern House, Market Hall, Harbor Office, Watch House, Shrine, East Gate Stables and Netmaker's Loft.
- Simplified collision envelope and wall collision components.
- Material slots are exposed through the scene assembler so authored materials can be refined centrally.

## Important distinction

These are **procedural architectural shells**, not imported final hero models and not finished art. They replace the empty plots with actual scene geometry so the map can be composed and evaluated. They intentionally preserve the authored plot coordinates and building identities. Imported CC0 models such as Tevy's forge or timber cottage remain candidates for selective replacement/upgrade after download and visual fit review.

No Godot editor, build, runtime, collision test, navigation bake, or Android profiling has been run. All changes remain queued for the agreed consolidated verification stage.

## Asset candidates for selective replacement

- Tevy Blacksmith Forge: CC0 1.0, 9,334 triangles, 1.8 MB, three LODs, but open-fronted and 9.39 × 7.34 m. Use as a Red Anvil workshop/forge candidate only after checking fit against the 13 × 11 m plot and reviewing its style.
- Tevy Timber-Framed House: CC0 1.0, 20,308 triangles, 2.0 MB, three LODs, furnished walk-in ground-floor room, 13.1 × 10.44 m. It is too large for small plots without uniform scaling and may suit a single edge residence only after scale/style review.
- Mint Medieval House: CC0 1.0, 19,014 triangles, 3 MB, static single-mesh GLB. Its delivered bounding box is not real-world scale; it must be uniformly rescaled and cannot provide a walkable interior by itself.

## Next assembly pass

1. Add harbor crane, cargo dressing, boats and net/fish work props.
2. Add district vegetation, rocks, fences, retaining walls and road edge details.
3. Add the first imported hero model that passes scale, style, license and plot-fit checks.
4. Refine the generated architecture to match the intended semi-realistic art direction, then replace selected shells with detailed authored/imported models.
