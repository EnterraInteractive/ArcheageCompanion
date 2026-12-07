# ArcheRage API discovery

[API-CATALOG.md](API-CATALOG.md) inventories the local ArcheRage game API dump, widget API dump, and addon type and event definitions. Rebuild it from the Addon workspace with the command below.

```text
python -B ArcheRageCompanion/tools/build_api_catalog.py
```

The catalog separates signatures marked allowed by the local dump from entries of restricted or unspecified availability. Names and signatures describe the reference, while working neighboring addons and live captures provide stronger evidence about payloads. The local ArcheRage client observed during testing reports build 10.0.2.9.UK r650863. The registry only calls named observation methods through normal addon imports.

[The runtime capability registry](../modules/capabilities.lua) maps each page to data providers, and providers to known methods and declared events. It tracks calls that succeeded and reads that returned usable data. The event engine separately records which handlers registered and which events arrived. A successful import or registration alone never marks data as automatic.

| Page | Runtime source | Evidence and scope | Manual input |
| --- | --- | --- | --- |
| Overview | X2Unit player data, X2Ability proficiency, and recognized labor notices | Player name is used in [Combat Closet](../../combatcloset/combatcloset.lua). Player templates follow [Auto Roles](../../autoroleset/main.lua), with the class localized as in [Class Tracker](../../classtracker/classtracker.lua). Proficiency values follow [OmniCraft](../../omnicraft/omnicraft.lua). Overview shows the timestamp of the last usable labor report. | Check the game HUD for current labor. |
| Gear | X2Equipment.GetEquippedItemTooltipInfo and UNIT_EQUIPMENT_CHANGED | The slot IDs, names, grades, and evolving modifiers follow [Combat Closet](../../combatcloset/combatcloset.lua). Complete snapshots are compared to detect equipped item swaps, grade changes, and modifier changes; gear-score changes are retained with the event. | Mark gear reviews. |
| Inventory | X2Bag.GetBagItemInfo and bag events | Bag ID 0 is used in [Bag Slot Count](../../bagslotcount/bagslotcount.lua). Stack fields follow [OmniCraft](../../omnicraft/omnicraft.lua). When size is unavailable, the read starts with 150 slots and is marked partial. Observed bag slots can extend that range. A delta compares snapshots with the same coverage. | Add category reminders. |
| Fishing | Target changes, buff events, and X2Unit reads | Buff IDs and the Mirage slot offset come from Companion's original mapping. Cue sequences and their duration are recorded. Catch, weight, and sale outcomes require a verified source. | Use the cue to fish yourself and log catches manually. |
| Farming | Player cast, proficiency, and bag receipts | A live shearing capture established the signal order and verified Wool type 8053 in the bag API. Each qualifying shearing starts a configured estimate. Crop planting and server recovery timestamps were unavailable in the capture. Companion therefore supports up to 20 independently named user-started crop timers, persisted across sessions, but these remain estimates rather than server-authoritative timers. | Set reminder durations and start crop reminders as needed. |
| Crafting | X2Craft.GetCraftTypeByItemType, recipe getters, and craft events | Auto lookup uses products seen in bags or auction results. The recipe fields follow [OmniCraft](../../omnicraft/omnicraft.lua). Craft events alone establish neither success nor consumption. | Optional craft ID, price, time, and cost estimates. |
| Market | AUCTION_ITEM_SEARCHED and X2Auction.GetSearchedItemCount/GetSearchedItemInfo | Observes buyouts from results opened by the player, using fields present in [OmniCraft](../../omnicraft/omnicraft.lua). Each search reads at most 250 rows in 40-row chunks. The Market page reports rows scanned, unreadable rows, and when the cap truncates a larger result set. It aggregates readable listing count, available units and weighted average unit buyout while keeping the cheapest unit buyout as the price-history observation. Up to five recent unit-price observations are displayed, with a stale-quote warning after 24 hours. A repeat observation updates when the quote was last seen. Price history retains up to 30 observations per item. | Enter price references where needed. |
| Trade | Folio105 reference tables and specialty events | [Folio105](../../Folio105/Folio105.lua) uses the received ratio as a percentage. The event reader sees pack and percentage without a destination. The planner uses Folio105 reference payouts, observed material prices and readable bag counts. Sale events alone do not give a payout. | Optional manual delivery log. |
| Atlas | X2Unit.GetCurrentZoneGroup, zone events, and X2Store.GetProductionZoneGroups | Reads the zone group and uses the same names as [Folio105](../../Folio105/Folio105.lua) when available. | Optional location notes. |
| Settings | ADDON.LoadData and SaveData | Native storage usage is evidenced in [Folio105](../../Folio105/Folio105.lua). Companion keeps two revisions and can open the latest valid one. | Select display and notification preferences. |

