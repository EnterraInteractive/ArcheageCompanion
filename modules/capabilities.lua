-- Read-only API allowlist. See docs/API.md for the evidence behind these calls.
local Capabilities = {
    providers = {
        notifications = { api = { CHAT = { "DispatchChatMessage" } }, events = {} },
        character = {
            api = {
                UNIT = { "GetUnitId", "UnitName", "UnitLevel", "UnitClass", "GetTargetAbilityTemplates" },
                LOCALE = { "LocalizeUiText" }
            },
            events = { "LEVEL_CHANGED", "UNIT_NAME_CHANGED", "ABILITY_CHANGED" }
        },
        proficiency = { api = { ABILITY = { "GetAllMyActabilityInfos" } }, events = { "ACTABILITY_EXPERT_CHANGED" } },
        labor = { api = {}, events = { "CHAT_MESSAGE" } },
        gear = {
            api = { EQUIPMENT = { "GetEquippedItemType", "GetEquippedItemTooltipInfo" }, UNIT = { "UnitGearScore" } },
            events = { "UNIT_EQUIPMENT_CHANGED" }
        },
        inventory = {
            api = { BAG = { "GetBagNumSlots", "GetBagItemInfo" } },
            events = { "BAG_UPDATE", "ADDED_ITEM", "REMOVED_ITEM", "BAG_ITEM_CONFIRMED" }
        },
        fishing = {
            api = { UNIT = { "GetTargetUnitId", "GetCurrentZoneGroup", "UnitBuffCount", "UnitBuff" } },
            events = { "BUFF_UPDATE", "TARGET_CHANGED", "MODE_ACTIONS_UPDATE", "ENTERED_WORLD" }
        },
        farming = {
            api = {},
            events = { "SPELLCAST_START", "SPELLCAST_SUCCEEDED", "SPELLCAST_STOP",
                "ACTABILITY_EXPERT_CHANGED", "ADDED_ITEM", "BAG_UPDATE", "LEAVING_WORLD_STARTED" }
        },
        market = {
            api = { AUCTION = { "GetSearchedItemCount", "GetSearchedItemInfo" } },
            events = { "AUCTION_ITEM_SEARCHED" }
        },
        recipe = {
            api = { CRAFT = { "GetCraftBaseInfo", "GetCraftMaterialInfo", "GetCraftProductInfo", "GetCraftTypeByItemType" } }, events = {}
        },
        location = {
            api = { UNIT = { "GetCurrentZoneGroup" }, STORE = { "GetProductionZoneGroups" } },
            events = { "ENTER_ANOTHER_ZONEGROUP", "UPDATE_ZONE_INFO" }
        },
        craftActivity = { api = {}, events = { "CRAFT_STARTED", "CRAFT_ENDED", "CRAFT_FAILED" } },
        trade = { api = {}, events = { "SPECIALTY_RATIO_BETWEEN_INFO" } },
        tradeActivity = { api = {}, events = { "SELL_SPECIALTY", "SELL_SPECIALTY_CONTENT_INFO" } }
    },
    pages = {
        home = {
            data = { "character", "labor", "proficiency" }, source = "Character, labor and proficiencies from the game",
            missing = "Labor uses English system notices with a total. Check the HUD for the current balance, caps and separate pools.",
            manual = "Check the game HUD between labor notices."
        },
        fishing = {
            data = { "fishing" }, source = "Target and fishing effects from the game",
            missing = "Catch result and weight.",
            manual = "Use the suggested skill yourself. Log a catch adds to your catch count."
        },
        farming = {
            data = { "farming" }, source = "Shearing and Wool received from the game",
            missing = "Crop planting and exact pen recovery times.",
            manual = "Set reminder lengths and start crop timers when you plant."
        },
        trade = {
            data = { "trade", "tradeActivity", "location", "inventory", "market" }, source = "Folio105 and game observations",
            reference = "Folio105 payout and material tables",
            missing = "The game reports demand by pack and leaves out the destination. Fees and actual payouts are unavailable.",
            manual = "Log a delivery to keep your actual profit and trip time."
        },
        crafting = {
            data = { "recipe", "craftActivity" }, source = "Game recipes and crafting activity",
            missing = "The exact materials used by a particular craft.",
            manual = "Enter any missing prices or production time for an estimate."
        },
        gear = {
            data = { "gear" }, automatic = true, source = "Equipped item details from the game",
            missing = "Upgrade prediction and upgrade history.",
            manual = "Mark items on your own review checklist."
        },
        atlas = {
            data = { "location" }, automatic = true, source = "Current game zone",
            missing = "Precise coordinates and persistent map pins.",
            manual = "Optional personal notes."
        },
        inventory = {
            data = { "inventory" }, automatic = true, source = "Main bag quantities from the game",
            missing = "Warehouse, mail and the reason each bag quantity changed.",
            manual = "Add a category note if you want one."
        },
        market = {
            data = { "market" }, source = "Buyout prices in Auction House searches you open",
            missing = "Unseen auctions and completed sale prices.",
            manual = "Save a price yourself when you need a reference and have no listing."
        },
        settings = {
            data = {}, source = "Preferences you set",
            missing = "Saving depends on the game's addon storage.",
            manual = "Choose notifications and window settings."
        }
    },
    methods = {},
    results = {},
    calls = {}
}
RAC.Capabilities = Capabilities

