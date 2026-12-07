local Farming = {
    fields = { "Sheep reminder (minutes)", "Crop reminder (minutes)", "Crop name" },
    actions = { "Start sheep timer", "Start crop timer", "Log wool manually" }
}
RAC.Modules.farming = Farming

local timers = {
    { name = "Sheep pen", minutes = "sheepMinutes", due = "sheepDue", ready = "sheepReady" },
    { name = "Crop", minutes = "cropMinutes", due = "cropDue", ready = "cropReady" }
}

function Farming:Values()
    return { RAC.Data.farm.sheepMinutes, RAC.Data.farm.cropMinutes, "Crop" }
end

local function timerText(timer, now)
    local data = RAC.Data.farm
    local due = data[timer.due]
    if due > 0 then
        return due <= now and "Ready" or (RAC.FormatDuration(due - now) .. " left")
    end
    return data[timer.ready] and "Ready" or "Not running"
end

function Farming:ReminderTimes(now)
    local count, first, last = 0, nil, nil
    for _, reminder in ipairs(RAC.Data.farm.sheepReminders) do
        if reminder.due > now then
            count = count + reminder.count
            first = math.min(first or reminder.due, reminder.due)
            last = math.max(last or reminder.due, reminder.due)
        end
    end
    return count, first, last
end