Automatic means the game returned a usable snapshot for that scope. Partial means some data was read or a previously saved game snapshot is displayed. Manual means the page is using your entries and controls. The footer shows the status and last successful update. Data details shows the source, coverage limits and manual inputs.

The shared event receiver coalesces burst notifications for snapshots. It retains distinct gameplay events when their payload establishes separate actions. Low frequency reads are used when a relevant listener cannot register. A one second reminder clock only reads Companion's saved deadlines.

The allowlist contains observation methods and local chat notifications. The addon saves its own records. Players carry out fishing, harvesting, crafting, purchases, inventory movement, and equipment changes through the game's controls.

## Labor regeneration notices

The API catalog lists the X2Player labor getters as restricted. Companion subscribes to CHAT_MESSAGE and checks the CHAT_SYSTEM channel for the English regeneration notice seen on the game HUD. The handlers in [GuildConnect](../../GuildConnect/guildconnect.lua) and [Bag Slot Count](../../bagslotcount/bagslotcount.lua) establish the incoming chat arguments.

The parser accepts a senderless notice of the form `Gained 40 Labor Point(s). (Total LP: 5,645)`, with the gain and total stored separately. Simulated replay covers exact text, formatted numbers, duplicate messages and ordinary player chat. The last reported balance stays labeled with its observation time. Current spending, the labor cap and individual pools are available in the in-game HUD.

In the live r650863 NA check of Companion 1.4.1, game chat showed an expenditure of 15 labor and a regeneration gain of 40. The HUD and the regeneration notice agreed on a total of 5,641. Overview still showed that it was waiting for a labor notice. Use the game HUD for the current balance on this client.

## Sheep pen capture in r650863

Three complete shearing transactions were captured. Each followed a separate feeding cast. Feeding had no matching Wool receipt. Shearing emitted SPELLCAST_SUCCEEDED with unit player, ACTABILITY_EXPERT_CHANGED with group 5, ADDED_ITEM with quantity and field value 9, and BAG_UPDATE with bag field 1 and changed slots. The matching receipt quantities for the first three shearings were 151, 151, and 149. The final bag sample after the four pens contained 601 Wool of item type 8053. That client item ID takes precedence over item IDs listed by external references.

GetBagNumSlots and CountBagItemByItemType were unavailable in the capture. The addon's shared scan uses the readable itemType and stack fields from GetBagItemInfo. The Farming adapter requires matching native signals and a positive Wool delta between comparable bag reads. The Farming page reports cumulative and average yield from matched harvests. A plain bag increase does not count as shearing. The signal set can miss a harvest if an event is suppressed or the Wool is outside the scanned range. Timer deadlines are calculated from the user-selected duration.

The live 1.4.1 check recorded three shearings, 451 total Wool and 148 Wool from the last shearing. Applying ten Livestock Supplements to another pen left both the shearing count and the estimated reminder count at three.


## Folio105 trade reference

[Prices.lua](../../Folio105/Prices.lua) lists observed payouts divided by their recorded demand percentages. The build script converts positive entries to copper at 100% demand by multiplying by 100 and rounding down. The seven destination IDs come from Folio105's payout lookup. Origin labels are matched from its zone selectors and pack names. [Packsresources.lua](../../Folio105/Packsresources.lua) provides ingredient counts, including its shared fertilizer recipe. The catalog has 679 usable payouts across 272 packs and 131 material lists. Three zero payout placeholders were excluded.

Trade Packs follows the current game zone by default. You can choose an origin, destination or pack name, then open a route. The results rank packs with complete material estimates first within the preferred origin. Materials are priced using Companion's recorded auction buyouts or saved manual references. The displayed margin is the 100% reference payout minus fully priced materials. Delivery fees, current freshness, and Commerce bonuses can change a real payout. Anonymous game demand is displayed separately from the destination estimate.

Rebuild the catalog from the Addon workspace with the command below.

```text
python -B ArcheRageCompanion/tools/build_trade_catalog.py
```
