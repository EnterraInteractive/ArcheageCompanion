local autoActions = { "Next recipe", "Next ingredient", "Enter an estimate" }
local Crafting = { actions = autoActions, ingredientIndex = 1 }
RAC.Modules.crafting = Crafting

local economy = RAC.Economy

function Crafting:Values()
    local recipe = RAC.Data.recipe
    return { recipe.name, recipe.materialCostCopper, recipe.laborCostCopper,
        recipe.saleValueCopper, recipe.labor or "", recipe.minutes or "" }
end

function Crafting:SelectedRecipe()
    return (self.selected and economy:GameRecipe(self.selected)) or economy:GameRecipe()
end

local function bagQuantity(ingredient)
    local snapshot = RAC.Records:Get("inventory")
    local items = snapshot.items
    if type(items) ~= "table" then return nil, false end
    local complete = snapshot.totalSlots ~= nil and snapshot.totalSlots == snapshot.scannedSlots
        and (snapshot.unknownSlots or 0) == 0
    if ingredient.itemType then
        local item = items["id:" .. ingredient.itemType]
        local quantity = type(item) == "table" and RAC.ReadInteger(item.quantity, 0, RAC.MAX_COUNT)
        if quantity ~= nil then return quantity, complete end
        return complete and 0 or nil, complete
    end
    local result
    for _, item in pairs(items) do
        if type(item) == "table" and item.name == ingredient.name then
            if result ~= nil then return nil, false end
            result = RAC.ReadInteger(item.quantity, 0, RAC.MAX_COUNT)
        end
    end
    return result ~= nil and result or (complete and 0 or nil), complete
end

