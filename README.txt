ARCHERAGE COMPANION 1.6.0
=========================

Click the Companion button on the left side of your HUD to open or
close it. Drag the button to place it where you want. The addon
saves its position through the client's addon storage when available.
The ESC menu also opens Companion. Restart after replacing files.

Use the sidebar to switch pages. The bottom of each page shows its
Automatic, Partial or Manual status, data source and last update.
Open Data details for the full source, coverage limits and manual options.

- Overview reads the current character, level, class and proficiency.
  It shows the next estimated sheep reminder and the last labor total
  from an English regeneration notice when the game delivers it to the
  addon. The game HUD shows your current total.
- Gear shows equipped items and their reported stats. It records equipment
  swaps, grade changes, stat rerolls and gear-score changes automatically.
  The manual review checklist stays available beneath the live item details.
- Inventory reads quantities from the main bag and records changes
  between comparable snapshots. Bag events can extend a partial scan.
  Add Note keeps optional category reminders.
- Fishing shows sport fishing action-bar cues. Log a catch and Undo one
  catch let you keep your own count.
- Farming records Wool and starts a reminder when a successful
  player cast, proficiency change, and bag acquisition match the
  shearing pattern verified on ArcheRage. Each detected shearing has
  its own reminder based on the saved sheep timer duration. The page
  shows your latest Wool receipt. Recovery times are estimates.
  Run up to 20 named crop timers at once with separate ready alerts.
- Crafting looks up recipes for items it sees in your bag or auction
  results and compares recipe ingredients with the readable bag quantities.
  It estimates net and profit per labor when it has reference prices.
  Enter an estimate opens the optional form for costs and time.
- Trade Packs starts with your current zone when available. Choose
  a different starting zone or destination, or search by pack name.
  Click a result for its estimated payout at 100% demand, materials,
  per-material shortfalls, and the number of complete packs supported
  by your current bag stock when coverage is complete. Auction quotes
  show when they were seen. The margin appears when prices are available.
  The game reports demand by pack and omits the destination. Log a delivery
  keeps your actual profit and trip time.
- Market shows the cheapest readable buyout, total readable listing depth,
  available units and weighted average unit buyout from your latest Auction
  House results. It compares cheapest buyouts with previous observations,
  shows up to five recent unit prices, and warns when an observation is
  more than 24 hours old. The page reports scanned rows, unreadable rows,
  and when a result set exceeds the 250-row scan cap.
  Add / Select Item lets you maintain a persistent custom watchlist.
  Manual prices for custom items survive reloads.
- Atlas records recent zones automatically. Personal notes are optional.
- Settings controls the display and local notifications.

Observed buyouts are asking prices. Per-unit quotes and production
calculations are estimates. Profit rates require labor or time inputs.

The game stores Companion's records when its addon storage is
available. The addon uses two revisions and loads the latest valid
one. It reads existing 1.1.0 records on the first updated load.

See docs/API.md and docs/API-CATALOG.md for the capability inventory.

PERFORMANCE
-----------
Routine scheduler work is coalesced to 20 Hz. Main-bag inventory reads are
limited to 60 slots per scheduler turn; Auction House reads are limited to
40 rows, up to 250 per search. The Market page reports scan coverage and truncation.
Scans are canceled across world transitions and stale inventory
snapshots do not trigger repeated recipe discovery.

TESTING
-------
Run 'lua tests/run.lua' from the ArcheRageCompanion folder with Lua 5.1.
This suite loads the same manifest using a simulated client. It
checks menu actions, events, calculations, and storage recovery.

In the game, open Companion from the HUD icon and check the version in Settings. Open your
bag, change an equipped item normally if desired, and search for a
watch item at the Auction House. The corresponding pages update if
the client exposes usable data. Settings shows live source and collector
error counts. Confirm a saved manual edit survives a client restart.
After a labor regeneration notice, compare Overview with the balance
in that notice. On the next shearing, check the Wool received and
estimated reminder count.
