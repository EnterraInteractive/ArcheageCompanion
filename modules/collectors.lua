local Collectors = { periodic = {} }
RAC.Collectors = Collectors

local read = RAC.Capabilities
local events = RAC.Events
local records = RAC.Records
local MAX_STACK = RAC.MAX_COUNT
local equippedSlots = { 1, 3, 4, 8, 6, 9, 5, 7, 15, 2, 10, 11, 12, 13, 16, 17, 18, 19, 28 }

local function itemType(info)
    return RAC.ReadInteger(info.itemType or info.item_type, 1, RAC.MAX_COUNT)
end

local function quantity(info)
    return RAC.ReadInteger(info.stackCount or info.stack or info.count or info.itemCount or info.amount, 1, MAX_STACK)
end

local function abilityTemplate()
    local ok, templates = read:Read("UNIT", "GetTargetAbilityTemplates", "player")
    if not ok or type(templates) ~= "table" then
        return
    end
    local indices = {}
    for index = 1, 3 do
        local entry = templates[index]
        local id = type(entry) == "table" and RAC.ReadInteger(entry.index, 1, 1000)
        if not id then
            return
        end
        indices[index] = id
    end
    table.sort(indices)
    if indices[1] ~= 30 and indices[2] ~= 30 and indices[3] ~= 30 then
        return indices
    end
end

local function character()
    local named, name = read:Read("UNIT", "UnitName", "player")
    name = named and RAC.CleanText(name, 72)
    if not name then
        return
    end
    local leveled, level = read:Read("UNIT", "UnitLevel", "player")
    level = leveled and RAC.ReadInteger(level, 1, 10000) or nil
    local classified, class = read:Read("UNIT", "UnitClass", "player")
    class = classified and RAC.CleanText(class, 72) or nil
    local template = abilityTemplate()
    local classFromTemplate = false
    if not class and template and COMBINED_ABILITY_NAME_TEXT ~= nil then
        local key = string.format("name_%d_%d_%d", template[1], template[2], template[3])
        local localized, nameText = read:Read("LOCALE", "LocalizeUiText", COMBINED_ABILITY_NAME_TEXT, key, "")
        class = localized and nameText ~= key and RAC.CleanText(nameText, 72) or nil
        classFromTemplate = class ~= nil
    end
    records:Put("character", "X2Unit player snapshot",
        { name = name, level = level, class = class, classFromTemplate = classFromTemplate, template = template },
        not (level and class))
end

-- Incoming chat uses CHAT_* channel IDs. CMF_* values are display filters.
local function readLaborNumber(text, minimum)
    local digits, commas = text:gsub(",", "")
    if commas > 0 then
        local grouped = digits:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        if grouped ~= text then return end
    end
    return RAC.ReadInteger(digits, minimum, 10000000)
end

local lastLaborNotice
local function laborNotice(_, channel, _, sender, message, info)
    if CHAT_SYSTEM == nil or channel ~= CHAT_SYSTEM or (sender and sender ~= "")
        or (type(info) == "table" and info.isUserChat) or type(message) ~= "string" or #message > 160 then
        return
    end
    local plain = message:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    local gain, total = plain:match("^%s*Gained ([%d,]+) Labor Point%(s%). %(Total LP: ([%d,]+)%)%s*$")
    if not gain then return end
    gain, total = readLaborNumber(gain, 1), readLaborNumber(total, 0)
    if not gain or not total then return end
    if lastLaborNotice and lastLaborNotice.gained == gain and lastLaborNotice.total == total
        and events.now - lastLaborNotice.ms < 1000 then return end

    lastLaborNotice = { gained = gain, total = total, ms = events.now }
    local source = "Game labor regeneration notice"
    records:Log("labor", source, { gained = gain, total = total }, 100)
    records:Put("labor", source, { gained = gain, total = total, reportedAt = os.time() }, true)
end

local function proficiency()
    local ok, rows = read:Read("ABILITY", "GetAllMyActabilityInfos")
    if not ok or type(rows) ~= "table" then
        return
    end
    local values = {}
    for _, row in pairs(rows) do
        if type(row) == "table" then
            local name = RAC.CleanText(row.name, 72)
            local points = RAC.ReadInteger(row.point or row.points, 0, RAC.MAX_COUNT)
            if name and points then
                values[name] = {
                    points = points,
                    modifier = RAC.ReadInteger(row.modifyPoint, -RAC.MAX_COUNT, RAC.MAX_COUNT),
                    id = RAC.ReadInteger(row.type, 0, RAC.MAX_COUNT)
                }
            end
        end
    end
    if next(values) then
        records:Put("proficiency", "X2Ability proficiency view", { values = values }, true)
    end
