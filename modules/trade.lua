local browseActions = { [3] = "Log a delivery" }
local packActions = { [1] = "Back to packs", [3] = "Log a delivery" }
local Trade = { actions = browseActions }
local manualFields = { "Route name (optional)", "Net profit (copper)", "Pack cost (copper)", "Payout (copper)",
    "Labor points (optional)", "Minutes (optional)" }
RAC.Modules.trade = Trade

local economy = RAC.Economy
local catalog = RAC.TradeCatalog

function Trade:CurrentZone()
    if RAC.Capabilities.results.location then
        return RAC.ReadInteger(RAC.Records:Get("location").zone, 1, RAC.MAX_COUNT)
    end
end

function Trade:RouteLabel(plan)
    local origin, destination = catalog.zones[plan.origin], catalog.zones[plan.destination]
    return (origin or "Unknown origin") .. " to " .. destination
end

local function stockByName()
    local snapshot = RAC.Records:Get("inventory")
    local stock = {}
    if not RAC.Capabilities.results.inventory then return stock, false end
    local complete = snapshot.totalSlots ~= nil and snapshot.totalSlots == snapshot.scannedSlots and snapshot.unknownSlots == 0
    for _, item in pairs(type(snapshot.items) == "table" and snapshot.items or {}) do
        local name = type(item) == "table" and RAC.CleanText(item.name, 112)
        local units = name and RAC.ReadInteger(item.quantity, 0, RAC.MAX_COUNT)
        if units then
            name = name:lower()
            stock[name] = (stock[name] or 0) + units
        else
            complete = false
        end
    end
    return stock, complete
end

local function materialsFor(pack, stock, completeBag)
    if not pack or not pack.materials then return nil, nil end
    local rows, cost, complete = {}, 0, true
    for _, ingredient in ipairs(pack.materials) do
        local price, source, seenAt = economy:ReferencePrice(ingredient.name)
        local subtotal = price and RAC.ReadCopper(math.ceil(price * ingredient.count))
        if subtotal then cost = cost + subtotal else complete = false end
        rows[#rows + 1] = {
            name = ingredient.name, count = ingredient.count,
            own = stock and (stock[ingredient.name:lower()] or (completeBag and 0 or nil)),
            cost = subtotal, source = source, seenAt = seenAt
        }
    end
    return rows, complete and RAC.ReadCopper(cost) or nil
end

local function better(left, right, zone)
    local leftLocal = zone ~= nil and left.origin == zone
    local rightLocal = zone ~= nil and right.origin == zone
    if leftLocal ~= rightLocal then return leftLocal end
    local leftCosted, rightCosted = left.margin ~= nil, right.margin ~= nil
    if leftCosted ~= rightCosted then return leftCosted end
    local leftHasMaterials, rightHasMaterials = left.materials ~= nil, right.materials ~= nil
    if leftHasMaterials ~= rightHasMaterials then return leftHasMaterials end
    local leftValue, rightValue = left.margin or left.payout, right.margin or right.payout
    if leftValue ~= rightValue then return leftValue > rightValue end
    if left.destination ~= right.destination then return left.destination < right.destination end
    return left.name < right.name
end

function Trade:Plans(destination, originFilter, query)
    local zone = self:CurrentZone()
    local plans, materialCache = {}, {}
    for _, region in ipairs(catalog.destinations) do
        if not destination or region.id == destination then
            for name, payout in pairs(region.payouts) do
                local pack = catalog.packs[name]
                local origin = pack and pack.origin
                if origin ~= region.id and (not originFilter or originFilter == origin)
                    and (not query or name:lower():find(query, 1, true)) then
                    local cached = materialCache[name]
                    if not cached then
                        local materials, cost = materialsFor(pack)
                        cached = { materials = materials, cost = cost }
                        materialCache[name] = cached
                    end
                    plans[#plans + 1] = {
                        name = name, origin = origin, destination = region.id,
                        payout = payout, materials = cached.materials, cost = cached.cost,
                        margin = cached.cost and payout - cached.cost or nil
                    }
                end
            end
        end
    end
    table.sort(plans, function(left, right) return better(left, right, zone) end)
    return plans
end

function Trade:Select(plan)
    self.selected = plan
    self.actions = plan and packActions or browseActions
end

