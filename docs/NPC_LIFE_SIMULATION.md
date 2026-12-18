# NPC life simulation and animation requirements

Status: gameplay and technical specification. This document extends the existing NPC identity, schedule, home, workplace, relationship, and quest data. It does not claim that the runtime simulation or animation system is implemented.

## Core requirement

NPCs must not behave like static statues waiting for the player. Every named inhabitant should have a believable daily loop, a physical activity, and a reason to be where the player finds them. Important characters receive richer routines and reactions; background inhabitants use cheaper simulation.

## Simulation tiers

### Tier 0: distant / unloaded
- Store schedule phase, current task, destination, relationship/event flags, and time of last simulation.
- Advance schedule state when the region is revisited without simulating every frame.
- Do not leave NPCs frozen at the last visible position or reset their daily life on reload.

### Tier 1: same region, outside interaction range
- Update destination, task, and broad activity at low frequency.
- Move only when the region is active and the NPC is relevant to nearby navigation or visible crowds.
- Use lightweight navigation and animation updates.

### Tier 2: nearby and visible
- Use full navigation, locomotion blend, turning, idle variation, and context animation.
- Avoid abrupt teleporting between schedule locations. Use doors, paths, stairs, work entrances, and believable transitions.
- Keep movement collision-aware and avoid crowd overlap.

### Tier 3: interacting / story-critical
- Full dialogue, gaze, gestures, contextual reactions, quest state, affinity and social-event handling.
- Important NPCs can interrupt or resume tasks naturally after conversation.
- Quest-critical characters must not disappear because of a routine schedule change.

## Activity vocabulary

Activities are data-driven and mapped to compatible animation clips or animation state-machine actions:
- locomotion: walk, jog, carry, climb where supported;
- work: hammer, forge, sweep, sew, write, sort goods, fish, repair nets, load cargo;
- daily life: eat, drink, cook, read, rest, sleep, wash, tend animals, garden;
- social: greet, talk, argue, barter, laugh, sit together, gesture, dance at suitable venues;
- reaction: notice player, turn, approach, step aside, startle, investigate sound, flee or defend when justified.

If a specific animation asset is unavailable, use a compatible authored animation or a restrained procedural pose. Do not leave a character frozen in a permanent T-pose or idle pose. Do not fabricate claims that animation clips already exist.

## Daily schedule model

Each schedule entry should eventually contain:
- time window or day phase;
- destination and optional route;
- activity ID;
- animation/state ID;
- interaction policy (interruptible, busy, private, quest-critical);
- fallback destination and fallback activity;
- optional companions or social group;
- conditions such as weather, weekday, quest state, shop open, or danger.

Existing schedule data that only names a location remains valid as a basic fallback, but it is not sufficient by itself to animate a living town.

## Brackenford example loops

- Blacksmith: opens the forge, prepares the hearth, works at the anvil, quenches or sorts finished goods, eats, closes the workshop, returns home.
- Fishers and netmaker: prepare gear, move to the quay, work by the water, repair nets, sell or unload catch, return home.
- Market factor: opens the hall, checks deliveries, visits stalls, handles disputes, reviews accounts, closes the stall.
- Innkeeper: prepares the common room, serves customers, clears tables, checks rooms, closes and rests.
- Guard: patrols a route, pauses at watch points, changes shifts, responds to disturbances, returns to post.
- Tailor: measures or cuts fabric, sews, displays clothing, speaks with customers, closes the shop.
- Residents: varied errands, meals, visits, work, leisure and rest. Not everyone should follow the same timetable.

These are activity-design examples, not final schedules for every character.

## Crowd and social behaviour

- NPCs should use small authored social routines: conversation pairs, group meals, market browsing, work assistance, greetings and occasional disagreements.
- Social interactions need start, loop and exit states so characters do not remain locked in place.
- The player can observe a conversation without automatically triggering dialogue.
- Relationships influence greetings, willingness to talk, prices, trust and selected ambient events where appropriate.
- Avoid every NPC facing the player or following the player with their eyes constantly.

## Animation and asset standards

- Use rigged adult character models with retargetable skeletons and a shared animation library where practical.
- Validate skeleton compatibility, root motion, foot contact, hand placement, facial expressions, clothing deformation and weapon grip.
- Use varied idle and locomotion cycles. Avoid identical timing and synchronized movement across a crowd.
- NPC clothing, tools and carried objects must match the current activity.
- Performance fallback reduces update frequency and crowd density, not the visual quality of nearby hero NPCs.

## Acceptance criteria for later verification

1. A named NPC changes activity and location across a full in-game day.
2. Leaving and re-entering the district preserves plausible schedule progress.
3. Nearby NPCs visibly perform context-appropriate animations.
4. Conversations and work loops can end and resume cleanly.
5. No routine update overrides active dialogue, combat, or quest-critical states.
6. Low-end mode reduces distant simulation cost without turning nearby NPCs into static mannequins.

No build or runtime test is included in this design update.
