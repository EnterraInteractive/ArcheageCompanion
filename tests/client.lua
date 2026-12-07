-- Small model of the ArcheRage API calls this addon uses.
local Client = {}

local function copy(value)
    if type(value) ~= "table" then
        return value
    end
    local result = {}
    for key, field in pairs(value) do
        result[key] = copy(field)
    end
    return result
end

local style = {
    SetFontSize = function(_, size) assert(type(size) == "number") end,
    SetColorByKey = function(_, key) assert(type(key) == "string") end,
    SetColor = function() end,
    SetAlign = function(_, alignment) assert(alignment ~= nil) end
}

local Widget = {}
Widget.__index = Widget
local function newWidget(kind)
    return setmetatable({
        kind = kind, style = style, text = "", visible = false,
        children = {}, handlers = {}, events = {}
    }, Widget)
end

function Widget:CreateChildWidget(kind, name)
    assert(self.kind == "window" or self.kind == "button")
    assert(kind == "label" or kind == "textbox" or kind == "editboxmultiline" or kind == "button", kind)
    assert(not self.children[name], name)
    self.children[name] = newWidget(kind)
    return self.children[name]
end

function Widget:CreateDrawable()
    return newWidget("drawable")
end

function Widget:CreateIconDrawable(layer)
    assert(layer == "artwork")
    self.icon = newWidget("drawable")
    return self.icon
end

function Widget:AddTexture(path)
    self.texture = path
end

function Widget:SetColor(...) self.color = { ... } end
function Widget:EnablePick(enabled) self.pick = enabled end

function Widget:SetVisible(visible)
    self:Show(visible)
end

function Widget:GetOffset()
    return self.x, self.y
end

function Widget:StartMoving()
    self.moving = true
end

function Widget:StopMovingOrSizing()
    self.moving = false
end

function Widget:CreateColorDrawable()
    return newWidget("drawable")
end

function Widget:SetText(value)
    assert(type(value) == "string")
    self.text = value
end

function Widget:GetText()
    return self.text
end

function Widget:SetExtent(width, height)
    assert(width > 0 and height > 0)
    self.width, self.height = width, height
end

function Widget:AddAnchor(_, _, x, y)
    self.x, self.y = x, y
end

function Widget:RemoveAllAnchors() end
function Widget:Clickable() end
function Widget:EnableDrag() end
function Widget:SetStyle() end
function Widget:SetCloseOnEscape() end
function Widget:SetDeletedHandler() end
function Widget:SetAutoWordwrap() end
function Widget:SetMaxTextLength() end
function Widget:SetCursorColorByColorKey() end

function Widget:Show(visible)
    assert(type(visible) == "boolean")
    self.visible = visible
end

function Widget:IsVisible()
    return self.visible
end

function Widget:SetHandler(event, handler)
    self.handlers[event] = handler
end

function Widget:RegisterEvent(event)
    if self.rejectedEvents and self.rejectedEvents[event] then
        return false
    end
    self.events[event] = true
end

