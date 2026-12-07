local Gear = { actions = { "Mark reviewed", "Next Review Slot", "Next Equipped Item" }, index = 1, equippedIndex = 1 }
RAC.Modules.gear = Gear

local slots = RAC.Config.gearSlots

function Gear:ActionLabel(index)
    if index == 1 and RAC.Data.reviews[slots[self.index]] then return "Mark to review" end
    return self.actions[index]
end

local function equippedItems()
    local snapshot = RAC.Records:Get("gear")
    local items = {}
    for _, item in pairs(type(snapshot.items) == "table" and snapshot.items or {}) do
        if type(item) == "table" and RAC.CleanText(item.name, 112) then items[#items + 1] = item end
    end
    table.sort(items, function(a, b) return a.name < b.name end)
    return snapshot, items
end

function Gear:GetText()
    local snapshot, items = equippedItems()
    local lines = {}
    if #items > 0 then
        local selected = (self.equippedIndex - 1) % #items + 1
        local item = items[selected]
        lines[#lines + 1] = string.format("Equipped item %d of %d", selected, #items)
        lines[#lines + 1] = item.name
        if item.grade then lines[#lines + 1] = "Item grade: " .. item.grade end
        if item.itemType then lines[#lines + 1] = "Item type: " .. item.itemType end
        local score = RAC.ReadInteger(snapshot.score, 0, RAC.MAX_COUNT)
        if score then lines[#lines + 1] = "Gear score: " .. score end
        local stats = {}
        for stat, value in pairs(type(item.modifiers) == "table" and item.modifiers or {}) do
            if RAC.CleanText(stat, 72) and type(value) == "number" then
                stats[#stats + 1] = string.format("%s %g", stat, value)
            end
        end
        table.sort(stats)
        for index = 1, math.min(6, #stats) do lines[#lines + 1] = stats[index] end
    else
        lines[#lines + 1] = "Equipped items will appear when the game reports them."
    end
    local reviewed = 0
    for _, slot in ipairs(slots) do
        if RAC.Data.reviews[slot] then reviewed = reviewed + 1 end
    end
    local changes = RAC.Data.history.gearChanges
    if type(changes) == "table" and #changes > 0 then
        lines[#lines + 1] = ""
        lines[#lines + 1] = "Recent equipment progression"
        local first = math.max(1, #changes - 2)
        for changeIndex = #changes, first, -1 do
            local entry = changes[changeIndex]
            local at = type(entry) == "table" and RAC.ReadInteger(entry.at, 1, 32503680000)
            local value = type(entry) == "table" and type(entry.value) == "table" and entry.value
            local entries = type(value) == "table" and value.changes or nil
            if type(entries) == "table" then
                if at then lines[#lines + 1] = os.date("%m/%d %H:%M", at) end
                for index = 1, math.min(3, #entries) do
                    local change = entries[index]
                    if type(change) == "table" then
                        lines[#lines + 1] = string.format("Slot %s: %s -> %s",
                            tostring(change.slot or "?"), tostring(change.from or "Unknown"),
                            tostring(change.to or "Unknown"))
                        if change.fromGrade ~= change.toGrade and change.toGrade then
                            lines[#lines + 1] = string.format("  Grade: %s -> %s",
                                tostring(change.fromGrade or "none"), tostring(change.toGrade))
                        end
                        if change.statsChanged then lines[#lines + 1] = "  Equipment stats changed" end
                    end
                end
                if value.oldScore and value.newScore and value.oldScore ~= value.newScore then
                    lines[#lines + 1] = string.format("Gear score: %d -> %d", value.oldScore, value.newScore)
                end
            end
        end
    end
    local slot = slots[self.index]
    lines[#lines + 1] = ""
    lines[#lines + 1] = string.format("Manual reviews: %d of %d", reviewed, #slots)
    lines[#lines + 1] = "> " .. slot .. "  |  " .. (RAC.Data.reviews[slot] and "Reviewed" or "To review")
    return table.concat(lines, "\n")
end

function Gear:Action(index)
    if index == 2 then
        self.index = self.index % #slots + 1
        return
    elseif index == 3 then
        local _, items = equippedItems()
        if #items > 0 then self.equippedIndex = self.equippedIndex % #items + 1 end
        return
    end
    local slot = slots[self.index]
    local reviewed = not RAC.Data.reviews[slot]
    RAC.Data.reviews[slot] = reviewed or nil
    RAC.SetStatus(reviewed and (slot .. " marked reviewed.") or (slot .. " marked to review."))
    return true
end