function Farming:GetText()
    local now = os.time()
    local data = RAC.Data.farm
    local lines = {}
    local observed = RAC.Records:Get("farming")
    local harvests = RAC.ReadInteger(observed.harvests, 0, RAC.MAX_COUNT)
    if not harvests or harvests == 0 then
        lines[#lines + 1] = "Shear a sheep pen in game to start an automatic reminder and record the Wool you receive."
    end
    if harvests and harvests > 0 then
        local wool = RAC.ReadInteger(observed.wool, 0, RAC.MAX_COUNT) or 0
        lines[#lines + 1] = string.format("Detected shearings: %d   |   Wool received: %d", harvests, wool)
        lines[#lines + 1] = string.format("Average Wool per shearing: %.1f", math.floor(wool / harvests * 10 + 0.5) / 10)
        local history = RAC.Data.history.farming
        local receipt = type(history) == "table" and history[#history]
        local lastWool = type(receipt) == "table" and type(receipt.value) == "table"
            and RAC.ReadInteger(receipt.value.wool, 1, RAC.MAX_COUNT)
        local receivedAt = lastWool and RAC.ReadInteger(receipt.at, 1, 32503680000)
        if receivedAt then
            lines[#lines + 1] = string.format("Last shearing  +%d Wool  |  %s", lastWool, os.date("%m/%d %H:%M", receivedAt))
        end
        local value = RAC.Economy:SheepWoolValue(harvests, wool)
        if value then
            lines[#lines + 1] = "Estimated Wool value per shearing: " .. RAC.FormatGold(value)
        end
        local outstanding, first, last = self:ReminderTimes(now)
        if outstanding > 0 then
            local range = RAC.FormatDuration(first - now)
            if last > first then range = range .. " to " .. RAC.FormatDuration(last - now) end
            lines[#lines + 1] = string.format("%d automatic %s due in %s (estimate).",
                outstanding, outstanding == 1 and "reminder" or "reminders", range)
        else
            lines[#lines + 1] = "No automatic sheep reminders are running."
        end
    end
    lines[#lines + 1] = ""
    lines[#lines + 1] = "Manual timers"
    lines[#lines + 1] = "Sheep pen: " .. timerText(timers[1], now)
    if data.cropDue > 0 or data.cropReady then
        lines[#lines + 1] = "Legacy crop timer: " .. timerText(timers[2], now)
    end
    if #data.cropReminders > 0 then
        lines[#lines + 1] = "Named crop timers"
        for index, reminder in ipairs(data.cropReminders) do
            if index > 8 then
                lines[#lines + 1] = string.format("%d more crop timers", #data.cropReminders - 8)
                break
            end
            local state = reminder.ready and "Ready"
                or (reminder.due > now and (RAC.FormatDuration(reminder.due - now) .. " left") or "Ready")
            lines[#lines + 1] = reminder.name .. ": " .. state
        end
    end
    if data.wool > 0 then lines[#lines + 1] = "Manual wool harvests logged: " .. data.wool end
    return table.concat(lines, "\n")
end

function Farming:CheckTimers(now)
    local data = RAC.Data.farm
    local changed = false
    for _, timer in ipairs(timers) do
        if data[timer.due] > 0 and data[timer.due] <= now then
            data[timer.due] = 0
            data[timer.ready] = true
            changed = true
            RAC.Notify(timer.name .. " timer is ready.")
        end
    end
    for _, reminder in ipairs(data.cropReminders) do
        if not reminder.ready and reminder.due > 0 and reminder.due <= now then
            reminder.due, reminder.ready = 0, true
            changed = true
            RAC.Notify("Crop timer ready: " .. reminder.name .. ".")
        end
    end
    local dueCount = 0
    for index = #data.sheepReminders, 1, -1 do
        local reminder = data.sheepReminders[index]
        if reminder.due <= now then
            dueCount = dueCount + reminder.count
            table.remove(data.sheepReminders, index)
        end
    end
    if dueCount > 0 then
        RAC.Notify(string.format("Sheep reminders due: %d (estimated from shearing).", dueCount))
        changed = true
    end
    return changed
end

-- Accept only normalized results from the game event adapter.
function Farming:RecordShearing(wool, collectedAt, source)
    local observed = RAC.Records:Get("farming")
    local function increment(field, by)
        local previous = RAC.ReadInteger(observed[field], 0, RAC.MAX_COUNT) or 0
        return math.min(RAC.MAX_COUNT, previous + by)
    end
    local data = RAC.Data.farm
    local due = collectedAt + data.sheepMinutes * 60
    local reminders = data.sheepReminders
    local last = reminders[#reminders]
    if last and last.due == due then
        last.count = last.count + 1
    else
        reminders[#reminders + 1] = { due = due, count = 1 }
        if #reminders > 256 then
            table.remove(reminders, 1)
        end
    end
    RAC.Records:Log("farming", source, { wool = wool, reminderDue = due }, 120)
    RAC.Records:Put("farming", source, {
        harvests = increment("harvests", 1),
        wool = increment("wool", wool)
    }, true)
    RAC.Records:Commit()
    RAC.Notify(string.format("Wool +%d. Sheep reminder set for %s.", wool, RAC.FormatDuration(data.sheepMinutes * 60)))
end

function Farming:Action(index, values)
    local data = RAC.Data.farm
    if index == 3 then
        data.wool = math.min(RAC.MAX_COUNT, data.wool + 1)
        RAC.SetStatus("Wool harvest logged.")
        return true
    end

    local minutes = RAC.ReadInteger(values[index], 1, 10080)
    if not minutes then
        RAC.SetStatus("Enter a whole number of minutes from 1 to 10,080.", "error")
        return
    end
    if index == 2 then
        local name = RAC.CleanText(values[3], 40) or "Crop"
        local key = name:lower()
        local selected
        for _, reminder in ipairs(data.cropReminders) do
            if reminder.name:lower() == key then selected = reminder; break end
        end
        if selected then
            selected.due, selected.ready = os.time() + minutes * 60, false
        else
            if #data.cropReminders >= 20 then
                RAC.SetStatus("Crop timer list is full (20).", "error")
                return
            end
            data.cropReminders[#data.cropReminders + 1] = {
                name = name, due = os.time() + minutes * 60, ready = false
            }
        end
        RAC.SetStatus(name .. " crop timer started.")
        return true
    end
    local timer = timers[1]
    data[timer.minutes] = minutes
    data[timer.due] = os.time() + minutes * 60
    data[timer.ready] = false
    RAC.SetStatus(timer.name .. " timer started.")
    return true
end


-- Live r650863 harvest trace. Confirm a local cast and its proficiency event,
-- then reconcile its receipt amounts with Wool item IDs in the shared bag read.
local events = RAC.Events
local activeCast, pending
-- The live bag scan identified Wool as 8053 on this client.
local WOOL = 8053
local FARM_PROFICIENCY_ID = 5
local CAPTURED_RECEIPT_KIND = 9
local RECEIPT_WINDOW_MS = 750

local function recentHarvest()
    if pending and events.now - pending.completedMs <= RECEIPT_WINDOW_MS then
        return pending
    end
    pending = nil
end

local handlers = {}
function handlers.SPELLCAST_START(_, duration, unit)
    if unit ~= "player" then
        return
    end
    duration = RAC.ReadInteger(duration, 1, 120000)
    activeCast = duration and { deadline = events.now + duration + 3000 } or nil
    pending = nil
end

function handlers.SPELLCAST_SUCCEEDED(unit)
    if unit == "player" and activeCast then
        if events.now <= activeCast.deadline then
            pending = { completedMs = events.now, collectedAt = os.time(), receipts = {} }
        end
        activeCast = nil
    end
end

function handlers.SPELLCAST_STOP(unit)
    if unit == "player" then
        activeCast = nil
    end
end

function handlers.ACTABILITY_EXPERT_CHANGED(proficiency, _, change, total)
    local transaction = recentHarvest()
    if transaction and tonumber(proficiency) == FARM_PROFICIENCY_ID
        and RAC.ReadInteger(change, 0, RAC.MAX_COUNT) and RAC.ReadInteger(total, 0, RAC.MAX_COUNT) then
        transaction.proficiency = true
    end
end

function handlers.ADDED_ITEM(link, amount, kind, text)
    local transaction = recentHarvest()
    amount = RAC.ReadInteger(amount, 1, RAC.MAX_COUNT)
    if transaction and transaction.proficiency and amount and tonumber(kind) == CAPTURED_RECEIPT_KIND
        and type(link) == "string" and type(text) == "string" then
        transaction.receipts[amount] = (transaction.receipts[amount] or 0) + 1
    end
end

function handlers.BAG_UPDATE(bag, slot)
    local transaction = recentHarvest()
    slot = RAC.ReadInteger(slot, 1, 3000)
    if transaction and slot and tonumber(bag) == 1 then
        transaction.bagChanged = true
    end
end

function handlers.LEAVING_WORLD_STARTED()
    activeCast, pending = nil, nil
end

local function readQuantity(snapshot, itemType)
    local item = snapshot.items["id:" .. itemType]
    return item and item.quantity or 0
end

events:Listen("farming", RAC.Capabilities.providers.farming.events, function(event, ...)
    handlers[event](...)
end)
events:Subscribe("inventorySnapshot", "farming", function(before, after)
    local transaction = recentHarvest()
    if not transaction or not transaction.proficiency or not transaction.bagChanged or not before
        or before.scannedSlots ~= after.scannedSlots then
        return
    end
    local gained = readQuantity(after, WOOL) - readQuantity(before, WOOL)
    if gained > 0 and transaction.receipts[gained] then
        pending = nil
        Farming:RecordShearing(gained, transaction.collectedAt, "Matched player cast and Wool receipt")
    end
end)