local function loadManifest(root)
    local manifest = assert(io.open(root .. "/toc.g"))
    local chunks = {}
    for line in manifest:lines() do
        local entry = line:match("^%s*([^#].-%.lua)%s*$")
        if entry then
            chunks[#chunks + 1] = assert(loadfile(root .. "/" .. entry))
        elseif line:match("%S") and not line:match("^%s*#") then
            error("Invalid manifest entry " .. line)
        end
    end
    manifest:close()
    assert(#chunks > 0)
    for _, chunk in ipairs(chunks) do
        chunk()
    end
end

function Client.Start(root, options)
    options = options or {}
    local client = {
        windows = {}, messages = {}, saves = 0, now = options.now or 100000,
        stored = copy(options.stored), legacyStored = copy(options.legacyStored),
        elapsed = 0, scans = 0, bagScans = 0, bagItemScans = 0, auctionScans = 0, buffs = {}, zone = 1,
        units = { player = "1" }, auctions = {}, recipes = {}, recipeByProduct = {}, recipeLookups = 0, bag = {}, gear = {}
    }
    client.banks = copy(options.banks) or {}
    if type(client.stored) == "table" then
        client.stored.schema = client.stored.schema or 2
        client.stored.revision = client.stored.revision or 1
        client.stored.farm = client.stored.farm or {}
        client.stored.settings = client.stored.settings or {}
        client.stored.records = client.stored.records or {}
        client.banks.archerage_companion_v2_a = copy(client.stored)
    end
    os.time = function() return client.now end
    ALIGN_LEFT, ALIGN_RIGHT, ALIGN_TOP_LEFT, CMF_SYSTEM = 1, 2, 3, 2
    CHAT_SYSTEM, CHAT_SAY = 7, 8
    local function addMenu(_, group, id, icon, name)
        assert(group == 5 and id == client.menuId and type(icon) == "string" and name == "ArcheRage Companion")
        client.menu = name
    end
    ADDON = {
        ImportObject = function(_, id) assert(type(id) == "number") end,
        ImportAPI = function(_, id)
            for _, namespace in ipairs({ "CHAT", "UNIT", "ABILITY", "EQUIPMENT", "BAG", "AUCTION", "CRAFT", "LOCALE", "STORE" }) do
                if id == API_TYPE[namespace].id then return end
            end
            error("Unexpected API dependency")
        end,
        RegisterContentTriggerFunc = function(_, id, callback)
            client.menuId, client.open = id, callback
        end
    }
    if not options.legacyMenu then
        ADDON.AddEscMenuButton = addMenu
    end
    if not options.noStore then
        ADDON.LoadData = function(_, key)
            if options.loadError then error("Data store unavailable") end
            if key == "archerage_companion_v1" then return copy(client.legacyStored) end
            assert(key == "archerage_companion_v2_a" or key == "archerage_companion_v2_b")
            return copy(client.banks[key])
        end
        ADDON.SaveData = function(_, key, data)
            assert(key == "archerage_companion_v2_a" or key == "archerage_companion_v2_b")
            client.saves = client.saves + 1
            if client.saveError then
                client.banks[key] = { schema = 2, revision = data.revision }
                return false
            end
            client.stored = copy(data)
            client.banks[key] = copy(data)
        end
    end

    X2 = { AddEscMenuButton = addMenu }
    X2Chat = {
        DispatchChatMessage = function(_, channel, message)
            assert(channel == CMF_SYSTEM)
            client.messages[#client.messages + 1] = message
        end
    }
    X2Unit = {
        UnitName = function() return client.playerName end,
        UnitLevel = function() return client.playerLevel end,
        UnitClass = function() return client.playerClass end,
        GetTargetAbilityTemplates = function(_, unit) assert(unit == "player"); return client.templates end,
        UnitGearScore = function() return client.gearScore end,
        GetUnitId = function(_, unit) return client.units[unit] end,
        UnitCastingInfo = function() return client.casting end,
        GetTargetUnitId = function()
            client.scans = client.scans + 1
            return client.target
        end,
        UnitBuffCount = function(_, unit)
            assert(unit == "target")
            return #client.buffs
        end,
        UnitBuff = function(_, unit, index)
            assert(unit == "target")
            return client.buffs[index]
        end,
        GetCurrentZoneGroup = function() return client.zone end
    }
    X2Player, X2Ability, X2Bag, X2Equipment, X2Auction, X2Craft, X2Locale, X2Store = nil, nil, nil, nil, nil, nil, nil, nil
    COMBINED_ABILITY_NAME_TEXT = 1
    if options.data then
        X2Ability = { GetAllMyActabilityInfos = function() return client.proficiency end }
        X2Locale = {
            LocalizeUiText = function(_, category, key)
                assert(category == COMBINED_ABILITY_NAME_TEXT)
                return client.localizations and client.localizations[key]
            end
        }
        X2Bag = {
            GetBagNumSlots = function(_, bag) assert(bag == 0); return client.bagSlots end,
            GetBagItemInfo = function(_, bag, slot)
                assert(bag == 0)
                client.bagItemScans = client.bagItemScans + 1
                if slot == 1 then client.bagScans = client.bagScans + 1 end
                return client.bag[slot]
            end
        }
        X2Equipment = { GetEquippedItemTooltipInfo = function(_, slot) return client.gear[slot] end }
        X2Auction = {
            GetSearchedItemCount = function() return #client.auctions end,
            GetSearchedItemInfo = function(_, row) client.auctionScans = client.auctionScans + 1; return client.auctions[row] end,
            SearchAuctionArticle = function() error("Observer must not search") end
        }
        X2Store = { GetProductionZoneGroups = function() return client.zones end }
        X2Craft = {
            GetCraftTypeByItemType = function(_, id)
                client.recipeLookups = client.recipeLookups + 1
                return client.recipeByProduct[id]
            end,
            GetCraftBaseInfo = function(_, id) return client.recipes[id] and client.recipes[id].base end,
            GetCraftMaterialInfo = function(_, id) return client.recipes[id] and client.recipes[id].materials end,
            GetCraftProductInfo = function(_, id) return client.recipes[id] and client.recipes[id].products end
        }
    end
    X2Hotkey = setmetatable({}, {
        __index = function() error("Unexpected keybinding access") end
    })
    UIParent = {
        GetUIScale = function() return options.scale or 1 end,
        GetExtent = function() return options.screenWidth or 1920, options.screenHeight or 1080 end,
        CreateWidget = function(_, kind, name, parent, category)
            assert((kind == "window" or kind == "button") and parent == "UIParent" and category == "")
            assert(not client.windows[name], name)
            local window = newWidget(kind)
            window.rejectedEvents = options.rejectedEvents
            client.windows[name] = window
            return window
        end
    }
    loadManifest(root)
    return setmetatable(client, { __index = Client })
end

function Client:Hub()
    return assert(self.windows.archeRageCompanionWindow)
end

function Client:Click(name, mouseButton)
    local button = assert(self:Hub().children[name], name)
    assert(button.visible)
    button.handlers.OnClick(button, mouseButton or "LeftButton")
end

function Client:Page(name)
    self:Click("arcNav" .. name)
end

function Client:Action(index)
    self:Click("arcAction" .. index)
end

function Client:Input(index, value)
    local input = self:Hub().children["arcField" .. index]
    assert(input.visible)
    if value then
        input:SetText(value)
    end
    return input:GetText()
end

function Client:Text()
    return self:Hub().children.arcBody:GetText()
end

function Client:Status()
    return self:Hub().children.arcStatus:GetText()
end

function Client:Sources()
    return self:Hub().children.arcSources:GetText()
end

function Client:Advance(ms)
    self.elapsed = self.elapsed + ms
    self.now = self.now + math.floor(self.elapsed / 1000)
    self.elapsed = self.elapsed % 1000
    local controller = assert(self.windows.archeRageCompanionController)
    controller.handlers.OnUpdate(controller, ms)
end

function Client:Event(event, ...)
    local controller = assert(self.windows.archeRageCompanionController)
    assert(controller.events[event], event)
    controller.handlers.OnEvent(controller, event, ...)
end

return Client