function Capabilities:Import()
    local namespaces = {}
    for _, provider in pairs(self.providers) do
        for namespace, methods in pairs(provider.api) do
            local allowed = namespaces[namespace] or {}
            for _, method in ipairs(methods) do
                allowed[method] = true
            end
            namespaces[namespace] = allowed
        end
    end
    for namespace, allowed in pairs(namespaces) do
        local definition = API_TYPE[namespace]
        if definition then
            local ok, imported = RAC.SafeCall(ADDON, "ImportAPI", definition.id)
            if ok and imported ~= false then
                self.methods[namespace] = allowed
            end
        end
    end
end

function Capabilities:Has(namespace, method)
    local object = self.methods[namespace] and _G[API_TYPE[namespace].apiname]
    return object and self.methods[namespace][method] and type(object[method]) == "function"
end

function Capabilities:Read(namespace, method, ...)
    if not self:Has(namespace, method) then
        return false
    end
    local key = namespace .. "." .. method
    local previous = self.calls[key]
    if previous and previous.retryAt and RAC.Events.now < previous.retryAt then
        return false
    end
    local ok, value, other, extra = RAC.SafeCall(_G[API_TYPE[namespace].apiname], method, ...)
    self.calls[key] = { ok = ok, retryAt = not ok and (RAC.Events.now + 5000) or nil }
    return ok, value, other, extra
end

function Capabilities:Report(key, at, source, partial)
    self.results[key] = { at = at, source = source, partial = partial }
end

local dataNames = {
    character = "character", labor = "labor", proficiency = "proficiencies", gear = "equipment",
    inventory = "bag items", fishing = "fishing cues", farming = "shearing receipts", market = "auction results",
    recipe = "recipes", craftActivity = "craft events", trade = "specialty ratios", tradeActivity = "trade events",
    location = "zone"
}

function Capabilities:PageInfo(key)
    local spec = self.pages[key]
    local live, lastRead, partial
    local prior
    local missing = {}
    for _, dataset in ipairs(spec.data) do
        local result = self.results[dataset]
        if result then
            if not lastRead or result.at >= lastRead then
                lastRead = result.at
                live = result.source
            end
            partial = partial or result.partial
        else
            partial = true
            missing[#missing + 1] = dataNames[dataset] or dataset
        end
        local stored = RAC.Records:GetEntry(dataset)
        if stored and (not prior or stored.at > prior.at) then
            prior = stored
        end
    end

    local manualAt = RAC.Records:GetManualTime(key)
    local at = lastRead or (prior and prior.at) or manualAt
    local state = live and "Partial" or "Manual"
    if live and not partial and spec.automatic then
        state = "Automatic"
    elseif prior or spec.reference then
        state = "Partial"
    end
    local source = live or (prior and ("Saved " .. prior.source)) or spec.reference
        or (#spec.data > 0 and "No game observation yet" or spec.source)
    return {
        mode = state,
        source = source,
        summary = (live or prior) and spec.source or source,
        reference = spec.reference ~= source and spec.reference or nil,
        updated = at and os.date("%m/%d %H:%M:%S", at) or "Waiting for the first update",
        missing = spec.missing,
        waiting = #missing > 0 and table.concat(missing, ", ") or nil,
        manual = spec.manual
    }
end