function Trade:ObservedText(pack)
    local lines = {}
    local activity = RAC.Records:Get("tradeActivity").label
    if type(activity) == "string" then lines[#lines + 1] = "Last specialty activity  " .. activity end

    local observation = RAC.Records:Get("trade")
    local ratios = observation.ratios
    if observation.unit == "percent" and type(ratios) == "table" then
        local choice = type(ratios[pack]) == "number" and pack or nil
        if not choice then
            for name, ratio in pairs(ratios) do
                if type(name) == "string" and type(ratio) == "number" and (not choice or name < choice) then
                    choice = name
                end
            end
        end
        if choice then
            lines[#lines + 1] = string.format("Game demand  %s %.4g%% (destination unknown)", choice, ratios[choice])
        end
    end
    if #lines > 0 then return table.concat(lines, "\n") end
end

function Trade:ReferenceText()
    local plan = self.selected
    if not plan then return "" end

    local stock, completeBag = stockByName()
    local materials, cost = materialsFor(catalog.packs[plan.name], stock, completeBag)
    local lines = {
        plan.name,
        self:RouteLabel(plan),
        "",
        "Estimated payout  " .. RAC.FormatGold(plan.payout) .. " at 100% demand"
    }
    if cost then
        lines[#lines + 1] = "Estimated material cost  " .. RAC.FormatGold(cost)
        lines[#lines + 1] = "Estimated margin  " .. RAC.FormatGold(plan.payout - cost) .. " before fees and bonuses"
    elseif materials then
        lines[#lines + 1] = "Search the Auction House for materials marked Price needed."
    end
    lines[#lines + 1] = ""
    if materials then
        lines[#lines + 1] = "Materials for one pack"
        local possiblePacks
        if completeBag then possiblePacks = math.huge end
        for _, item in ipairs(materials) do
            local price = "Price needed"
            if item.cost then
                local label = item.source == "viewed buyout" and "Auction House" or "saved price"
                if item.seenAt then label = "seen " .. os.date("%m/%d %H:%M", item.seenAt) end
                price = RAC.FormatGold(item.cost) .. " (" .. label .. ")"
            end
            if item.own ~= nil then
                local short = math.max(0, item.count - item.own)
                lines[#lines + 1] = string.format("%d %s  |  %d/%d in bag  |  %d short  |  %s",
                    item.count, item.name, item.own, item.count, short, price)
                if possiblePacks then
                    possiblePacks = math.min(possiblePacks, math.floor(item.own / item.count))
                end
            else
                lines[#lines + 1] = string.format("%d %s  |  bag count unknown  |  %s",
                    item.count, item.name, price)
                possiblePacks = nil
            end
        end
        if possiblePacks and possiblePacks ~= math.huge then
            lines[#lines + 1] = string.format("Materials in bag support: %d complete pack(s)", possiblePacks)
        elseif not completeBag then
            lines[#lines + 1] = "Pack capacity withheld: main-bag scan is incomplete."
        end
    else
        lines[#lines + 1] = "Folio105 has a payout reference for this pack. Check the recipe for its materials."
    end
    local observed = self:ObservedText(plan.name)
    if observed then
        lines[#lines + 1] = ""
        lines[#lines + 1] = observed
    end
    return table.concat(lines, "\n")
end

function Trade:Values()
    local route = self.selected and self:RouteLabel(self.selected) or RAC.Data.trade.lastRoute
    return { route or "", RAC.ReadCopper(RAC.Config.tradeProfitCopper, true) or 0, "", "" }
end

function Trade:GetText()
    if not self.manual then return self:ReferenceText() end

    local data = RAC.Data.trade
    local lines = {
        "Deliveries logged: " .. data.runs,
        "Total profit: " .. RAC.FormatGold(data.profitCopper),
        "Last route: " .. (data.lastRoute or "None recorded")
    }
    local rates = economy:LastDeliveryRates()
    if rates and (rates.perLabor or rates.perHour) then
        lines[#lines + 1] = "Last delivery per labor: " .. economy:FormatRate(rates.perLabor)
            .. "  |  Per hour: " .. economy:FormatRate(rates.perHour)
    end
    lines[#lines + 1] = ""
    lines[#lines + 1] = "Enter your net profit or fill in both cost and payout. One gold is 10,000 copper."
    return table.concat(lines, "\n")
end

function Trade:Action(index, values)
    if not self.manual then
        if index == 3 then
            self.manual, self.fields = true, manualFields
            self.actions = { "Save delivery", "Adjust profit total", self.selected and "Back to route" or "Back to packs" }
        else
            self:Select(nil)
        end
        return false, true
    end

    if index == 3 then
        self.manual, self.fields = false, nil
        self:Select(self.selected)
        return false, true
    end
    local data = RAC.Data.trade
    local profit = RAC.ReadCopper(values[2], true)
    local route = RAC.CleanText(values[1], 72)
    local cost, payout
    if index == 1 and (values[3]:find("%S") or values[4]:find("%S")) then
        cost, payout = RAC.ReadCopper(values[3]), RAC.ReadCopper(values[4])
        if not cost or not payout then
            RAC.SetStatus("Fill in both pack cost and payout in copper.", "error")
            return
        end
        profit = payout - cost
    end
    if profit == nil or not RAC.ReadCopper(data.profitCopper + profit, true) then
        RAC.SetStatus("Enter the profit or loss as a whole number of copper.", "error")
        return
    end
    if index == 1 and not route and values[1]:find("%S") then
        RAC.SetStatus("Use a shorter route name.", "error")
        return
    end
    local labor = RAC.ReadInteger(values[5], 1, RAC.MAX_COUNT)
    local minutes = RAC.ReadInteger(values[6], 1, 525600)
    if index == 1 and ((values[5]:find("%S") and not labor) or (values[6]:find("%S") and not minutes)) then
        RAC.SetStatus("Use whole numbers for labor and minutes, or leave them blank.", "error")
        return
    end
    data.profitCopper = data.profitCopper + profit
    if index == 1 then
        data.runs = math.min(RAC.MAX_COUNT, data.runs + 1)
        data.lastRoute = route
        economy:Delivery(route, profit, cost, payout, labor, minutes)
        RAC.SetStatus("Delivery logged for " .. RAC.FormatGold(profit) .. ".")
    else
        RAC.SetStatus("Profit adjusted by " .. RAC.FormatGold(profit) .. ".")
    end
    return true
end
