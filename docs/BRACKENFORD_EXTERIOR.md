# Brackenford exterior blockout

Status: provisional scene-authoring specification. Coordinates, street alignments and elevations are planning values, not final terrain geometry or canon.

## Spatial concept

Brackenford rises from a western river quay at datum 0 m to a market terrace at roughly 3 m, the craft quarter at 5 m, the shrine court at 7 m and the eastern gate at 9 m. The river passes south of the market before reaching the harbor. This creates a readable vertical sequence: water and cargo below, civic life in the middle, craft and shrine terraces above, then the forest road.

## Circulation

The street graph separates a six-metre main market-to-quay route from the narrower residential lanes. Wagons should reach the market and craft quarter but not the working pier decks. The quay ramp is broad and visibly graded. The shrine approach uses stairs with a parallel walkable ramp. The eastern road gradually climbs toward the gate and continues into Greenveil Forest.

Pedestrian routes must remain clear of stalls, props, NPC work zones and door swings. Busy work areas need a bypass. Dock edges require readable barriers or edge cues; water collision must never begin at an invisible hard line.

## River and harbor

The river is 18–32 m wide through the town reach, flowing east to west. The north bank transitions from retaining wall near the quay to grassy terraces. The south bank is less formal, with gravel, mud, reeds and occasional willow. The harbor has three distinct working landings: cargo, fishing and ferry. Water needs shallow/deep response, directional ripples, soft reflections and subtle foam at masonry.

## Landmark composition

From the harbor, the Lantern House roofline should help identify the town. From the market, the shrine roof should be visible above the upper terrace. The east gate frames the forest route. An upper street should preserve a glimpse of the western water horizon. These are orientation aids, not cinematic set dressing alone.

## Art and performance

The final environment must retain the project's high-quality anime / semi-realistic 3D direction. Use weathered limestone, varied timber, salt-stained plaster, slate, canvas, iron, aged copper and detailed water. Avoid repeated facades and random clutter. Low settings may reduce shadow quality, distant detail, foliage density and resolution, but must not turn the town into crude low-poly geometry.

Use authored LODs, instancing and streamed district groups. Keep the river edge, route geometry and major silhouettes stable across quality settings.

## Data boundary

`data/settlements/brackenford_exterior.json` contains district anchors, street nodes and edges, harbor structures, vertical connections, navigation constraints, sightlines and environment zones. It is a blockout manifest only. No 3D town scene, terrain mesh, water shader, collision scene, navmesh, NPC navigation test or APK is claimed to exist.
