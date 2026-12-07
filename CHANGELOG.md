# ArcheRage Companion 1.6.0

- Support up to 20 simultaneous named crop timers with independent countdowns and ready notifications.
- Restarting a timer with the same crop name updates that timer instead of creating duplicates.
- Persist and validate crop timer names, due times, and ready states across reloads.
- Add regression coverage for multiple timers, independent alerts, and restoration.

# ArcheRage Companion 1.5.1

- Sanitize and deduplicate saved custom watch items and enforce the 50-custom-item limit independently of built-in defaults.
- Update manual-price UI and regression coverage for custom item names and persistence.

# ArcheRage Companion 1.5.0

- Allow players to add, select, and maintain up to 50 custom Auction House watch items.
- Support manual copper prices for custom watch items and restore those prices across client reloads.
- Add regression coverage for custom watchlist and price persistence.

# ArcheRage Companion 1.4.9

- Show up to five recent observed unit prices for the selected Auction House item.
- Warn when the selected buyout observation is more than 24 hours old.
- Add regression coverage for recent price history.

# ArcheRage Companion 1.4.8

- Show each trade-pack ingredient's required quantity, bag stock, and shortfall.
- Calculate the number of complete packs supported by the main bag, withholding the result when inventory coverage is incomplete.
- Add regression coverage for pack readiness and material deficits.

# ArcheRage Companion 1.4.7

- Show per-ingredient bag quantities and missing amounts for discovered game recipes.
- Calculate the maximum complete recipe batches and output quantity supported by a complete main-bag scan; withhold the result when bag coverage is incomplete.
- Add simulated-client regression coverage for crafting stock calculations.

# ArcheRage Companion 1.4.6

- Show average Wool yield per automatically detected shearing to help evaluate livestock production.
- Add regression coverage for the yield calculation.

# ArcheRage Companion 1.4.5

- Aggregate readable Auction House listing counts, available stock, and weighted average unit buyouts alongside the cheapest listing.
- Keep cheapest-buyout history independent from listing-depth statistics.
- Add regression coverage for multiple listings of the same item.

# ArcheRage Companion 1.4.4

- Record equipped item swaps, grade changes, evolving-stat changes, and gear-score changes from the native equipment update event.
- Show the latest equipment progression in the Gear page and retain it across sessions.
- Add simulated-client regression coverage for equipment history.

# ArcheRage Companion 1.4.3

- Report exact Auction House scan coverage, unreadable rows, and result sets truncated by the 250-row workload cap.
- Add regression coverage for Auction House truncation and expose manual workflow execution for the Lua suite.

# ArcheRage Companion 1.4.2

- Coalesce scheduler processing to a 20 Hz cadence instead of walking queues and timers on every rendered frame.
- Split main-bag inventory scans into bounded 60-slot batches and Auction House reads into bounded 40-row batches.
- Coalesce bag changes during a scan, cancel stale inventory and auction work across world transitions, and avoid starting collectors while outside the world.
- Avoid repeating recipe discovery for unchanged inventory snapshots.
- Reduce redundant fishing page refreshes during idle polling and refresh visible source freshness at a bounded interval.
- Add regression coverage for bounded scans and world-transition cancellation.
- Add installation, feature, accuracy, and test documentation plus a Lua 5.1 GitHub Actions workflow.

# ArcheRage Companion 1.4.1

- Listen for labor regeneration notices with a verified message format and show the last reported total with its time. The local API inventory marks the old labor getters restricted.
- Show when ingredient buyouts were last seen on Trade Packs and Market. Keep price-change history separate from repeated observations.
- Show the last Wool receipt and keep a manual catch count independent of fishing cues.

# ArcheRage Companion 1.4.0

- Added a sidebar, clearer page headings and readable status summaries.
- Moved source coverage and manual requirements to a Data details button on each page.
- Added Trade Packs filters for origin, destination and pack name, with clickable route results.
- Show the next estimated sheep reminder on Overview and put automatic shearing records first on Farming.

# ArcheRage Companion 1.3.1

- Added Folio105 pack materials and payout benchmarks for seven destinations.
- Trade prioritizes packs from your zone and estimates material costs from previously observed prices.
- Display native specialty demand as a percentage and keep unscoped demand separate from route references.

# ArcheRage Companion 1.3.0

- Find recipes from observed products and show bag quantities and price estimates automatically.
- Show the current auction listings before optional manual price references.
- Record zone visits and capture specialty sale signals as they appear.
- Read labor pools separately when a verified total is unavailable.
- Extend partial bag scans with observed slots and report collector health.
- Keep equipped item details separate from the compact gear review checklist.

# ArcheRage Companion 1.2.1

- Added a draggable compass icon on the HUD that opens and closes Companion.
- Save the icon position between sessions.

# ArcheRage Companion 1.2.0

- Added a generated ArcheRage API catalog and runtime capability registry.
- Routed game observations through a shared event receiver, scheduler, and record store.
- Added Wool detection from the verified sheep shearing pattern and per-harvest estimated reminders.
- Added character, equipment, labor, proficiency, inventory, crafting, auction, and specialty observations where the client exposes usable data.
- Added shared economy estimates with material requirements, listing history, delivery receipts, and profit rates.
- Added source and last update displays. Preserved manual controls and migrated existing saved values.
- Added two storage revisions and retries to recover from failed writes.

# ArcheRage Companion 1.1.0

- Fixed the fishing update callback and made its polling independent of frame rate.
- Replaced experimental keybinding changes with action-bar cues and session statistics.
- Added in-game editing for timers, trade records, recipe costs, location notes, and market prices.
- Save preferences and tracker records using ArcheRage addon storage.
- Added live countdowns, reminder notifications, a working compact layout, and signed currency formatting.
- Added Lua tests for the manifest, window and tracker interactions, and storage recovery.

# ArcheRage Companion 1.0.0

- Introduced a shared addon hub with eight sections and shared settings.
- Integrated SmartFisherman detection and session statistics.
- Added farming timers, trade log, crafting calculator, gear checklist, atlas notes, inventory notes, and market watchlist.
