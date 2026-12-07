-- Run with Lua 5.1 from the ArcheRageCompanion folder: lua tests/run.lua
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
local passed, failed = 0, 0

local function equals(actual, expected)
    assert(actual == expected, string.format("Expected %s, got %s", tostring(expected), tostring(actual)))
end

local function contains(actual, part)
    assert(actual:find(part, 1, true), "Missing '" .. part .. "' in '" .. actual .. "'")
end

local function test(name, run)
    local realTime = os.time
    local ok, message = xpcall(run, debug.traceback)
    os.time = realTime
    if ok then
        passed = passed + 1
        print("PASS " .. name)
    else
        failed = failed + 1
        print("FAIL " .. name .. "\n" .. message)
    end
end

test("manifest loads and ESC menu opens, navigates and closes", function()
    for _, legacy in ipairs({ false, true }) do
        local client = Client.Start(root, { legacyMenu = legacy })
        equals(client.menu, "ArcheRage Companion")
        client.open(true)
        assert(client:Hub():IsVisible())
        equals(client:Hub().children.arcTitle:GetText(), "ArcheRage Companion")
        for _, page in ipairs({ "fishing", "farming", "trade", "crafting", "gear", "atlas", "inventory", "market", "settings", "home" }) do
            client:Page(page)
            local widgets = client:Hub().children
            assert(widgets.arcPageTitle:GetText():len() > 0)
            assert(widgets.arcBody.height > 0)
            assert(widgets.arcSourceMode:GetText():len() > 0)
            assert(widgets.arcSourceSummary:GetText():len() > 0)
            assert(not widgets.arcSources:IsVisible())
            client:Click("arcDataDetails")
            assert(widgets.arcSources:IsVisible())
            contains(client:Sources(), "Coverage limits")
            contains(client:Sources(), "Manual input")
            client:Click("arcDataDetails")
            assert(not widgets.arcSources:IsVisible())
        end
        client:Click("arcClose", "RightButton")
        assert(client:Hub():IsVisible())
        client:Click("arcClose")
        assert(not client:Hub():IsVisible())
        client.open()
        assert(client:Hub():IsVisible())
        client.open(false)
        assert(not client:Hub():IsVisible())
    end
end)

