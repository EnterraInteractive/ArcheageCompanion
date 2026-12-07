# ArcheRage Companion

ArcheRage Companion is a lightweight in-game companion hub for ArcheRage. It brings fishing cues, farming reminders, trade-pack planning, crafting estimates, inventory observations, gear details, market observations, and zone history into one addon window.

**Current addon version:** 1.6.0  
**Game API reference tested against:** ArcheRage 10.0.2.9.UK r650863  
**Runtime:** ArcheRage's Lua addon environment

## Install

1. Download the repository source ZIP, or use the installable ZIP produced by the GitHub Actions packaging workflow when a successful run is available.
2. For the source ZIP, extract `ArcheageCompanion-main` and rename that folder to `ArcheRageCompanion`. The packaged ZIP already uses the correct folder name.
3. Place the `ArcheRageCompanion` folder in the ArcheRage Addons directory alongside your other addons.
4. Keep the folder structure intact. The `toc.g` manifest must remain at the addon folder root, and `art/companion.dds` must remain under `art/`.
5. Restart the game client or reload addons using the method supported by your client.
6. Click the Companion HUD icon to open the window. Drag the icon to reposition it. The ESC menu also provides an entry.

## Features

| Page | What it does |
| --- | --- |
| Overview | Character name, level, class, proficiencies, last recognized labor regeneration notice, and upcoming sheep reminders |
| Gear | Equipped item details, automatic equipment-change and stat-reroll history, gear-score changes, and a persistent manual review checklist |
| Inventory | Main-bag item quantities, comparable snapshot deltas, and category notes |
| Fishing | Sport-fishing action-bar cues, session statistics, and manual catch logging |
| Farming | Correlated sheep-shearing/Wool receipts, average yield per shearing, per-pen estimated reminders, multiple named crop timers, and manual harvest notes |
| Crafting | Recipe discovery, ingredient shortfalls, craftable batch/output counts from complete bag scans, and price/labor estimates |
| Trade Packs | Origin/destination/pack filters, reference payouts, material requirements, per-ingredient shortages, complete-pack capacity from bag stock, and estimated margins |
| Market | Cheapest observed buyouts, readable listing depth, available stock, weighted average unit buyout, recent unit-price trend, stale-quote warnings, custom persistent watch items, and price history |
| Atlas | Recent observed zone history and optional notes |
| Settings | Notifications and compact/full-size window preferences |

## Data accuracy and limitations

Companion distinguishes **Automatic**, **Partial**, and **Manual** data. Each page exposes its source, last update, coverage limits, and manual inputs through **Data details**.

- Market data comes only from readable buyouts in Auction House searches you open. It is not a complete market feed and does not include completed sale prices.
- Trade-pack payouts are reference estimates at 100% demand. Actual payout can differ due to demand, destination, fees, and bonuses. The game demand event does not identify a destination.
- Inventory coverage is limited to the main bag and to slots the client exposes. Warehouse, mail, and other storage are not included.
- Sheep and crop timers are estimates based on configured durations; the addon cannot read authoritative server recovery timestamps.
- Fishing cues indicate action-bar prompts; they do not prove that a catch succeeded. Catch counts are user logged.
- Labor is shown from recognized English system regeneration notices. Use the in-game HUD for the current balance, cap, and separate pools.
- Recipe and profit calculations are estimates. Missing or stale prices can make a result incomplete.

Companion is an observation and planning addon. It does not automate fishing, harvesting, crafting, buying, selling, inventory movement, or equipment changes.

## Performance design

The shared event scheduler coalesces routine work at a 20 Hz cadence. Inventory reads are split into batches of at most 60 slots, and Auction House reads into batches of at most 40 rows. Unchanged inventory snapshots do not trigger repeated recipe discovery. Auction House scans inspect up to 250 rows per search and report the number scanned, unreadable rows, and whether the result set exceeded that cap. These are workload bounds, not a claim of measured FPS improvement; actual performance must be profiled in the game client.

## Saved data

The addon uses the client's addon storage when available. It keeps two alternating saved revisions and loads the newest valid snapshot. If client storage is unavailable, changes remain session-only. Keep a backup of addon data before replacing major versions.

## Development and tests

Run the simulated-client regression suite from the repository root with Lua 5.1:

```sh
lua5.1 tests/run.lua
```

The suite loads the same `toc.g` manifest used by the addon and exercises UI navigation, event handling, storage recovery, farming receipt correlation, inventory snapshots, crafting, trade calculations, bounded inventory/Auction House scans, and equipment progression history. It is a simulation, not a substitute for testing in the live ArcheRage client.

The GitHub Actions workflow runs this suite for pushes and pull requests.

## Technical documentation

- [API evidence and page data coverage](docs/API.md)
- [Generated API catalog](docs/API-CATALOG.md)
- [Version history](CHANGELOG.md)
- [Addon manifest](toc.g)

## Compatibility and redistribution

The documented live API evidence is from ArcheRage 10.0.2.9.UK r650863. Other client builds or server modifications may expose different APIs and event payloads. Verify behavior in-game after client updates.

No license file is currently included. Do not assume this repository grants permission to redistribute or relicense its contents.
