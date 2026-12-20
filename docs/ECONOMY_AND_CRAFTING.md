# Economy, currency and crafting rules

Status: approved design foundation; runtime integration is still pending.

## 1. Pilo currency

The ordinary currency is the Pilo. All denominations use a base-10 conversion so prices and rewards can be calculated consistently.

| Denomination | Copper value |
|---|---:|
| Copper Pilo | 1 |
| Bronze Pilo | 10 |
| Silver Pilo | 100 |
| Gold Pilo | 1,000 |

One bronze equals ten copper; one silver equals ten bronze; one gold equals ten silver. Prices are stored internally as integer copper-value units. The player-facing wallet may display a compact denomination breakdown. No floating-point currency values.

The exchange relationship is fixed. Merchants may charge transaction fees only where a specific service or regional rule justifies them; they do not arbitrarily change the metal conversion.

## 2. Chaos gems

Chaos gems are a separate high-value magical commodity, not a fifth Pilo denomination. They can be accepted for exceptional artifacts, devices and other costly or powerful goods, and consumed as materials for weapon and armor enchantments.

Do not define a fixed gem-to-Pilo exchange rate. Value depends on grade, purity, size, condition, demand and the item or service being traded. Keep gem inventory and gem consumption explicit so the player can choose between selling and enchanting.

The exact origin, grades and deeper metaphysics of Chaos gems remain open for future lore design. Do not assume every gem is a fragment of Chaos or invent a connection beyond the approved name and uses.

## 3. Metal progression

Material importance for arms and armor is ordered:
1. Basic ores and metals: common equipment, tools and early crafting.
2. Mithril: higher-tier metal, above basic materials.
3. Orichalcum: above mithril, reserved for exceptional equipment and advanced crafting.

Material properties should eventually affect weight, durability, defense, handling, magical compatibility and crafting requirements. These properties need balancing and are not yet numerical canon. Do not make higher-tier metals merely cosmetic recolors.

## 4. Connected regional economy

Use one shared economy model across loot, inventory, shops, crafting, quests, gathering, fishing, farming and settlement trade. A harvested or hunted resource must be the same item definition when stored, cooked, crafted or sold.

- Hunters supply meat, hides and creature materials.
- Fishers supply freshwater and coastal food ingredients.
- Farmers supply crops and animal products.
- Herbalists and gatherers supply region-specific alchemy ingredients.
- Miners supply basic metals, mithril and orichalcum where their deposits exist.
- Artisans transform materials into useful goods.
- Merchants buy and sell according to their profession, stock and available capital.

Regional prices may respond to local supply, demand, route disruption and scarcity. Keep changes bounded and understandable; avoid opaque price swings. Merchants have finite capital and profession-specific stock. Do not create an infinite-money sell loop. The player should always be able to understand why a price differs.

## 5. Gathering and food

Resources are distributed by habitat, not placed all in one region. Ordinary animals may occur in multiple suitable zones, with higher populations in their natural habitats. Evolved variants and bosses are rarer and yield stronger rewards. Corrupted monsters occupy appropriate corruption-affected areas.

Rivers and suitable waters support fishing. Food restores health, mana or both according to its ingredients and preparation. Different recipes may provide temporary benefits, but ordinary food is not automatically equivalent to a potion.

## 6. Player homestead

The player's home is a safe area that can grow from a small property into a villa. It supports construction, crop cultivation and animal husbandry. Farm outputs feed the same inventory, cooking, crafting and trade systems as resources found in the wild. The homestead is a persistent safe refuge, not a random enemy-spawn zone.

## 7. City teleportation

Major cities contain teleport portals. A destination is selectable only after the player has personally visited it. Visiting unlocks that destination for later travel. Unknown destinations remain unavailable. Teleportation is a convenience layer and must not bypass first-time exploration or discovery.

## 8. Implementation order

1. Define canonical item IDs, material tiers and Pilo integer values.
2. Connect wallet, loot and inventory to the same item/currency data.
3. Connect merchant stock and finite capital.
4. Connect gathering, hunting, fishing, farming and cooking outputs.
5. Connect recipes, crafting and enchantment costs.
6. Add regional supply/demand modifiers with clear limits.
7. Add homestead production and discovered-city portal unlocks.

This document records design rules. It does not claim these systems are implemented, playable or tested yet.
