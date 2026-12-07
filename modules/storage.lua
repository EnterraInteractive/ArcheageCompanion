-- Use the client's addon data store and validate saved values before drawing them.
local SAVE_KEYS = { "archerage_companion_v2_a", "archerage_companion_v2_b" }
local MAX_TIMESTAMP = 32503680000
local MAX_REVISION = 9007199254740990
local canSave = type(ADDON.LoadData) == "function" and type(ADDON.SaveData) == "function"
local stored, revision, active = nil, 0, nil
for index, key in ipairs(SAVE_KEYS) do
    local ok, snapshot = RAC.SafeCall(ADDON, "LoadData", key)
    canSave = canSave and ok
    if ok and type(snapshot) == "table" and snapshot.schema == 2 and type(snapshot.farm) == "table"
        and type(snapshot.settings) == "table" and type(snapshot.records) == "table" then
        local generation = RAC.ReadInteger(snapshot.revision, 1, MAX_REVISION)
        if generation and generation > revision then
            stored, revision, active = snapshot, generation, index
        end
    end
end
if not stored then
    local ok, legacy = RAC.SafeCall(ADDON, "LoadData", "archerage_companion_v1")
    canSave = canSave and ok and (legacy == nil or type(legacy) == "table")
    stored = ok and legacy or nil
end

local function tableOrEmpty(value)
    return type(value) == "table" and value or {}
end

local function count(value)
    return RAC.ReadInteger(value, 0, RAC.MAX_COUNT) or 0
end

local function duration(value, default)
    return RAC.ReadInteger(value, 1, 10080) or RAC.ReadInteger(default, 1, 10080) or 60
end

local function sheepReminders(value)
    local reminders = {}
    for index, item in ipairs(tableOrEmpty(value)) do
        if index > 256 then
            break
        end
        if type(item) == "table" then
            local due = RAC.ReadInteger(item.due, 1, MAX_TIMESTAMP)
            local countAtDue = RAC.ReadInteger(item.count, 1, RAC.MAX_COUNT)
            if due and countAtDue then
                reminders[#reminders + 1] = { due = due, count = countAtDue }
            end
        end
    end
    return reminders
end
local function cropReminders(value)
    local reminders, seen = {}, {}
    for index, item in ipairs(tableOrEmpty(value)) do
        if index > 20 then break end
        if type(item) == "table" then
            local name = RAC.CleanText(item.name, 40)
            local due = RAC.ReadInteger(item.due, 0, MAX_TIMESTAMP)
            if name and due and (due > 0 or item.ready == true) and not seen[name:lower()] then
                reminders[#reminders + 1] = { name = name, due = due, ready = item.ready == true }
                seen[name:lower()] = true
            end
        end
    end
    return reminders
end

local saved = tableOrEmpty(stored)
local preferences = tableOrEmpty(saved.settings)
local farm = tableOrEmpty(saved.farm)
local trade = tableOrEmpty(saved.trade)
local recipe = tableOrEmpty(saved.recipe)
local defaultRecipe = tableOrEmpty(RAC.Config.recipe)
local reviews, notes, inventory, prices = {}, {}, {}, {}

for _, slot in ipairs(RAC.Config.gearSlots) do
    if tableOrEmpty(saved.reviews)[slot] == true then
        reviews[slot] = true
    end
end
for _, category in ipairs(RAC.Config.inventoryCategories) do
    inventory[category] = count(tableOrEmpty(saved.inventory)[category])
end
local savedNotes = tableOrEmpty(saved.notes)
for index = 1, math.min(#savedNotes, RAC.MAX_NOTES) do
    local note = RAC.CleanText(savedNotes[index], 120)
    if note then
        notes[#notes + 1] = note
    end
end
for _, item in ipairs(tableOrEmpty(RAC.Config.watchlist)) do
    if type(item) == "table" then
        local name = RAC.CleanText(item.name, 72)
        if name then
            prices[name] = RAC.ReadCopper(tableOrEmpty(saved.prices)[name]) or RAC.ReadCopper(item.priceCopper)
        end
    end
end
local savedEconomy = tableOrEmpty(saved.economy)
for _, value in ipairs(tableOrEmpty(savedEconomy.watchlist)) do
    local name = RAC.CleanText(value, 72)
    if name and prices[name] == nil then
        prices[name] = RAC.ReadCopper(tableOrEmpty(saved.prices)[name])
    end
end

RAC.Data = {
    settings = {
        showNotifications = preferences.showNotifications ~= false,
        compactMode = preferences.compactMode == true,
        launcherX = RAC.ReadInteger(preferences.launcherX, 0, 32768),
        launcherY = RAC.ReadInteger(preferences.launcherY, 0, 32768)
    },
    farm = {
        sheepMinutes = duration(farm.sheepMinutes, RAC.Config.sheepMinutes),
        cropMinutes = duration(farm.cropMinutes, RAC.Config.cropMinutes),
        sheepDue = RAC.ReadInteger(farm.sheepDue, 0, MAX_TIMESTAMP) or 0,
        cropDue = RAC.ReadInteger(farm.cropDue, 0, MAX_TIMESTAMP) or 0,
        sheepReady = farm.sheepReady == true,
        cropReady = farm.cropReady == true,
        wool = count(farm.wool),
        sheepReminders = sheepReminders(farm.sheepReminders),
        cropReminders = cropReminders(farm.cropReminders)
    },
    manualCatches = count(saved.manualCatches),
    trade = {
        runs = count(trade.runs),
        profitCopper = RAC.ReadCopper(trade.profitCopper, true) or 0,
        lastRoute = RAC.CleanText(trade.lastRoute, 72)
    },
    recipe = {
        name = RAC.CleanText(recipe.name, 72) or RAC.CleanText(defaultRecipe.name, 72) or "New recipe",
        materialCostCopper = RAC.ReadCopper(recipe.materialCostCopper) or RAC.ReadCopper(defaultRecipe.materialCostCopper) or 0,
        laborCostCopper = RAC.ReadCopper(recipe.laborCostCopper) or RAC.ReadCopper(defaultRecipe.laborCostCopper) or 0,
        saleValueCopper = RAC.ReadCopper(recipe.saleValueCopper) or RAC.ReadCopper(defaultRecipe.saleValueCopper) or 0,
        labor = RAC.ReadInteger(recipe.labor, 1, 10000000),
        minutes = RAC.ReadInteger(recipe.minutes, 1, 525600)
    },
    reviews = reviews,
    notes = notes,
    inventory = inventory,
    prices = prices,
    records = tableOrEmpty(saved.records),
    history = tableOrEmpty(saved.history),
    manualUpdates = tableOrEmpty(saved.manualUpdates),
    economy = tableOrEmpty(saved.economy)
}

local saveFailed = false

function RAC.Save()
    if not canSave then
        return false
    end
    local nextIndex = active == 1 and 2 or 1
    local snapshot = { schema = 2, revision = revision + 1 }
    for key, value in pairs(RAC.Data) do
        snapshot[key] = value
    end
    local ok, result = RAC.SafeCall(ADDON, "SaveData", SAVE_KEYS[nextIndex], snapshot)
    saveFailed = not ok or result == false
    if not saveFailed then
        active, revision = nextIndex, snapshot.revision
    end
    return not saveFailed
end

function RAC.StorageMessage()
    if saveFailed then
        return "Last save failed. This session still has your changes."
    end
    if not canSave then
        return "Client storage unavailable. Changes last for this session."
    end
    return "Uses ArcheRage addon storage."
end