test("fishing reads each regular and Mirage slot at the client update cadence", function()
    local client = Client.Start(root)
    client.open()
    client:Page("fishing")
    client.target = 7
    client.buffs = { { buff_id = 5264 } }
    client:Event("TARGET_CHANGED")
    for _ = 1, 8 do client:Event("BUFF_UPDATE", "target") end
    client:Advance(74)
    equals(client.scans, 0)
    client:Advance(1)
    equals(client.scans, 1)
    contains(client:Text(), "slot 4")
    for _, zone in ipairs({ 1, "49" }) do
        client.zone = zone
        for buff, slot in pairs({ [5264] = 4, [5265] = 3, [5267] = 5, [5266] = 6, [5508] = 7 }) do
            client.buffs = { { buff_id = 99 }, { buff_id = tostring(buff) } }
            client:Event("BUFF_UPDATE", "target")
            client:Advance(500)
            contains(client:Text(), "slot " .. (zone == "49" and slot - 1 or slot))
        end
    end
    local notices = #client.messages
    client:Advance(1000)
    equals(#client.messages, notices)
    equals(client.scans, 11)
    contains(client:Text(), "Detection time: 6s")
end)

test("fishing separates targets and clears its prompt on loss or world exit", function()
    local client = Client.Start(root)
    client.open()
    client:Page("fishing")
    client.buffs = { { buff_id = 5264 } }
    client.target = 77
    client:Advance(500)
    client.target = 79
    client:Event("TARGET_CHANGED")
    client:Advance(500)
    contains(client:Text(), "Recorded sequences: 2")
    contains(client:Text(), "Sequences ended: 1")
    client.zone = nil
    client:Event("BUFF_UPDATE")
    client:Advance(500)
    contains(client:Text(), "Zone unavailable")
    client.target = 0
    client:Event("TARGET_CHANGED")
    client:Advance(500)
    contains(client:Text(), "Target a fish during sport fishing")
    client:Action(1)
    contains(client:Text(), "Recorded sequences: 0")
    client.target, client.zone = 80, 1
    client:Event("TARGET_CHANGED")
    client:Advance(500)
    client:Event("LEAVING_WORLD_STARTED")
    assert(not client:Hub():IsVisible())
    local scans = client.scans
    client:Advance(1000)
    equals(client.scans, scans)
    client:Event("ENTERED_WORLD")
    X2Unit = nil
    client.open()
    client:Advance(500)
    contains(client:Text(), "Fishing detection is unavailable")
end)

test("Manual catch count persists independently of fishing cues", function()
    local client = Client.Start(root)
    client.open()
    client:Page("fishing")
    client:Action(3)
    contains(client:Text(), "Catches you logged: 0")
    client:Action(2)
    client:Action(2)
    client.target, client.buffs = 77, { { buff_id = 5264 } }
    client:Event("BUFF_UPDATE")
    client:Advance(100)
    contains(client:Text(), "slot 4")
    contains(client:Text(), "Catches you logged: 2")
    client:Action(1)
    contains(client:Text(), "Catches you logged: 2")
    client:Action(3)
    contains(client:Text(), "Catches you logged: 1")
    local restored = Client.Start(root, { banks = client.banks })
    restored.open()
    restored:Page("fishing")
    contains(restored:Text(), "Catches you logged: 1")
end)

test("farming updates while open, expires while hidden and restores from storage", function()
    local client = Client.Start(root)
    client.open()
    client:Page("farming")
    client:Input(1, "1")
    client:Action(1)
    contains(client:Text(), "1m 00s left")
    client:Input(2, "draft")
    client:Advance(1000)
    contains(client:Text(), "59s left")
    equals(client:Input(2), "draft")
    client:Action(2)
    contains(client:Status(), "whole number")
    equals(client.saves, 1)
    client.open(false)
    client:Advance(59000)
    contains(client.messages[#client.messages], "Sheep pen timer is ready")
    local notifications = #client.messages
    client:Advance(1000)
    equals(#client.messages, notifications)
    local restored = Client.Start(root, { stored = client.stored, now = client.now })
    restored.open()
    restored:Page("farming")
    contains(restored:Text(), "Sheep pen: Ready")
    equals(restored:Input(1), "1")
    restored:Advance(1000)
    equals(#restored.messages, 1)
end)

test("craft costs handle losses and invalid input without overwriting a recipe", function()
    local client = Client.Start(root)
    client.open()
    client:Page("crafting")
    client:Action(3)
    client:Input(1, " Lumber ")
    client:Input(2, "10000")
    client:Input(3, "25")
    client:Input(4, "10000")
    client:Action(1)
    contains(client:Text(), "Manual estimate for Lumber")
    contains(client:Text(), "Net -0g 00s 25c")
    client:Input(4, "2.5")
    client:Action(1)
    contains(client:Status(), "whole, nonnegative")
    equals(client:Input(4), "2.5")
    equals(client.stored.recipe.saleValueCopper, 10000)
    equals(client.saves, 1)
end)

test("trade tracks signed profit and one delivery per successful log", function()
    local client = Client.Start(root)
    client.open()
    client:Page("trade")
    client:Action(3)
    client:Input(1, "Two Crowns")
    client:Input(2, "-10001")
    client:Action(1)
    contains(client:Text(), "Deliveries logged: 1")
    contains(client:Text(), "Total profit: -1g 00s 01c")
    contains(client:Text(), "Last route: Two Crowns")
    client:Input(2, "+20000")
    client:Action(2)
    contains(client:Text(), "Deliveries logged: 1")
    contains(client:Text(), "Total profit: 0g 99s 99c")
    client:Input(2, "0x10")
    client:Action(1)
    equals(client.stored.trade.runs, 1)
    equals(client.stored.trade.profitCopper, 9999)
end)

test("record pages save notes, counts, reviews and item prices across reload", function()
    local client = Client.Start(root)
    client.open()
    client:Page("gear")
    client:Action(1)
    client:Action(2)
    client:Action(1)
    contains(client:Text(), "> Bow  |  Reviewed")
    client:Action(1)
    client:Page("atlas")
    client:Input(1, "Solzreed")
    client:Action(1)
    client:Input(1, "Dewstone")
    client:Action(1)
    equals(client:Input(1), "")
    client:Action(2)
    contains(client:Text(), "Solzreed")
    client:Action(3)
    contains(client:Text(), "Dewstone")
    client:Page("inventory")
    client:Action(2)
    client:Action(1)
    contains(client:Text(), "> Trade goods: 1")
    client:Page("market")
    client:Action(2)
    contains(client:Text(), "No price entered")
    client:Input(2, "400")
    client:Action(1)
    client:Action(2)
    contains(client:Text(), "Cotton")
    equals(client:Input(2), "")
    client:Input(2, "0")
    client:Action(1)
    contains(client:Text(), "0g 00s 00c")

    client = Client.Start(root, { stored = client.stored })
    client.open()
    client:Page("gear")
    contains(client:Text(), "> Main hand  |  Reviewed")
    client:Action(2)
    contains(client:Text(), "> Bow  |  To review")
    client:Page("atlas")
    contains(client:Text(), "Location note 1 of 1")
    contains(client:Text(), "Dewstone")
    client:Page("inventory")
    contains(client:Text(), "Trade goods: 1")
    client:Page("market")
    client:Action(2)
    equals(client:Input(2), "400")
    client:Action(2)
    equals(client:Input(2), "0")
end)

test("bad saved values are sanitized and unsupported storage stays usable", function()
    local options = { stored = {
        settings = { compactMode = true, showNotifications = false },
        farm = { sheepMinutes = 0, cropMinutes = "4", wool = -5 },
        recipe = { name = "", saleValueCopper = math.huge },
        inventory = { Materials = "3", ["Trade goods"] = -1 },
        notes = { false, "Bridge\nWest" }
    } }
    local client = Client.Start(root, options)
    equals(#client.messages, 0)
    client.open()
    equals(client:Hub().width, 664)
    client:Page("settings")
    client:Action(2)
    equals(client:Hub().width, 794)
    client:Page("farming")
    equals(client:Input(1), "180")
    equals(client:Input(2), "4")
    client:Page("atlas")
    contains(client:Text(), "Bridge West")
    client:Page("inventory")
    contains(client:Text(), "Materials: 3")
    client:Page("crafting")
    client:Action(3)
    equals(client:Input(4), "0")
    for _, unavailable in ipairs({ { noStore = true }, { loadError = true } }) do
        client = Client.Start(root, unavailable)
        client.open()
        client:Page("settings")
        contains(client:Text(), "storage unavailable")
        client:Action(2)
        contains(client:Status(), "Kept for this session")
        equals(client:Hub().width, 664)
        equals(client.saves, 0)
    end
end)

test("save errors keep changes available and retry on the next edit", function()
    local client = Client.Start(root)
    client.open()
    client:Page("settings")
    client.saveError = true
    client:Action(2)
    contains(client:Text(), "Last save failed")
    equals(client:Hub().width, 664)
    client.saveError = false
    client:Action(1)
    equals(client.stored.settings.compactMode, true)
    equals(client.stored.settings.showNotifications, false)
    contains(client:Text(), "Uses ArcheRage addon storage")
end)

test("the shared engine collects character, equipment, labor and inventory on their events", function()
    local client = Client.Start(root, { data = true })
    client.playerName, client.playerLevel = "Test Character", 55
    client.templates = { { index = 9 }, { index = 10 }, { index = 5 } }
    client.localizations = { name_5_9_10 = "Tidemender" }
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "", "Gained 40 Labor Point(s). (Total LP: 120)")
    client.proficiency = { { name = "Husbandry", point = 12345, modifyPoint = 500, type = 9 } }
    client.gear[1] = { name = "Test Sword", itemType = 100, itemGrade = 4 }
    client.bagSlots = 4
    client.bag[2] = { name = "Wool", itemType = 8053, stack = 4 }
    client.bag[4] = { name = "Wool", itemType = 8053, stack = 2 }
    client:Advance(150)
    client.open()
    contains(client:Text(), "Test Character")
    contains(client:Text(), "Level 55")
    contains(client:Text(), "Last reported labor  120 (+40)")
    contains(client:Text(), "Class: Tidemender (ability template)")
    contains(client:Text(), "Husbandry: 12345 (+500 modifier)")
    contains(client:Sources(), "Source  ")
    contains(client:Sources(), "Last update  ")
    contains(client:Sources(), "Manual input")
    client:Page("gear")
    contains(client:Text(), "Test Sword")
    contains(client:Sources(), "Automatic")
    client:Page("inventory")
    contains(client:Text(), "Wool x6")
    equals(client.bagScans, 1)
    client:Advance(8000)
    equals(client.bagScans, 1)

    client.bag[2].stack = 7
    client:Event("BAG_UPDATE")
    client:Event("ADDED_ITEM", 8053, 3)
    client:Event("BAG_ITEM_CONFIRMED")
    client:Advance(100)
    equals(client.bagScans, 2)
    contains(client:Text(), "Wool x9")
    contains(client:Text(), "Last bag change: +3 / -0 units")
    local saves = client.saves
    client:Event("BAG_UPDATE")
    client:Advance(100)
    equals(client.saves, saves)
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, nil, "Gained 40 Labor Point(s). (Total LP: 100)")
    client:Advance(100)
    client:Page("home")
    contains(client:Text(), "Last reported labor  100 (+40)")
    assert(client.stored.records.inventory)
    equals(client.stored.history.labor[2].value.total, 100)
    equals(client.stored.history.labor[2].value.gained, 40)
    equals(client.stored.history.inventoryChange[1].value.items["id:8053"].net, 3)
end)

test("fishing uses timed reads only when a signal cannot be registered", function()
    local client = Client.Start(root, { rejectedEvents = { BUFF_UPDATE = true } })
    client.target = 77
    client.buffs = { { buff_id = 5264 } }
    client.open()
    client:Page("fishing")
    client:Advance(100)
    contains(client:Text(), "slot 4")
    client.buffs = { { buff_id = 5265 } }
    client:Advance(400)
    contains(client:Text(), "slot 3")
end)

test("auction observations and manual estimates retain separate sources and history", function()
    local client = Client.Start(root, { data = true })
    client.open()
    client:Page("market")
    client:Action(2)
    client:Input(2, "300")
    client:Action(1)
    client:Action(3)
    client.auctions = {
        { name = "Wool", directPriceStr = "10s", stackCount = 10 },
        { name = "Wool", directPrice = 200, stackCount = 1 },
        { name = "Wool", directPrice = 50, stackCount = 2, minStack = 1 },
        { name = "Wool", bidPrice = 20, stackCount = 1 },
        { name = "Pure Wool", directPrice = 500, stackCount = 1 }
    }
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(100)
    contains(client:Text(), "Pure Wool")
    client:Action(1)
    contains(client:Text(), "Saved manual reference: 0g 03s 00c")
    contains(client:Text(), "Observed buyout: 0g 10s 00c for 10 units")
    contains(client:Text(), "Rounded unit price: 0g 01s 00c")
    contains(client:Text(), "Readable listings: 2  |  Units available: 11")
    contains(client:Text(), "Average unit buyout: 0g 01s 10c")
    local saves = client.saves
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(100)
    equals(client.saves, saves)
    local originalAt = client.stored.economy.prices.wool[1].at
    client:Advance(61000)
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(100)
    local quoted = client.stored.economy.prices.wool
    equals(#quoted, 1)
    equals(quoted[1].at, originalAt)
    equals(quoted[1].seenAt, client.now)
    contains(client:Text(), "Seen in the Auction House  " .. os.date("%m/%d %H:%M", client.now))
    client.auctions = { { name = "Wool", directPrice = 150, stack = 1 } }
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(100)
    contains(client:Text(), "Change in rounded unit price: 0g 00s 50c")
    contains(client:Text(), "Recent unit prices")
    contains(client:Text(), "0g 01s 50c")
    equals(#client.stored.economy.prices.wool, 2)
end)

test("craft requirements and trade ratios supplement manual economy inputs", function()
    local client = Client.Start(root, { data = true })
    client.open()
    client:Page("crafting")
    client:Action(3)
    client:Input(1, "Known recipe")
    client:Input(2, "500")
    client:Input(3, "100")
    client:Input(4, "1000")
    client:Input(5, "4")
    client:Input(6, "30")
    client:Action(1)
    contains(client:Text(), "Net 0g 04s 00c")
    contains(client:Text(), "Per labor: 0g 01s 00c")
    contains(client:Text(), "Per hour: 0g 08s 00c")
    client.recipes[6803] = {
        base = { needed_lp = 20, cost = "0" },
        materials = { { item_info = { name = "Wool" }, amount = 4 } },
        products = { { item_name = "Test Cloth", amount = 2 } }
    }
    client:Input(1, "6803")
    client:Action(2)
    contains(client:Text(), "Game recipe: Test Cloth x2")
    contains(client:Text(), "Labor: 20")
    contains(client:Text(), "Requires 4 Wool")
    client:Event("CRAFT_ENDED")
    contains(client:Text(), "Last game activity: Craft ended")
    client:Event("SPECIALTY_RATIO_BETWEEN_INFO", { { itemInfo = { name = "Trade Pack" }, ratio = 125 } })
    client:Page("trade")
    local observation = client:Hub().children.arcTradeObservation
    assert(observation:IsVisible())
    contains(observation:GetText(), "Game demand  Trade Pack 125%")
    client:Event("SELL_SPECIALTY")
    contains(observation:GetText(), "Game specialty sale signal")
    assert(not client:Hub().children.arcField1:IsVisible())
    client:Action(3)
    client:Input(1, "Test Route")
    client:Input(3, "150")
    client:Input(4, "350")
    client:Input(5, "5")
    client:Input(6, "15")
    client:Action(1)
    contains(client:Text(), "Total profit: 0g 02s 00c")
    contains(client:Text(), "Last delivery per labor: 0g 00s 40c  |  Per hour: 0g 08s 00c")
    equals(client.stored.economy.deliveries[1].cost, 150)
    equals(client.stored.economy.deliveries[1].payout, 350)
end)

test("old records migrate and a transient write recovers without another edit", function()
    local client = Client.Start(root, { legacyStored = {
        farm = { cropMinutes = 7, wool = 3 },
        settings = { showNotifications = false }
    } })
    equals(#client.messages, 0)
    client.open()
    client:Page("farming")
    equals(client:Input(2), "7")
    client.saveError = true
    client:Action(3)
    contains(client:Status(), "Kept for this session")
    client.saveError = false
    client:Advance(4500)
    assert(client.stored == nil)
    client:Advance(500)
    equals(client.stored.farm.wool, 4)
    equals(client.legacyStored.farm.wool, 3)
end)

test("an interrupted bank write leaves the previous valid version readable", function()
    local client = Client.Start(root)
    client.open()
    client:Page("farming")
    client:Action(3)
    equals(client.stored.farm.wool, 1)
    client.saveError = true
    client:Action(3)
    contains(client:Status(), "Kept for this session")
    local recovered = Client.Start(root, { banks = client.banks })
    recovered.open()
    recovered:Page("farming")
    contains(recovered:Text(), "Manual wool harvests logged: 1")
    recovered:Action(3)
    equals(recovered.stored.farm.wool, 2)
    local latest = Client.Start(root, { banks = recovered.banks })
    latest.open()
    latest:Page("farming")
    contains(latest:Text(), "Manual wool harvests logged: 2")
end)

test("replays the live sheep pen signal pattern without counting feeds or ordinary bag gains", function()
    local client = Client.Start(root, { data = true, legacyStored = { farm = { sheepMinutes = 1, wool = 2 } } })
    client.bag[59] = { name = "Test Feed", itemType = 201, stack = 50 }
    client:Advance(100)
    client.open()
    client:Page("farming")

    local proficiency, total = 11027, 0
    local function cast(label, duration, points)
        client:Event("SPELLCAST_START", label, duration, "player", false)
        client:Advance(duration)
        client:Event("SPELLCAST_SUCCEEDED", "player")
        proficiency = proficiency + points
        client:Event("ACTABILITY_EXPERT_CHANGED", 5, "Husbandry", points, proficiency)
    end
    local function added(amount, other, lag)
        client:Advance(lag)
        total = total + amount
        client.bag[105] = { name = "Wool", itemType = 8053, stack = total }
        client.bag[106] = { name = "Test Other Item", itemType = 901, stack = other }
        client:Event("ADDED_ITEM", "fixture Wool link", amount, 9, "fixture message")
        client:Event("ADDED_ITEM", "fixture other link", other, 9, "fixture message")
        client:Event("BAG_UPDATE", 1, 105)
        client:Event("BAG_UPDATE", 1, 106)
        client:Advance(100)
        client:Advance(50)
        client:Advance(50)
        client:Advance(50)
    end

    -- Three complete transactions were captured. The fourth exercises the same pattern.
    local harvests = { { 151, 14, 81 }, { 151, 15, 24 }, { 149, 18, 61 }, { 150, 16, 50 } }
    for index, observation in ipairs(harvests) do
        cast("feed", 1710, 3)
        client.bag[59].stack = client.bag[59].stack - 1
        client:Event("BAG_UPDATE", 1, 59)
        client:Advance(100)
        equals(RAC.Records:Get("farming").harvests or 0, index - 1)

        cast("shear", 2140, 100)
        added(observation[1], observation[2], observation[3])
        equals(RAC.Records:Get("farming").harvests, index)
    end
    contains(client:Text(), "Detected shearings: 4   |   Wool received: 601")
    contains(client:Text(), "Average Wool per shearing: 150.3")
    contains(client:Text(), "Last shearing  +150 Wool")
    contains(client:Text(), "4 automatic reminders")
    contains(client:Text(), "(estimate)")
    contains(client:Text(), "Manual wool harvests logged: 2")
    contains(client:Sources(), "Matched player cast and Wool receipt")
    contains(client:Sources(), "Partial")
    equals(#client.stored.history.farming, 4)
    equals(client.stored.history.farming[1].value.wool, 151)
    equals(client.stored.records.farming.value.wool, 601)

    client:Event("SPELLCAST_START", "cancelled", 2140, "player", false)
    client:Advance(400)
    client:Event("SPELLCAST_STOP", "player")
    client:Event("SPELLCAST_SUCCEEDED", "player")
    client:Event("ACTABILITY_EXPERT_CHANGED", 5, "Husbandry", 100, 12700)
    added(20, 1, 50)
    equals(RAC.Records:Get("farming").harvests, 4)
    equals(RAC.Records:Get("inventory").items["id:8053"].quantity, 621)

    local restored = Client.Start(root, { data = true, banks = client.banks, now = client.now + 65 })
    restored:Advance(1000)
    restored.open()
    restored:Page("farming")
    contains(restored:Text(), "Wool received: 601")
    contains(restored:Text(), "No automatic sheep reminders are running")
    contains(restored.messages[#restored.messages], "Sheep reminders due: 4")
    equals(#restored.stored.farm.sheepReminders, 0)
end)

test("receipt correlation requires the player, proficiency group, and exact Wool increase", function()
    local client = Client.Start(root, { data = true })
    client.bagSlots = 10
    client:Advance(100)
    local function attempt(unit, group, received)
        client:Event("SPELLCAST_START", "fixture", 2100, unit, false)
        client:Advance(2100)
        client:Event("SPELLCAST_SUCCEEDED", unit)
        client:Event("ACTABILITY_EXPERT_CHANGED", group, "fixture", 3, 100)
        client:Event("ADDED_ITEM", "fixture", received, 9, "fixture")
        local count = client.bag[2] and client.bag[2].stack or 0
        client.bag[2] = { name = "Wool", itemType = 8053, stack = count + 15 }
        client:Event("BAG_UPDATE", 1, 2)
        client:Advance(100)
    end
    attempt("target", 5, 15)
    attempt("player", 4, 15)
    attempt("player", 5, 19)
    assert(not RAC.Records:GetEntry("farming"))
    attempt("player", 5, 15)
    equals(RAC.Records:Get("farming").harvests, 1)
    equals(RAC.Records:Get("farming").wool, 15)
end)

test("HUD icon toggles the hub, saves its dragged position, and follows the world lifecycle", function()
    local client = Client.Start(root, { scale = 1.25 })
    local button = assert(client.windows.archeRageCompanionLauncher)
    local tooltip = button.children.arcLauncherTooltip
    assert(button:IsVisible())
    equals(button.x, 24)
    equals(button.y, 170)
    equals(button.icon.texture, "Addon/ArcheRageCompanion/art/companion.dds")
    local texture = assert(io.open(root .. "/art/companion.dds", "rb"))
    equals(texture:read(4), "DDS ")
    texture:close()
    button.handlers.OnEnter(button)
    assert(tooltip:IsVisible())
    button.handlers.OnClick(button, "RightButton")
    assert(not client.windows.archeRageCompanionWindow)
    button.handlers.OnClick(button, "LeftButton")
    assert(client:Hub():IsVisible())
    assert(not tooltip:IsVisible())
    button.handlers.OnClick(button, "LeftButton")
    assert(not client:Hub():IsVisible())

    button.handlers.OnDragStart(button)
    assert(button.moving)
    button.x, button.y = 320, 208
    button.handlers.OnDragStop(button)
    assert(not button.moving)
    button.handlers.OnClick(button, "LeftButton")
    assert(not client:Hub():IsVisible())
    equals(client.stored.settings.launcherX, 400)
    equals(client.stored.settings.launcherY, 260)
    client:Advance(150)
    button.handlers.OnClick(button, "LeftButton")
    assert(client:Hub():IsVisible())
    client:Event("LEAVING_WORLD_STARTED")
    assert(not button:IsVisible())
    assert(not client:Hub():IsVisible())
    client:Event("LEAVING_WORLD_CANCELED")
    assert(button:IsVisible())

    local loaded = Client.Start(root, { banks = client.banks, scale = 2 })
    local saved = loaded.windows.archeRageCompanionLauncher
    equals(saved.x, 200)
    equals(saved.y, 130)
end)

test("crafting discovers a matching recipe from bag items and prices it from ordinary auction results", function()
    local client = Client.Start(root, { data = true })
    client.bagSlots = 10
    client.bag[1] = { name = "Wool", itemType = 8053, stack = 14 }
    client.bag[2] = { name = "Test Cloth", itemType = 901, stack = 1 }
    client.bag[3] = { name = "Wrong Product", itemType = 902, stack = 1 }
    client.recipeByProduct = { [901] = 501, [902] = 502 }
    client.recipes[501] = {
        base = { needed_lp = 20, cost = "25" },
        materials = { { item_info = { name = "Wool", itemType = 8053 }, amount = 4 } },
        products = { { item_name = "Test Cloth", itemType = 901, amount = 2 } }
    }
    client.recipes[502] = {
        base = { needed_lp = 10, cost = "0" },
        materials = {},
        products = { { item_name = "Another Product", itemType = 903, amount = 1 } }
    }
    client.open()
    client:Page("crafting")
    assert(not client:Hub().children.arcField1:IsVisible())
    client:Advance(100)
    equals(client.recipeLookups, 0)
    client:Advance(350)
    equals(client.recipeLookups, 3)
    contains(client:Text(), "Game recipe: Test Cloth x2")
    contains(client:Text(), "In bag: 14  |  Short: 0")
    assert(client.stored.economy.gameRecipes["501"])
    assert(not client.stored.economy.gameRecipes["502"])

    client.auctions = {
        { name = "Wool", itemType = 8053, directPriceStr = "", directPrice = 100, stack = 1 },
        { name = "Test Cloth", itemType = 901, directPrice = 800, stack = 2 }
    }
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(100)
    contains(client:Text(), "Estimated net from reference prices: 0g 03s 75c")
    client:Page("market")
    contains(client:Text(), "Test Cloth")
    assert(not client:Hub().children.arcField1:IsVisible())
    client:Action(1)
    contains(client:Text(), "Wool")
    client:Advance(1000)
    equals(client.recipeLookups, 3)
end)

test("zone visits are recorded through game events without adding manual notes", function()
    local client = Client.Start(root, { data = true })
    client.playerName = "Test Character"
    client.zone = 10
    client.zones = { { id = 10, zoneGroupName = "First Zone" }, { id = 30, zoneGroupName = "Second Zone" } }
    client:Advance(100)
    client.open()
    client:Page("atlas")
    contains(client:Text(), "Last observed zone: First Zone")
    client.zone = 30
    client:Event("ENTER_ANOTHER_ZONEGROUP")
    client:Event("UPDATE_ZONE_INFO")
    client:Advance(100)
    contains(client:Text(), "Last observed zone: Second Zone")
    contains(client:Text(), "First Zone")
    equals(#client.stored.history.location, 2)
    equals(#client.stored.notes, 0)
    client:Event("UPDATE_ZONE_INFO")
    client:Advance(100)
    equals(#client.stored.history.location, 2)
end)

test("Labor records only matching system notices and preserves the last report on restart", function()
    local client = Client.Start(root, { stored = {
        records = { labor = { at = 90000, source = "Old snapshot", value = { global = 1200, localPower = 60 } } }
    } })
    client.open()
    contains(client:Text(), "Saved global labor  1200")
    contains(client:Text(), "Saved local labor  60")
    local notice = "Gained 40 Labor Point(s). (Total LP: 5,645)"
    client:Event("CHAT_MESSAGE", CHAT_SAY, nil, "", notice)
    client:Event("CHAT_MESSAGE", CMF_SYSTEM, nil, "", notice)
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "Sender", notice)
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "", notice, { isUserChat = true })
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "", "Gained 4,,0 Labor Point(s). (Total LP: 5,645)")
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "", "Gained 40 Labor Point(s). (Total LP: 56,45)")
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "", "Gained 40 Labor Point(s).")
    assert(not RAC.Records:Get("labor").total)
    assert(not RAC.Capabilities.results.labor)
    assert(not RAC.Data.history.labor)
    assert(not RAC.Events:IsRegistered("LABORPOWER_CHANGED"))

    local colored = "|cFFDDCC44" .. notice .. "|r"
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "", colored, { isUserChat = false })
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "", notice)
    contains(client:Text(), "Last reported labor  5645 (+40)")
    contains(client:Text(), os.date("%m/%d %H:%M", client.now))
    contains(client:Sources(), "Game labor regeneration notice")
    equals(#RAC.Data.history.labor, 1)
    client:Advance(1001)
    client:Event("CHAT_MESSAGE", CHAT_SYSTEM, nil, "", notice)
    client:Advance(100)
    equals(#client.stored.history.labor, 2)
    equals(client.stored.records.labor.at, client.now)
    equals(client.stored.records.labor.value.total, 5645)

    local restored = Client.Start(root, { banks = client.banks, now = client.now + 3600 })
    restored.open()
    contains(restored:Text(), "Last reported labor  5645 (+40)")
    contains(restored:Text(), os.date("%m/%d %H:%M", client.now))
    assert(not RAC.Capabilities.results.labor)
end)

test("observed extra bag slots extend a partial scan without inventing a receipt", function()
    local client = Client.Start(root, { data = true })
    client:Advance(100)
    client:Advance(50)
    client:Advance(50)
    equals(RAC.Records:Get("inventory").scannedSlots, 150)
    client.bag[175] = { name = "Wool", itemType = 8053, stack = 14 }
    client:Event("BAG_UPDATE", 1, 175)
    client:Advance(100)
    client:Advance(50)
    client:Advance(50)
    equals(RAC.Records:Get("inventory").scannedSlots, 175)
    equals(RAC.Records:Get("inventory").items["id:8053"].quantity, 14)
    assert(not RAC.Records:GetEntry("inventoryChange"))
    client.bag[175].stack = 16
    client:Event("BAG_UPDATE", 1, 175)
    client:Advance(100)
    client:Advance(50)
    client:Advance(50)
    equals(RAC.Records:Get("inventoryChange").added, 2)
end)

local function chooseTradeOption(client, label)
    local widgets = client:Hub().children
    repeat
        for index = 1, 12 do
            local button = widgets["arcTradeChoice" .. index]
            if button:IsVisible() and button:GetText() == label then
                client:Click("arcTradeChoice" .. index)
                return
            end
        end
        assert(widgets.arcTradeNext:IsVisible(), "No filter choice " .. label)
        client:Click("arcTradeNext")
    until false
end

test("Trade filters routes and keeps a selected pack open as game prices and bag counts change", function()
    local client = Client.Start(root, { data = true })
    client.playerName = "Test Character"
    client.zone = 1
    client.bagSlots = 8
    client.bag[1] = { name = "Chopped Produce", itemType = 271, stack = 80 }
    client:Advance(100)
    client.open()
    client:Page("trade")
    local widgets = client:Hub().children
    assert(not widgets.arcField1:IsVisible())
    assert(widgets.arcTradePack1:IsVisible())
    equals(widgets.arcTradeOrigin:GetText(), "Your zone: Gweonid Forest")
    contains(client:Sources(), "Folio105 payout and material tables")

    client:Click("arcTradeDestination")
    chooseTradeOption(client, "Solzreed Peninsula")
    equals(widgets.arcTradeDestination:GetText(), "Solzreed Peninsula")
    widgets.arcTradeSearch:SetText("  coMMercial specialty  ")
    widgets.arcTradeSearch.handlers.OnEnterPressed(widgets.arcTradeSearch)
    equals(widgets.arcTradeResults:GetText(), "1 matching route")
    equals(widgets.arcTradePack1.children.arcTradePackName1:GetText(), "Gweonid Commercial Specialty")
    equals(widgets.arcTradePack1.children.arcTradePackNote1:GetText(), "Payout estimate")
    client:Click("arcTradePack1")
    assert(not widgets.arcTradeOrigin:IsVisible())
    contains(client:Text(), "Gweonid Forest to Solzreed Peninsula")
    contains(client:Text(), "Estimated payout  10g 60s 77c at 100% demand")
    contains(client:Text(), "180 Chopped Produce  |  80/180 in bag  |  100 short")
    contains(client:Text(), "5 Apple  |  0/5 in bag  |  5 short  |  Price needed")
    assert(not client:Text():find("Estimated margin", 1, true))
    client.bag[1].stack = 90
    client:Event("BAG_UPDATE")
    client:Advance(100)
    contains(client:Text(), "180 Chopped Produce  |  90/180 in bag  |  90 short")

    client.auctions = {
        { name = "Chopped Produce", directPrice = 250, stack = 10 },
        { name = "Apple", directPrice = 100, stack = 1 }
    }
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(100)
    contains(client:Text(), "Gweonid Commercial Specialty")
    contains(client:Text(), "Estimated material cost  0g 50s 00c")
    contains(client:Text(), "Estimated margin  10g 10s 77c before fees and bonuses")
    contains(client:Text(), "Materials in bag support: 0 complete pack(s)")
    local firstSeen = "seen " .. os.date("%m/%d %H:%M", client.now)
    contains(client:Text(), "180 Chopped Produce  |  90/180 in bag  |  90 short  |  0g 45s 00c (" .. firstSeen .. ")")
    client:Advance(61000)
    client.auctions = { { name = "Apple", directPrice = 100, stack = 1 } }
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(100)
    contains(client:Text(), "5 Apple  |  0/5 in bag  |  5 short  |  0g 05s 00c (seen " .. os.date("%m/%d %H:%M", client.now) .. ")")
    contains(client:Text(), "180 Chopped Produce  |  90/180 in bag  |  90 short  |  0g 45s 00c (" .. firstSeen .. ")")

    client:Event("SPECIALTY_RATIO_BETWEEN_INFO", {
        { itemInfo = { name = "Gweonid Commercial Specialty" }, ratio = 130 }
    })
    contains(client:Text(), "Game demand  Gweonid Commercial Specialty 130% (destination unknown)")
    contains(client:Text(), "Estimated payout  10g 60s 77c at 100% demand")

    client:Action(3)
    equals(client:Input(1), "Gweonid Forest to Solzreed Peninsula")
    client:Action(3)
    contains(client:Text(), "Gweonid Commercial Specialty")
    client:Action(1)
    assert(widgets.arcTradeOrigin:IsVisible())
    equals(widgets.arcTradePack1.children.arcTradePackNote1:GetText(), "Margin estimate")
    equals(widgets.arcTradeSearch:GetText(), "  coMMercial specialty  ")
    assert(#RAC.Data.economy.deliveries == 0)

    widgets.arcTradeSearch:SetText("zz-unknown-pack")
    client:Click("arcTradeFind")
    assert(widgets.arcTradeEmpty:IsVisible())
    assert(not widgets.arcTradePack1:IsVisible())
    widgets.arcTradeSearch:SetText("")
    client:Click("arcTradeFind")
    assert(widgets.arcTradePack1:IsVisible())

    local plans = RAC.Modules.trade:Plans(1)
    for _, plan in ipairs(plans) do assert(plan.origin ~= plan.destination) end
end)

test("Large inventory scans yield between bounded batches", function()
    local client = Client.Start(root, { data = true })
    client.bagSlots = 180
    client:Advance(100)
    equals(client.bagItemScans, 60)
    client:Advance(50)
    equals(client.bagItemScans, 120)
    client:Advance(50)
    equals(client.bagItemScans, 180)
    equals(RAC.Records:Get("inventory").scannedSlots, 180)
end)

test("Auction results are read in bounded chunks without losing observations", function()
    local client = Client.Start(root, { data = true })
    for index = 1, 250 do
        client.auctions[index] = { name = "Auction item " .. index, directPrice = 100 + index, stack = 1 }
    end
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(50)
    equals(client.auctionScans, 0)
    client:Advance(50)
    equals(client.auctionScans, 40)
    client:Advance(50)
    equals(client.auctionScans, 80)
    client:Advance(250)
    client:Advance(50)
    client:Advance(50)
    client:Advance(50)
    client:Advance(50)
    equals(client.auctionScans, 250)
    assert(RAC.Records:Get("market").items["Auction item 1"])
    assert(RAC.Records:Get("market").items["Auction item 250"])
    equals(RAC.Records:Get("market").scannedListings, 250)
    equals(RAC.Records:Get("market").listings, 250)
    assert(not RAC.Records:Get("market").truncated)
end)

test("Auction result coverage explicitly reports when the client result set exceeds the scan cap", function()
    local client = Client.Start(root, { data = true })
    for index = 1, 300 do
        client.auctions[index] = { name = "Coverage item " .. index, directPrice = 100 + index, stack = 1 }
    end
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(50)
    client:Advance(50)
    client:Advance(300)
    client:Advance(50)
    client:Advance(50)
    client:Advance(50)
    client:Advance(50)
    client:Advance(50)
    equals(RAC.Records:Get("market").listings, 300)
    equals(RAC.Records:Get("market").scannedListings, 250)
    assert(RAC.Records:Get("market").truncated)
    client.open()
    client:Page("market")
    contains(client:Text(), "Auction House coverage: 250 of 300 rows read")
    contains(client:Text(), "Result limit reached")
end)

test("Market reports Auction House coverage even when no row has a readable buyout", function()
    local client = Client.Start(root, { data = true })
    client.auctions = {
        { name = "Unpriced item A", stack = 1 },
        { name = "Unpriced item B", stack = 1 }
    }
    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(150)
    client.open()
    client:Page("market")
    contains(client:Text(), "didn’t contain a readable buyout")
    contains(client:Text(), "Auction House coverage: 2 of 2 rows read")
end)

test("Trade can follow the current zone or browse a fixed origin and page through results", function()
    local client = Client.Start(root)
    client.playerName = "Test Character"
    client.zone = 1
    client:Advance(100)
    client.open()
    client:Page("trade")
    local widgets = client:Hub().children
    equals(widgets.arcTradeOrigin:GetText(), "Your zone: Gweonid Forest")
    client.zone = 8
    client:Event("UPDATE_ZONE_INFO")
    client:Advance(100)
    equals(widgets.arcTradeOrigin:GetText(), "Your zone: Two Crowns")
    client:Click("arcTradeOrigin")
    chooseTradeOption(client, "Gweonid Forest")
    equals(widgets.arcTradeOrigin:GetText(), "Gweonid Forest")
    contains(widgets.arcTradePack1.children.arcTradePackRoute1:GetText(), "Gweonid Forest to ")
    client:Click("arcTradeOrigin")
    chooseTradeOption(client, "All origins")
    equals(widgets.arcTradeOrigin:GetText(), "All origins")
    contains(widgets.arcTradeResults:GetText(), "1-4 of")
    client:Click("arcTradeNext")
    contains(widgets.arcTradeResults:GetText(), "5-8 of")
    client:Click("arcTradePrevious")
    contains(widgets.arcTradeResults:GetText(), "1-4 of")
end)

test("Compact layout keeps actions in reach and data details preserve a manual draft", function()
    local client = Client.Start(root, { screenWidth = 800, screenHeight = 600 })
    client.open()
    client:Page("trade")
    local hub = client:Hub()
    local widgets = hub.children
    assert(hub.width <= 800 and hub.height <= 600)
    assert(widgets.arcTradePack4.y + widgets.arcTradePack4.height < widgets.arcTradeNext.y)
    assert(widgets.arcTradeNext.y + widgets.arcTradeNext.height < widgets.arcAction3.y)
    assert(widgets.arcNavsettings.y + widgets.arcNavsettings.height < hub.height)
    client:Action(3)
    client:Input(1, "My delivery")
    client:Click("arcDataDetails")
    assert(widgets.arcSources:IsVisible())
    assert(not widgets.arcField1:IsVisible())
    assert(not widgets.arcAction1:IsVisible())
    client:Click("arcDataDetails")
    equals(client:Input(1), "My delivery")
    assert(not widgets.arcSources:IsVisible())
    assert(widgets.arcAction1:IsVisible())
    assert(widgets.arcField6.y + widgets.arcField6.height < widgets.arcAction1.y)
end)

test("inventory and auction scan chunks stop when leaving the world", function()
    local client = Client.Start(root, { data = true })
    client.bagSlots = 180
    for index = 1, 120 do
        client.auctions[index] = { name = "World transition item " .. index, directPrice = 100 + index, stack = 1 }
    end

    client:Advance(100)
    equals(client.bagItemScans, 60)

    client:Event("AUCTION_ITEM_SEARCHED")
    client:Advance(100)
    equals(client.auctionScans, 40)

    client:Event("LEAVING_WORLD_STARTED")
    local bagScansAtExit = client.bagItemScans
    client:Advance(500)
    equals(client.bagItemScans, bagScansAtExit)
    equals(client.auctionScans, 40)

    client:Event("LEAVING_WORLD_CANCELED")
    client:Advance(100)
    assert(client.bagItemScans > 60)
end)

test("equipped gear changes are detected and retained as upgrade history", function()
    local client = Client.Start(root, { data = true })
    client.gear[1] = { name = "Explorer Greatsword", itemType = 1001, itemGrade = 4 }
    client.gearScore = 1200
    client:Advance(150)
    client.gear[1] = { name = "Radiant Hiram Greatsword", itemType = 2002, itemGrade = 6 }
    client.gearScore = 1800
    client:Event("UNIT_EQUIPMENT_CHANGED")
    client:Advance(100)
    client.open()
    client:Page("gear")
    contains(client:Text(), "Recent equipment progression")
    contains(client:Text(), "Explorer Greatsword -> Radiant Hiram Greatsword")
    contains(client:Text(), "Gear score: 1200 -> 1800")
    contains(client:Text(), "Item grade: 6")
    client.gear[1].evolvingInfo = { modifier = { { name = "Melee Critical Rate", value = 7.9 } } }
    client:Event("UNIT_EQUIPMENT_CHANGED")
    client:Advance(100)
    contains(client:Text(), "Equipment stats changed")
    assert(client.stored.history.gearChanges)
    local restored = Client.Start(root, { stored = client.stored })
    restored.open()
    restored:Page("gear")
    contains(restored:Text(), "Explorer Greatsword -> Radiant Hiram Greatsword")
end)

test("crafting shows ingredient shortfalls and exact craftable batches from a complete bag", function()
    local client = Client.Start(root, { data = true })
    client.bagSlots = 3
    client.bag[1] = { name = "Wool", itemType = 8053, stack = 7 }
    client.bag[2] = { name = "Cotton", itemType = 8054, stack = 3 }
    client.recipes[123] = {
        base = { cost = 0, needed_lp = 10 },
        products = { { name = "Beautifully Colored Fabric", itemType = 9001, amount = 2 } },
        materials = {
            { item_info = { name = "Wool", itemType = 8053 }, amount = 5 },
            { item_info = { name = "Cotton", itemType = 8054 }, amount = 2 }
        }
    }
    client:Advance(150)
    client.open()
    client:Page("crafting")
    client:Action(3)
    client:Input(1, "123")
    client:Action(2)
    contains(client:Text(), "Requires 5 Wool")
    contains(client:Text(), "In bag: 7  |  Short: 0")
    contains(client:Text(), "Craftable from bag: 1 batch(es) / 2 output")
    client:Action(2)
    contains(client:Text(), "Requires 2 Cotton")
    contains(client:Text(), "In bag: 3  |  Short: 0")
end)

test("market supports custom persistent watch items and manual prices", function()
    local client = Client.Start(root)
    client.open()
    client:Page("market")
    client:Action(2)
    equals(client:Input(1), "Wool")
    client:Input(1, "Arcum Iris")
    client:Input(2, "125")
    client:Action(1)
    contains(client:Status(), "Price saved for Arcum Iris")
    equals(client.stored.prices["Arcum Iris"], 125)
    equals(client.stored.economy.watchlist[1], "Arcum Iris")
    equals(RAC.Data.prices["Arcum Iris"], 125)
    local restored = Client.Start(root, { stored = client.stored })
    restored.open()
    restored:Page("market")
    restored:Action(2)
    restored:Input(1, "Arcum Iris")
    restored:Action(2)
    equals(restored:Input(1), "Arcum Iris")
    equals(restored:Input(2), "125")
end)

test("farming supports multiple named crop timers with independent ready alerts", function()
    local client = Client.Start(root)
    client.open()
    client:Page("farming")
    client:Input(2, "1")
    client:Input(3, "Clover")
    client:Action(2)
    contains(client:Text(), "Clover: 1m 00s left")
    client:Input(2, "2")
    client:Input(3, "Rose")
    client:Action(2)
    contains(client:Text(), "Clover: 1m 00s left")
    contains(client:Text(), "Rose: 2m 00s left")
    equals(#client.stored.farm.cropReminders, 2)
    client:Advance(60000)
    contains(client.messages[#client.messages], "Crop timer ready: Clover")
    contains(client:Text(), "Clover: Ready")
    contains(client:Text(), "Rose: 1m 00s left")
    local restored = Client.Start(root, { stored = client.stored, now = client.now })
    restored.open()
    restored:Page("farming")
    contains(restored:Text(), "Clover: Ready")
    contains(restored:Text(), "Rose: 1m 00s left")
    restored:Advance(60000)
    contains(restored.messages[#restored.messages], "Crop timer ready: Rose")
end)

print(string.format("%d passed, %d failed", passed, failed))
if failed ~= 0 then os.exit(1) end
