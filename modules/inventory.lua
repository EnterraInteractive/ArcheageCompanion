local Inventory = { actions = { "Add Note", "Next Category", "Next Bag Item" }, index = 1, bagIndex = 1 }
RAC.Modules.inventory = Inventory

local categories = RAC.Config.inventoryCategories

function Inventory:GetText()
    local lines = {}
    local snapshot = RAC.Records:Get("inventory")
    if type(snapshot.items) == "table" then
        local items = {}
        for key, item in pairs(snapshot.items) do
            if type(item) == "table" and type(item.quantity) == "number" then
                items[#items + 1] = { key = key, name = RAC.CleanText(item.name, 112) or tostring(key), quantity = item.quantity }
            end
        end
        table.sort(items, function(a, b) return a.name < b.name end)
        self.bagIndex = #items > 0 and ((self.bagIndex - 1) % #items + 1) or 1
        local item = items[self.bagIndex]
        local change = RAC.Records:Get("inventoryChange")
        if item then
            local delta = type(change.items) == "table" and change.items[item.key]
            local net = type(delta) == "table" and RAC.ReadInteger(delta.net, -RAC.MAX_COUNT, RAC.MAX_COUNT)
            lines[#lines + 1] = string.format("Bag item %d/%d: %s x%d", self.bagIndex, #items, item.name, item.quantity)
                .. (net and string.format(" (%+d at last change)", net) or "")
        else
            lines[#lines + 1] = "Your bag has no items Companion can list."
        end
        if type(snapshot.scannedSlots) == "number" and (snapshot.totalSlots == nil or (snapshot.unknownSlots or 0) > 0) then
            lines[#lines + 1] = string.format("Quantities from %d readable bag slots.", snapshot.scannedSlots)
        end
        if type(change.added) == "number" and type(change.removed) == "number" then
            lines[#lines + 1] = string.format("Last bag change: +%d / -%d units", change.added, change.removed)
        end
    else
        lines[#lines + 1] = "Bag quantities will appear when the game reports them."
    end
    lines[#lines + 1] = ""
    lines[#lines + 1] = "Your inventory notes"
    for index, category in ipairs(categories) do
        local pointer = index == self.index and "> " or "   "
        lines[#lines + 1] = string.format("%s%s: %d", pointer, category, RAC.Data.inventory[category])
    end
    return table.concat(lines, "\n")
end

function Inventory:Action(index)
    if index == 3 then
        self.bagIndex = self.bagIndex + 1
        return
    end
    if index == 2 then
        self.index = self.index % #categories + 1
        return
    end
    local category = categories[self.index]
    local counts = RAC.Data.inventory
    counts[category] = math.min(RAC.MAX_COUNT, counts[category] + 1)
    RAC.SetStatus("Inventory note added under " .. category .. ".")
    return true
end
