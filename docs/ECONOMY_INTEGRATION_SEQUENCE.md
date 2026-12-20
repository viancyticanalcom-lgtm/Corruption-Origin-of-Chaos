# Economy integration sequence

This is the implementation dependency order for the approved Godseden economy.

1. **Currency core:** store all Pilo balances as integer copper-value units; format denominations only for display.
2. **Item identity:** assign stable IDs to ores, ingots, creature drops, fish, herbs, crops, animal products, recipes and crafted equipment.
3. **Inventory and rewards:** loot, quest rewards, gathering and purchases all update the same inventory and wallet services.
4. **Merchants:** finite capital, profession-specific stock, regional demand and clear price explanations.
5. **Production:** fishing, cooking, gathering, farming, animal husbandry and crafting consume/produce shared item IDs.
6. **Enchanting:** Chaos gems are explicitly consumed as materials; no fixed exchange rate to Pilo.
7. **Regional economy:** bounded supply/demand adjustments based on actual local stock and trade conditions.
8. **Homestead:** safe persistent player property with expandable cultivation and livestock.
9. **Teleport discovery:** major-city portals unlock only destinations visited by the player.

## Guardrails

- No separate duplicate item definitions between loot, shops and crafting.
- No floating-point wallet balances.
- No infinite merchant capital.
- No automatic Chaos-gem-to-Pilo conversion.
- Mithril ranks above basic metals; orichalcum ranks above mithril.
- No portal travel to an undiscovered destination.
- No claim of implementation until the relevant runtime systems exist and are verified.