function Crafting:GetText()
    if self.manual then
        local recipe = RAC.Data.recipe
        local estimate = economy:Estimate(recipe.saleValueCopper, recipe.materialCostCopper,
            recipe.laborCostCopper, recipe.labor, recipe.minutes)
        return string.format("Manual estimate for %s. Cost %s. Net %s.\nPer labor: %s  |  Per hour: %s",
            recipe.name, RAC.FormatGold(estimate.cost), RAC.FormatGold(estimate.net),
            economy:FormatRate(estimate.perLabor), economy:FormatRate(estimate.perHour))
    end

    local lines = {}
    local recipe = self:SelectedRecipe()
    if recipe then
        local total = #economy:GameRecipes()
        lines[#lines + 1] = string.format("Game recipe: %s x%d", recipe.name, recipe.produced)
        lines[#lines + 1] = string.format("%d recipe(s) found  |  %d ingredients  |  Labor: %s",
            total, #recipe.ingredients, tostring(recipe.labor or "unknown"))
        if #recipe.ingredients > 0 then
            local index = (self.ingredientIndex - 1) % #recipe.ingredients + 1
            local ingredient = recipe.ingredients[index]
            local quantity = bagQuantity(ingredient)
            lines[#lines + 1] = string.format("Requires %d %s (%d/%d)", ingredient.quantity, ingredient.name,
                index, #recipe.ingredients)
            if quantity ~= nil then
                local missing = math.max(0, ingredient.quantity - quantity)
                lines[#lines + 1] = string.format("In bag: %d  |  Short: %d", quantity, missing)
            else
                lines[#lines + 1] = "Ingredient quantity unavailable or bag scan incomplete."
            end
            local snapshot = RAC.Records:Get("inventory")
            local complete = snapshot.totalSlots ~= nil and snapshot.totalSlots == snapshot.scannedSlots
                and (snapshot.unknownSlots or 0) == 0
            if complete then
                local batches
                for _, material in ipairs(recipe.ingredients) do
                    local owned = bagQuantity(material)
                    if owned == nil then
                        batches = nil
                        break
                    end
                    local possible = math.floor(owned / material.quantity)
                    batches = batches and math.min(batches, possible) or possible
                end
                if batches ~= nil then
                    lines[#lines + 1] = string.format("Craftable from bag: %d batch(es) / %d output",
                        batches, batches * recipe.produced)
                end
            else
                lines[#lines + 1] = "Craftable batch count withheld: bag scan is incomplete."
            end
        end
        local estimate = economy:AutoPriceRecipe(recipe)
        if estimate then
            lines[#lines + 1] = "Estimated net from reference prices: " .. RAC.FormatGold(estimate.net)
            lines[#lines + 1] = "Estimated per labor: " .. economy:FormatRate(estimate.perLabor)
        else
            lines[#lines + 1] = "Search the Auction House for the product and its ingredients to estimate profit."
        end
    else
        lines[#lines + 1] = "Recipes appear here when Companion recognizes an item in your bag or Auction House results."
    end
    local bestName, best, origin = economy:BestRecipe("net")
    if best then
        lines[#lines + 1] = "Best net estimate: " .. bestName .. " " .. RAC.FormatGold(best.net) .. " (" .. origin .. ")"
    end
    local activity = RAC.Records:Get("craftActivity")
    if type(activity.label) == "string" then
        local elapsed = RAC.ReadInteger(activity.elapsed, 0, RAC.MAX_COUNT)
        lines[#lines + 1] = "Last game activity: " .. activity.label
            .. (elapsed and (" after " .. RAC.FormatDuration(elapsed)) or "")
    end
    return table.concat(lines, "\n")
end

function Crafting:Action(index, values)
    if not self.manual then
        if index == 3 then
            self.manual = true
            self.fields = { "Recipe name or craft ID", "Materials (copper)", "Other costs (copper)",
                "Sale value (copper)", "Labor points (optional)", "Minutes (optional)" }
            self.actions = { "Save Estimate", "Read Craft ID", "Back to Recipes" }
            return false, true
        end
        local current = self:SelectedRecipe()
        if index == 2 then
            if current and #current.ingredients > 0 then
                self.ingredientIndex = self.ingredientIndex % #current.ingredients + 1
            end
            return
        end
        local recipes = economy:GameRecipes()
        for index, recipe in ipairs(recipes) do
            if current and recipe.craftType == current.craftType then
                self.selected = recipes[index % #recipes + 1].craftType
                self.ingredientIndex = 1
                return
            end
        end
        return
    end

    if index == 3 then
        self.manual, self.fields, self.actions = false, nil, autoActions
        return false, true
    end
    if index == 2 then
        local craftType = RAC.ReadInteger(values[1], 1, RAC.MAX_COUNT)
        if not craftType then
            RAC.SetStatus("Enter the numeric craft ID in the first field.", "error")
            return
        end
        if economy:ReadRecipe(craftType) then
            self.selected, self.ingredientIndex = craftType, 1
            self.manual, self.fields, self.actions = false, nil, autoActions
            RAC.SetStatus("Game recipe recorded.")
            return false, true
        end
        RAC.SetStatus("That recipe was unavailable through this client's craft API.", "error")
        return
    end

    local name = RAC.CleanText(values[1], 72)
    local materials = RAC.ReadCopper(values[2])
    local extraCost = RAC.ReadCopper(values[3])
    local sale = RAC.ReadCopper(values[4])
    local labor = RAC.ReadInteger(values[5], 1, 10000000)
    local minutes = RAC.ReadInteger(values[6], 1, 525600)
    if not name or not materials or not extraCost or not sale then
        RAC.SetStatus("Enter a recipe name and whole, nonnegative copper amounts.", "error")
        return
    end
    if (values[5]:find("%S") and not labor) or (values[6]:find("%S") and not minutes) then
        RAC.SetStatus("Enter whole labor points and minutes, or leave them blank.", "error")
        return
    end
    local recipe = {
        name = name, materialCostCopper = materials, laborCostCopper = extraCost,
        saleValueCopper = sale, labor = labor, minutes = minutes
    }
    RAC.Data.recipe = recipe
    economy:SaveManualRecipe(recipe)
    RAC.SetStatus("Recipe estimate saved.")
    return true
end