end

local function gear()
    local items = {}
    local partial = false
    local count = 0
    for _, slot in ipairs(equippedSlots) do
        local ok, info = read:Read("EQUIPMENT", "GetEquippedItemTooltipInfo", slot, true)
        if not ok then
            return
        end
        if type(info) == "table" then
            local name = RAC.CleanText(info.name, 112)
            if name then
                count = count + 1
                local id = itemType(info)
                if not id then
                    local gotType, typeValue = read:Read("EQUIPMENT", "GetEquippedItemType", slot)
                    id = gotType and RAC.ReadInteger(typeValue, 1, RAC.MAX_COUNT) or nil
                end
                local modifiers = {}
                local evolving = type(info.evolvingInfo) == "table" and info.evolvingInfo.modifier
                if type(evolving) == "table" then
                    for _, modifier in ipairs(evolving) do
                        local stat = type(modifier) == "table" and RAC.CleanText(modifier.name, 72)
                        local value = stat and tonumber(modifier.value)
                        if value and value > -1e9 and value < 1e9 then
                            modifiers[stat] = value
                        end
                    end
                end
                items[tostring(slot)] = {
                    name = name, itemType = id, grade = RAC.ReadInteger(info.itemGrade, 0, 255),
                    modifiers = modifiers
                }
            else
                partial = true
            end
        end
    end
    local scored, score = read:Read("UNIT", "UnitGearScore", "player", true)
    local previous = records:Get("gear").items
    if type(previous) == "table" and not partial then
        local changes = {}
        for _, slot in ipairs(equippedSlots) do
            local key = tostring(slot)
            local before, after = previous[key], items[key]
            local beforeName = type(before) == "table" and before.name or nil
            local afterName = type(after) == "table" and after.name or nil
            local beforeId = type(before) == "table" and before.itemType or nil
            local afterId = type(after) == "table" and after.itemType or nil
            local beforeGrade = type(before) == "table" and before.grade or nil
            local afterGrade = type(after) == "table" and after.grade or nil
            local beforeStats = type(before) == "table" and type(before.modifiers) == "table" and before.modifiers or {}
            local afterStats = type(after) == "table" and type(after.modifiers) == "table" and after.modifiers or {}
            local statsChanged = false
            for stat, value in pairs(beforeStats) do
                if afterStats[stat] ~= value then statsChanged = true; break end
            end
            if not statsChanged then
                for stat, value in pairs(afterStats) do
                    if beforeStats[stat] ~= value then statsChanged = true; break end
                end
            end
            if beforeName ~= afterName or beforeId ~= afterId or beforeGrade ~= afterGrade or statsChanged then
                changes[#changes + 1] = {
                    slot = slot, from = beforeName or "Empty", to = afterName or "Empty",
                    fromGrade = beforeGrade, toGrade = afterGrade,
                    statsChanged = statsChanged
                }
            end
        end
        if #changes > 0 then
            records:Log("gearChanges", "Equipped item comparison", {
                changes = changes,
                oldScore = RAC.ReadInteger(records:Get("gear").score, 0, RAC.MAX_COUNT),
                newScore = scored and RAC.ReadInteger(score, 0, RAC.MAX_COUNT) or nil
            }, 40)
        end
    end
    records:Put("gear", "X2Equipment equipped tooltips", {
        items = items, count = count, score = scored and RAC.ReadInteger(score, 0, RAC.MAX_COUNT) or nil
    }, partial)
end

local startingScope = RAC.ReadInteger(records:Get("inventory").scannedSlots, 150, 3000)
local observedSlots = startingScope or 150

events:Listen("bagCoverage", { "BAG_UPDATE" }, function(_, container, slot)
    slot = RAC.ReadInteger(slot, 1, 3000)
    if tonumber(container) == 1 and slot then
        observedSlots = math.max(observedSlots, slot)
    end
end)

