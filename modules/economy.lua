-- Shared catalog for manual inputs, game recipe requirements, and observed prices.
local Economy = {}
RAC.Economy = Economy

local data = RAC.Data.economy
for _, key in ipairs({ "recipes", "gameRecipes", "prices", "deliveries", "watchlist" }) do
    if type(data[key]) ~= "table" then
        data[key] = {}
    end
end
local customWatchlist, knownWatchItems = {}, {}
for _, item in ipairs(type(RAC.Config.watchlist) == "table" and RAC.Config.watchlist or {}) do
    local name = type(item) == "table" and RAC.CleanText(item.name, 72)
    if name then knownWatchItems[name:lower()] = true end
end
for _, value in ipairs(data.watchlist) do
    local name = RAC.CleanText(value, 72)
    local key = name and name:lower()
    if name and not knownWatchItems[key] and #customWatchlist < 50 then
        customWatchlist[#customWatchlist + 1] = name
        knownWatchItems[key] = true
    end
end
data.watchlist = customWatchlist

local function priceKey(name)
    return name and name:lower()
end

local function timestamp()
    return os.time()
end

function Economy:PriceSeenAt(quote)
    if type(quote) == "table" then
        return RAC.ReadInteger(quote.seenAt, 1, 32503680000) or RAC.ReadInteger(quote.at, 1, 32503680000)
    end
end

local function pruneOldest(entries, maximum, histories)
    local size, oldestKey, oldestAt = 0, nil, math.huge
    for key, row in pairs(entries) do
        size = size + 1
        if histories and type(row) == "table" then
            row = row[#row]
        end
        local at = histories and Economy:PriceSeenAt(row) or (type(row) == "table" and tonumber(row.at) or nil)
        at = at or 0
        if at < oldestAt then
            oldestAt, oldestKey = at, key
        end
    end
    if size > maximum then
        entries[oldestKey] = nil
    end
end

function Economy:ObservePrices(observations)
    local changed, now = false, timestamp()
    for name, listing in pairs(observations) do
        local key = priceKey(name)
        local history = data.prices[key]
        if type(history) ~= "table" then
            history = {}
            data.prices[key] = history
        end
        local previous = history[#history]
        if type(previous) ~= "table" or previous.total ~= listing.total or previous.units ~= listing.units then
            history[#history + 1] = { at = now, total = listing.total, units = listing.units }
            if #history > 30 then
                table.remove(history, 1)
            end
            pruneOldest(data.prices, 300, true)
            changed = true
        elseif self:PriceSeenAt(previous) ~= now then
            previous.seenAt = now
            changed = true
        end
    end
    if changed then
        RAC.Records:Changed()
    end
end

function Economy:RecentPrices(name, maximum)
    local history = data.prices[priceKey(name)]
    local result = {}
    if type(history) ~= "table" then return result end
    maximum = RAC.ReadInteger(maximum, 1, 30) or 5
    local first = math.max(1, #history - maximum + 1)
    for index = first, #history do
        local row = history[index]
        local total = type(row) == "table" and RAC.ReadCopper(row.total)
        local units = type(row) == "table" and RAC.ReadInteger(row.units, 1, RAC.MAX_COUNT)
        local at = type(row) == "table" and self:PriceSeenAt(row)
        if total and units then
            result[#result + 1] = { at = at, unitPrice = total / units }
        end
    end
    return result
end

function Economy:ObservedPrice(name)
    local history = data.prices[priceKey(name)]
    local current = type(history) == "table" and history[#history]
    if type(current) ~= "table" then
        return
    end
    local total = RAC.ReadCopper(current.total)
    local units = RAC.ReadInteger(current.units, 1, RAC.MAX_COUNT)
    if total and units then
        local old = history[#history - 1]
        local previous = type(old) == "table" and RAC.ReadCopper(old.total)
        local previousUnits = type(old) == "table" and RAC.ReadInteger(old.units, 1, RAC.MAX_COUNT)
        return total / units, current, previous and previousUnits and (previous / previousUnits) or nil
    end
end

function Economy:ReferencePrice(name)
    local observed, quote = self:ObservedPrice(name)
    if observed then
        return observed, "viewed buyout", self:PriceSeenAt(quote)
    end
    local manual = RAC.ReadCopper(RAC.Data.prices[name])
    if manual ~= nil then
        return manual, "manual price"
    end
end

function Economy:Estimate(revenue, materialCost, extraCost, labor, minutes)
    if revenue == nil or materialCost == nil or extraCost == nil then
        return nil
    end
    local cost = materialCost + extraCost
    local net = revenue - cost
    return {
        cost = cost,
        net = net,
        perLabor = labor and labor > 0 and net / labor or nil,
        perHour = minutes and minutes > 0 and net * 60 / minutes or nil
    }
end

function Economy:FormatRate(value)
    if value then
        local rounded = value < 0 and math.ceil(value) or math.floor(value)
        return RAC.FormatGold(rounded)
    end
    return "Needs data"
end

function Economy:SaveManualRecipe(recipe)
    local key = priceKey(recipe.name)
    data.recipes[key] = {
        at = timestamp(), name = recipe.name,
        materialCostCopper = recipe.materialCostCopper,
        laborCostCopper = recipe.laborCostCopper,
        saleValueCopper = recipe.saleValueCopper,
        labor = recipe.labor, minutes = recipe.minutes
    }
    pruneOldest(data.recipes, 100)
end

function Economy:BestRecipe(metric)
    local best, bestName, bestSource
    local function consider(name, estimate, source)
        local value = estimate and estimate[metric]
        if value and (not best or value > best[metric] or (value == best[metric] and name < bestName)) then
            best, bestName, bestSource = estimate, name, source
        end
    end
    for _, recipe in pairs(data.recipes) do
        if type(recipe) == "table" and type(recipe.name) == "string" then
            local estimate = self:Estimate(RAC.ReadCopper(recipe.saleValueCopper), RAC.ReadCopper(recipe.materialCostCopper),
                RAC.ReadCopper(recipe.laborCostCopper),
                RAC.ReadInteger(recipe.labor, 1, RAC.MAX_COUNT), RAC.ReadInteger(recipe.minutes, 1, 525600))
            consider(recipe.name, estimate, "manual")
        end
    end
    for _, recipe in pairs(data.gameRecipes) do
        if type(recipe) == "table" and type(recipe.name) == "string" then
            consider(recipe.name, self:AutoPriceRecipe(recipe), "recipe and reference prices")
        end
    end
    return bestName, best, bestSource
end

function Economy:ReadRecipe(craftType, expected, source)
    local api = RAC.Capabilities
    local baseOk, base = api:Read("CRAFT", "GetCraftBaseInfo", craftType)
    local made, products = api:Read("CRAFT", "GetCraftProductInfo", craftType)
    local needs, materials = api:Read("CRAFT", "GetCraftMaterialInfo", craftType)
    if not baseOk or type(base) ~= "table" or not made or type(products) ~= "table"
        or not needs or type(materials) ~= "table" or type(products[1]) ~= "table" then
        return nil
    end
    local product = products[1]
    local name = RAC.CleanText(product.item_name or product.name, 112)
    local produced = RAC.ReadInteger(product.amount, 1, RAC.MAX_COUNT)
    if not name or not produced then return end
    local productID = RAC.ReadInteger(product.itemType or product.item_type, 1, RAC.MAX_COUNT)
    if expected then
        if productID and productID ~= expected.itemType then return end
        if not productID and name:lower() ~= expected.name:lower() then return end
        productID = productID or expected.itemType
    end
    local ingredients = {}
    local incomplete = false
    for index, material in ipairs(materials) do
        if index > 64 then
            incomplete = true
            break
        end
        local info = type(material) == "table" and (material.item_info or material.itemInfo or material)
        local ingredient = type(info) == "table" and RAC.CleanText(info.name or info.item_name, 112)
        local quantity = ingredient and RAC.ReadInteger(
            material.amount or material.required or material.requiredAmount or material.need or material.count, 1, RAC.MAX_COUNT)
        if ingredient and quantity then
            ingredients[#ingredients + 1] = {
                name = ingredient, quantity = quantity,
                itemType = RAC.ReadInteger(info.itemType or info.item_type, 1, RAC.MAX_COUNT)
            }
        else
            incomplete = true
        end
    end
    local recipe = {
        craftType = craftType, itemType = productID, name = name, produced = produced, ingredients = ingredients,
        source = source or "X2Craft recipe API",
        fee = RAC.ReadCopper(base.cost), labor = RAC.ReadInteger(base.needed_lp or base.consume_lp, 0, RAC.MAX_COUNT),
        incomplete = incomplete or #products ~= 1, at = timestamp()
    }
    data.gameRecipes[tostring(craftType)] = recipe
    pruneOldest(data.gameRecipes, 100)
    local last = RAC.Records:Get("recipe")
    local selected = craftType
    if expected then
        selected = last.selectedCraftType or (not last.discovered and last.craftType or nil)
    end
    RAC.Records:Put("recipe", recipe.source,
        { craftType = craftType, selectedCraftType = selected, discovered = expected ~= nil }, true)
    RAC.Records:Changed()
    return recipe
end

function Economy:GameRecipe(craftType)
    local last = RAC.Records:Get("recipe")
    local id = craftType or last.selectedCraftType or last.craftType
    local recipe = data.gameRecipes[tostring(id)]
    if type(recipe) == "table" and type(recipe.ingredients) == "table" and RAC.CleanText(recipe.name, 112)
        and RAC.ReadInteger(recipe.produced, 1, RAC.MAX_COUNT) and type(recipe.craftType) == "number" then
        return recipe
    end
end

function Economy:GameRecipes()
    local recipes = {}
    for id in pairs(data.gameRecipes) do
        local recipe = self:GameRecipe(id)
        if recipe then recipes[#recipes + 1] = recipe end
    end
    table.sort(recipes, function(a, b)
        if a.name == b.name then return a.craftType < b.craftType end
        return a.name < b.name
    end)
    return recipes
end

local pending, queued, checked = {}, {}, {}
RAC.Events:Listen("recipeDiscovery", { "LEAVING_WORLD_STARTED" }, function()
    pending, queued = {}, {}
end)

local function findRecipes()
    local api = RAC.Capabilities
    for _ = 1, 4 do
        local item = table.remove(pending, 1)
        if not item then return end
        queued[item.itemType] = nil
        local ok, id = api:Read("CRAFT", "GetCraftTypeByItemType", item.itemType)
        if not ok then
            pending, queued = {}, {}
            return
        end
        checked[item.itemType] = true
        id = RAC.ReadInteger(id, 1, RAC.MAX_COUNT)
        if id then
            local old = Economy:GameRecipe(id)
            if not old or old.itemType ~= item.itemType then
                Economy:ReadRecipe(id, item, item.source)
            end
        end
    end
    if #pending > 0 then RAC.Events:Queue("recipeDiscovery", 350, findRecipes) end
end

function Economy:QueueItemRecipes(items, source)
    if not RAC.Capabilities:Has("CRAFT", "GetCraftTypeByItemType") then return end
    local batch = {}
    for _, item in pairs(items) do
        local id = RAC.ReadInteger(item.itemType, 1, RAC.MAX_COUNT)
        local name = RAC.CleanText(item.name, 112)
        if id and name and not checked[id] and not queued[id] then
            batch[id] = { itemType = id, name = name, source = source }
        end
    end
    local ids = {}
    for id in pairs(batch) do ids[#ids + 1] = id end
    table.sort(ids)
    for _, id in ipairs(ids) do
        if #pending >= 256 then break end
        pending[#pending + 1] = batch[id]
        queued[id] = true
    end
    if #pending > 0 then RAC.Events:Queue("recipeDiscovery", 350, findRecipes) end
end

function Economy:AutoPriceRecipe(recipe)
    if recipe.incomplete or type(recipe.ingredients) ~= "table" then
        return nil
    end
    local materialCost = 0
    for _, entry in ipairs(recipe.ingredients) do
        local name = type(entry) == "table" and RAC.CleanText(entry.name, 112)
        local quantity = name and RAC.ReadInteger(entry.quantity, 1, RAC.MAX_COUNT)
        local price = name and self:ReferencePrice(name)
        if not quantity or not price then
            return nil
        end
        materialCost = materialCost + math.ceil(price * quantity)
    end
    local salePrice = self:ReferencePrice(recipe.name)
    local produced = RAC.ReadInteger(recipe.produced, 1, RAC.MAX_COUNT)
    if salePrice and produced then
        return self:Estimate(RAC.ReadCopper(math.floor(salePrice * produced)), RAC.ReadCopper(materialCost),
            RAC.ReadCopper(recipe.fee), RAC.ReadInteger(recipe.labor, 0, RAC.MAX_COUNT))
    end
end

function Economy:Delivery(route, profit, cost, payout, labor, minutes)
    data.deliveries[#data.deliveries + 1] = {
        at = timestamp(), route = route, profit = profit, cost = cost, payout = payout, labor = labor, minutes = minutes
    }
    if #data.deliveries > 250 then
        table.remove(data.deliveries, 1)
    end
end

function Economy:LastDeliveryRates()
    local last = data.deliveries[#data.deliveries]
    if type(last) == "table" then
        local net = RAC.ReadCopper(last.profit, true)
        local labor = RAC.ReadInteger(last.labor, 1, RAC.MAX_COUNT)
        local minutes = RAC.ReadInteger(last.minutes, 1, 525600)
        return self:Estimate(net, 0, 0, labor, minutes)
    end
end

function Economy:SheepWoolValue(harvests, wool)
    local price = self:ReferencePrice("Wool")
    if harvests > 0 and price then
        return RAC.ReadCopper(math.floor(wool * price / harvests))
    end
end
