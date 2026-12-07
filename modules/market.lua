local listingActions = { "Next listing", "Set a price" }
local Market = { actions = listingActions, index = 1, watchIndex = 1 }
RAC.Modules.market = Market

local economy = RAC.Economy
local watch = {}
local seen = {}
for _, item in ipairs(type(RAC.Config.watchlist) == "table" and RAC.Config.watchlist or {}) do
    local name = type(item) == "table" and RAC.CleanText(item.name, 72)
    if name and not seen[name] then
        seen[name] = true
        watch[#watch + 1] = name
    end
end

local function formatListing(total, units)
    return string.format("%s for %d units", RAC.FormatGold(total), units)
end

function Market:Listings()
    local current = RAC.Records:Get("market")
    local items = current.items
    if self.snapshot ~= items then
        self.snapshot = items
        self.listings = {}
        self.index = 1
        for name, item in pairs(type(items) == "table" and items or {}) do
            local clean = RAC.CleanText(name, 112)
            local total = type(item) == "table" and RAC.ReadCopper(item.total)
            local units = total and RAC.ReadInteger(item.units, 1, RAC.MAX_COUNT)
            if clean and units and total > 0 then
                self.listings[#self.listings + 1] = {
                    name = clean, total = total, units = units,
                    listingCount = RAC.ReadInteger(item.listingCount, 1, 10000),
                    availableUnits = type(item.availableUnits) == "number" and item.availableUnits >= 1
                        and item.availableUnits <= 9000000000000000 and item.availableUnits or nil,
                    totalBuyoutCopper = type(item.totalBuyoutCopper) == "number"
                        and item.totalBuyoutCopper >= 1 and item.totalBuyoutCopper <= 9000000000000000
                        and item.totalBuyoutCopper or nil
                }
            end
        end
        table.sort(self.listings, function(a, b) return a.name < b.name end)
    end
    return self.listings or {}
end

function Market:Values()
    local name = watch[self.watchIndex]
    return { name or "", name and RAC.Data.prices[name] or "" }
end

local function selectOrAddWatchItem(value)
    local name = RAC.CleanText(value, 72)
    if not name then return nil, "Enter an item name." end
    local key = name:lower()
    for index, existing in ipairs(watch) do
        if existing:lower() == key then
            Market.watchIndex = index
            return existing
        end
    end
    local custom = RAC.Data.economy.watchlist
    if #custom >= 50 then return nil, "The custom watchlist is full (50 custom items)." end
    watch[#watch + 1] = name
    custom[#custom + 1] = name
    Market.watchIndex = #watch
    return name, nil, true
end

function Market:GetText()
    if self.manual then
        local name = watch[self.watchIndex]
        if not name then
            return "No manual watch items configured."
        end
        local price = RAC.ReadCopper(RAC.Data.prices[name])
        local lines = { "Manual reference for " .. name, price and RAC.FormatGold(price) or "No price entered." }
        local observed, listing = economy:ObservedPrice(name)
        if observed then lines[#lines + 1] = "Latest observed buyout: " .. formatListing(listing.total, listing.units) end
        return table.concat(lines, "\n")
    end

    local listings = self:Listings()
    local quote = listings[self.index]
    if not quote then
        local results = RAC.Records:Get("market")
        local lines = {}
        if RAC.ReadInteger(results.listings, 1, RAC.MAX_COUNT) then
            lines[#lines + 1] = "The last Auction House results didn’t contain a readable buyout."
        else
            lines[#lines + 1] = "Search for an item in the Auction House to see its buyout here."
        end
        local scanned = RAC.ReadInteger(results.scannedListings, 0, 10000)
        local totalRows = RAC.ReadInteger(results.listings, 0, 10000)
        if scanned and totalRows then
            lines[#lines + 1] = string.format("Auction House coverage: %d of %d rows read", scanned, totalRows)
        end
        if results.truncated then
            lines[#lines + 1] = "Result limit reached. Search a narrower item category to inspect more listings."
        elseif RAC.ReadInteger(results.unreadableListings, 1, 10000) then
            lines[#lines + 1] = "Some Auction House rows could not be read."
        end
        return table.concat(lines, "\n")
    end

    local snapshot = RAC.Records:Get("market")
    local lines = {
        string.format("Listing %d of %d  |  %s", self.index, #listings, quote.name),
        "Observed buyout: " .. formatListing(quote.total, quote.units),
        "Rounded unit price: " .. RAC.FormatGold(math.ceil(quote.total / quote.units))
    }
    if quote.listingCount and quote.availableUnits then
        lines[#lines + 1] = string.format("Readable listings: %d  |  Units available: %d",
            quote.listingCount, quote.availableUnits)
        if quote.totalBuyoutCopper and quote.availableUnits > 0 then
            lines[#lines + 1] = "Average unit buyout: " .. RAC.FormatGold(math.ceil(quote.totalBuyoutCopper / quote.availableUnits))
        end
    end
    local scanned = RAC.ReadInteger(snapshot.scannedListings, 0, 10000)
    local totalRows = RAC.ReadInteger(snapshot.listings, 0, 10000)
    if scanned and totalRows then
        lines[#lines + 1] = string.format("Auction House coverage: %d of %d rows read", scanned, totalRows)
    end
    if snapshot.truncated then
        lines[#lines + 1] = "Result limit reached. Search a narrower item category to inspect more listings."
    elseif RAC.ReadInteger(snapshot.unreadableListings, 1, 10000) then
        lines[#lines + 1] = "Some Auction House rows could not be read."
    end
    local price, historyEntry, previous = economy:ObservedPrice(quote.name)
    local seenAt = economy:PriceSeenAt(historyEntry)
    if seenAt then
        lines[#lines + 1] = "Seen in the Auction House  " .. os.date("%m/%d %H:%M", seenAt)
    end
    if price and previous then
        lines[#lines + 1] = "Change in rounded unit price: " .. RAC.FormatGold(math.ceil(price) - math.ceil(previous))
    end
    local recent = economy:RecentPrices(quote.name, 5)
    if #recent > 1 then
        lines[#lines + 1] = "Recent unit prices"
        for _, entry in ipairs(recent) do
            local when = entry.at and os.date("%m/%d %H:%M", entry.at) or "Time unavailable"
            lines[#lines + 1] = when .. "  " .. RAC.FormatGold(math.ceil(entry.unitPrice))
        end
    end
    if seenAt and os.time() - seenAt > 86400 then
        lines[#lines + 1] = "Warning: this buyout was last seen over 24 hours ago and may be stale."
    end
    local saved = RAC.ReadCopper(RAC.Data.prices[quote.name])
    if saved then lines[#lines + 1] = "Saved manual reference: " .. RAC.FormatGold(saved) end
    return table.concat(lines, "\n")
end

function Market:Action(index, values)
    if not self.manual then
        if index == 2 then
            self.manual = true
            self.fields = { "Watch item name", "Manual price (copper)" }
            self.actions = { "Save Price", "Add / Select Item", "Back to Listings" }
            return false, true
        end
        local listings = self:Listings()
        if #listings > 0 then self.index = self.index % #listings + 1 end
        return
    end
    if index == 3 then
        self.manual, self.fields = false, nil
        self.actions = listingActions
        return false, true
    end
    if index == 2 then
        local typed = RAC.CleanText(values[1], 72)
        local current = watch[self.watchIndex]
        if typed and (not current or typed:lower() ~= current:lower()) then
            local selected, reason, added = selectOrAddWatchItem(typed)
            if not selected then
                RAC.SetStatus(reason, "error")
                return
            end
            RAC.SetStatus(added and ("Added " .. selected .. " to the watchlist.") or ("Selected " .. selected .. "."))
        else
            self.watchIndex = self.watchIndex % #watch + 1
        end
        return false, true
    end
    local name = watch[self.watchIndex]
    local typed = RAC.CleanText(values[1], 72)
    if typed and (not name or typed:lower() ~= name:lower()) then
        local selected, reason = selectOrAddWatchItem(typed)
        if not selected then
            RAC.SetStatus(reason, "error")
            return
        end
        name = selected
    end
    if not name then
        RAC.SetStatus("Add a watch item first.", "error")
        return
    end
    local price = RAC.ReadCopper(values[2])
    if not price then
        RAC.SetStatus("Enter a whole, nonnegative copper price.", "error")
        return
    end
    RAC.Data.prices[name] = price
    RAC.SetStatus("Price saved for " .. name .. ".")
    return true
end