local worldActive = true
local bagScanActive = false
local bagScanGeneration = 0
local bagScanRequested = false
local function scanBags(complete)
    bagScanGeneration = bagScanGeneration + 1
    local generation = bagScanGeneration
    local ok, size = read:Read("BAG", "GetBagNumSlots", 0)
    size = ok and RAC.ReadInteger(size, 1, 3000) or nil
    local limit = size or observedSlots
    local state = { items = {}, missing = 0, count = 0, scanned = 0, slot = 1 }
    local function chunk()
        if generation ~= bagScanGeneration then return end
        local stop = math.min(state.slot + 59, limit)
        while state.slot <= stop do
            local slot = state.slot
            local found, info = read:Read("BAG", "GetBagItemInfo", 0, slot)
            if not found then
                if size or slot == 1 then
                    bagScanActive = false
                    return
                end
                state.slot = limit + 1
                break
            end
            state.scanned = slot
            if type(info) == "table" then
                local name = RAC.CleanText(info.name, 112)
                local id = itemType(info)
                local amount = quantity(info)
                if (id or name) and amount then
                    local key = id and ("id:" .. id) or ("name:" .. name)
                    local previous = state.items[key]
                    state.items[key] = {
                        name = name, itemType = id,
                        quantity = amount + (previous and previous.quantity or 0)
                    }
                    state.count = state.count + 1
                else
                    state.missing = state.missing + 1
                end
            end
            state.slot = slot + 1
        end
        if state.slot <= limit then
            events:Queue("inventoryScan", 50, chunk)
            return
        end
        bagScanActive = false
        complete({
            items = state.items, countedSlots = state.count, totalSlots = size,
            scannedSlots = state.scanned, unknownSlots = state.missing
        })
    end
    bagScanActive = true
    chunk()
end

local oldBags
local function inventory()
    if not worldActive then return end
    -- Coalesce changes during a scan into one follow-up pass. The generation
    -- token also makes queued chunks harmless after leaving the world.
    if bagScanActive then
        bagScanRequested = true
        return
    end
    bagScanRequested = false
    scanBags(function(snapshot)
        local partial = snapshot.totalSlots == nil or snapshot.unknownSlots > 0
        if oldBags and oldBags.scannedSlots == snapshot.scannedSlots
            and oldBags.unknownSlots == 0 and snapshot.unknownSlots == 0 then
            local added, removed = 0, 0
            local changes = {}
            for key, item in pairs(snapshot.items) do
                local old = oldBags.items[key]
                local net = item.quantity - (old and old.quantity or 0)
                if net ~= 0 then
                    changes[key] = { name = item.name, net = net }
                    added = added + math.max(0, net)
                    removed = removed + math.max(0, -net)
                end
            end
            for key, item in pairs(oldBags.items) do
                if not snapshot.items[key] then
                    removed = removed + item.quantity
                    changes[key] = { name = item.name, net = -item.quantity }
                end
            end
            if next(changes) then
                local delta = { added = added, removed = removed, items = changes, scannedSlots = snapshot.scannedSlots }
                local source = "Difference between two bag snapshots"
                records:Log("inventoryChange", source, delta, 40)
                records:Put("inventoryChange", source, delta, partial)
            end
        end
        local previous = oldBags
        local changed = previous == nil
            or previous.scannedSlots ~= snapshot.scannedSlots
            or previous.totalSlots ~= snapshot.totalSlots
            or previous.unknownSlots ~= snapshot.unknownSlots
        if not changed then
            for key, item in pairs(snapshot.items) do
                local old = previous.items[key]
                if not old or old.quantity ~= item.quantity or old.name ~= item.name then
                    changed = true
                    break
                end
            end
        end
        if not changed then
            for key in pairs(previous.items) do
                if not snapshot.items[key] then
                    changed = true
                    break
                end
            end
        end
        oldBags = snapshot
        records:Put("inventory", "X2Bag main inventory", snapshot, partial)
        events:Publish("inventorySnapshot", previous, snapshot)
        if changed then
            RAC.Economy:QueueItemRecipes(snapshot.items, "X2Craft lookup from bag items")
        end
        if bagScanRequested then
            bagScanRequested = false
            events:Queue("inventory", 50, inventory)
        end
    end)
end

local function buyout(value)
    local copper = RAC.ReadCopper(value)
    if copper and copper > 0 then return copper end
    if type(value) ~= "string" then return end
    local remainder = value:lower():match("^%s*(.-)%s*$")
    if remainder == "" then return end
    local weights = { g = 10000, s = 100, c = 1 }
    local total, lastWeight = 0, math.huge
    while remainder ~= "" do
        local amount, unit, tail = remainder:match("^(%d+)%s*([gsc])%s*(.*)$")
        local weight = unit and weights[unit]
        amount = RAC.ReadCopper(amount)
        if not amount or not weight or weight >= lastWeight then
            return nil
        end
        total, lastWeight, remainder = total + amount * weight, weight, tail
    end
    return RAC.ReadCopper(total)
end

local auctionScanGeneration = 0
local function watchPrices()
    if not worldActive then return end
    local ok, count = read:Read("AUCTION", "GetSearchedItemCount")
    count = ok and RAC.ReadInteger(count, 0, 10000)
    if not count then
        return
    end

    -- Auction result lists can be large. Read at most 40 rows per scheduler
    -- turn so opening/searching the Auction House cannot monopolize a frame.
    auctionScanGeneration = auctionScanGeneration + 1
    local generation = auctionScanGeneration
    local limit = math.min(count, 250)
    local row = 1
    local unreadable = 0
    local observations = {}
    local function scanChunk()
        if generation ~= auctionScanGeneration then return end
        local stop = math.min(row + 39, limit)
        while row <= stop do
            local found, info = read:Read("AUCTION", "GetSearchedItemInfo", row)
            if found and type(info) == "table" then
                local name = RAC.CleanText(info.name, 112)
                local total = buyout(info.directPriceStr) or buyout(info.directPrice)
                local units = quantity(info)
                local partialSale = (tonumber(info.minStack) or 0) > 0
                if name and total and total > 0 and units and not partialSale then
                    local previous = observations[name]
                    if not previous then
                        observations[name] = {
                            total = total, units = units, itemType = itemType(info),
                            listingCount = 1, availableUnits = units, totalBuyoutCopper = total
                        }
                    else
                        previous.listingCount = math.min(10000, (previous.listingCount or 0) + 1)
                        previous.availableUnits = math.min(9000000000000000, (previous.availableUnits or 0) + units)
                        previous.totalBuyoutCopper = math.min(9000000000000000, (previous.totalBuyoutCopper or 0) + total)
                        if total / units < previous.total / previous.units then
                            previous.total, previous.units = total, units
                            previous.itemType = previous.itemType or itemType(info)
                        end
                    end
                end
            else
                unreadable = unreadable + 1
            end
            row = row + 1
        end
        if row <= limit then
            events:Queue("auctionScan", 50, scanChunk)
            return
        end

        RAC.Economy:ObservePrices(observations)
        records:Put("market", "Auction results you opened", {
            listings = count, scannedListings = limit, unreadableListings = unreadable,
            truncated = count > limit, items = observations
        }, true)
        local products = {}
        for name, quote in pairs(observations) do
            products[#products + 1] = { itemType = quote.itemType, name = name }
        end
        RAC.Economy:QueueItemRecipes(products, "X2Craft lookup from auction listings")
    end
    scanChunk()
end

local function tradeRatios(_, rows)
    if type(rows) ~= "table" then
        return
    end
    local observed = {}
    for _, row in pairs(rows) do
        if type(row) == "table" and type(row.itemInfo) == "table" then
            local name = RAC.CleanText(row.itemInfo.name, 112)
            local ratio = tonumber(row.ratio)
            if name and ratio and ratio >= 0 and ratio <= 10000 then
                if observed[name] and observed[name] ~= ratio then
                    observed[name] = false
                elseif observed[name] == nil then
                    observed[name] = ratio
                end
            end
        end
    end
    if next(observed) then
        records:Put("trade", "Game specialty demand percentages", { ratios = observed, unit = "percent" }, true)
    end
end

local craftStartedAt
local function activity(event)
    local label, elapsed
    if event == "CRAFT_STARTED" then
        label = "Craft started"
        craftStartedAt = craftStartedAt or events.now
    else
        label = event == "CRAFT_FAILED" and "Craft failure event" or "Craft ended"
        elapsed = craftStartedAt and math.floor((events.now - craftStartedAt) / 1000) or nil
        craftStartedAt = nil
    end
    records:Put("craftActivity", "Craft activity event", { label = label, elapsed = elapsed }, true)
    events:Queue("inventory", 200, inventory)
end

local zoneNames
local function location()
    local named, player = read:Read("UNIT", "UnitName", "player")
    if not named or type(player) ~= "string" or player == "" then return end
    local available, zone = read:Read("UNIT", "GetCurrentZoneGroup")
    zone = available and RAC.ReadInteger(zone, 1, RAC.MAX_COUNT)
    if not zone then return end
    if not zoneNames then
        local ok, rows = read:Read("STORE", "GetProductionZoneGroups")
        if ok and type(rows) == "table" then
            zoneNames = {}
            for _, row in pairs(rows) do
                if type(row) == "table" then
                    local id = RAC.ReadInteger(row.id, 1, RAC.MAX_COUNT)
                    local name = RAC.CleanText(row.zoneGroupName, 90)
                    if id and name then zoneNames[id] = name end
                end
            end
        end
    end
    local name = zoneNames and zoneNames[zone]
    local seen = { zone = zone, name = name or ("Zone group " .. zone) }
    if records:Get("location").zone ~= zone then
        records:Log("location", "Game zone group", seen, 30)
    end
    records:Put("location", "Game zone group", seen, name == nil)
end

function Collectors:Watch(name, callback, fallbackMs, available)
    local signals = read.providers[name].events
    local function schedule()
        events:Queue(name, 100, callback)
    end
    events:Listen(name, signals, schedule)
    self.periodic[#self.periodic + 1] = { name = name, signals = signals, schedule = schedule, fallbackMs = fallbackMs, available = available }
end

function Collectors:Refresh(page)
    local spec = read.pages[page]
    if not spec then return end
    for _, watcher in ipairs(self.periodic) do
        for _, dataset in ipairs(spec.data) do
            local fresh = read.results[dataset]
            if watcher.name == dataset and (not fresh or os.time() - fresh.at >= 5) then
                watcher.schedule()
            end
        end
    end
end

function Collectors:Start()
    for _, watcher in ipairs(self.periodic) do
        local signalPresent
        for _, event in ipairs(watcher.signals) do
            signalPresent = signalPresent or events:IsRegistered(event)
        end
        watcher.schedule()
        if not signalPresent and watcher.fallbackMs and watcher.available() then
            events:Every(watcher.name, watcher.fallbackMs, watcher.schedule)
        end
    end
end

Collectors:Watch("character", character, 5000,
    function() return read:Has("UNIT", "UnitName") end)
Collectors:Watch("proficiency", proficiency, 10000,
    function() return read:Has("ABILITY", "GetAllMyActabilityInfos") end)
Collectors:Watch("gear", gear, 5000,
    function() return read:Has("EQUIPMENT", "GetEquippedItemTooltipInfo") end)
Collectors:Watch("inventory", inventory, 5000,
    function() return read:Has("BAG", "GetBagItemInfo") end)
Collectors:Watch("location", location, 8000,
    function() return read:Has("UNIT", "GetCurrentZoneGroup") end)

events:Listen("worldSnapshots", { "ENTERED_WORLD", "LEAVING_WORLD_STARTED", "LEAVING_WORLD_CANCELED" }, function(event)
    oldBags, lastLaborNotice = nil, nil
    if event == "LEAVING_WORLD_STARTED" then
        worldActive = false
        bagScanGeneration = bagScanGeneration + 1
        bagScanActive, bagScanRequested = false, false
        auctionScanGeneration = auctionScanGeneration + 1
    else
        worldActive = true
        Collectors:Start()
    end
end)
events:Listen("labor", read.providers.labor.events, laborNotice)
events:Listen("market", read.providers.market.events, function()
    -- Invalidate the prior result set immediately; don't let its queued chunks
    -- publish stale or mixed observations while the replacement is debounced.
    auctionScanGeneration = auctionScanGeneration + 1
    events:Queue("market", 75, watchPrices)
end)
events:Listen("trade", read.providers.trade.events, tradeRatios)
events:Listen("tradeActivity", read.providers.tradeActivity.events, function(event)
    local label = event == "SELL_SPECIALTY" and "Game specialty sale signal" or "Game specialty sale information"
    records:Put("tradeActivity", "Client specialty event", { label = label }, true)
end)
events:Listen("craftActivity", read.providers.craftActivity.events, activity)
