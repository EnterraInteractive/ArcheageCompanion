-- ArcheRage Companion's window and client event handlers.
local objectTypes = {
    OBJECT_TYPE.TEXT_STYLE, OBJECT_TYPE.WINDOW, OBJECT_TYPE.BUTTON, OBJECT_TYPE.LABEL,
    OBJECT_TYPE.TEXTBOX, OBJECT_TYPE.EDITBOX_MULTILINE, OBJECT_TYPE.DRAWABLE,
    OBJECT_TYPE.NINE_PART_DRAWABLE, OBJECT_TYPE.COLOR_DRAWABLE, OBJECT_TYPE.IMAGE_DRAWABLE
}
for _, objectType in ipairs(objectTypes) do
    ADDON:ImportObject(objectType)
end
RAC.Capabilities:Import()

local MENU_ID = 4380
local PAGES = {
    { "home", "Overview" },
    { "farming", "Farming" }, { "fishing", "Fishing" },
    { "trade", "Trade Packs" }, { "market", "Market" }, { "crafting", "Crafting" },
    { "inventory", "Inventory" }, { "gear", "Gear" }, { "atlas", "Atlas" },
    { "settings", "Settings" }
}
local pageNames = {}
for _, entry in ipairs(PAGES) do pageNames[entry[1]] = entry[2] end

RAC.Modules.home = {
    GetText = function()
        local player = RAC.Records:Get("character")
        local laborEntry = RAC.Records:GetEntry("labor")
        local labor = laborEntry and laborEntry.value or {}
        local result = { player.name and ("Welcome, " .. player.name .. ".") or "Your character details will appear here in game." }
        if player.level then result[#result + 1] = "Level " .. player.level end
        if player.class then
            result[#result + 1] = "Class: " .. player.class .. (player.classFromTemplate and " (ability template)" or "")
        end
        result[#result + 1] = ""
        local total = RAC.ReadInteger(labor.total, 0, 10000000)
        local gain = RAC.ReadInteger(labor.gained, 1, 10000000)
        if total then
            local label = gain and ("Last reported labor  " .. total .. " (+" .. gain .. ")") or ("Saved labor total  " .. total)
            result[#result + 1] = label .. "  |  " .. os.date("%m/%d %H:%M", laborEntry.at)
        else
            local global = RAC.ReadInteger(labor.global, 0, 10000000)
            local localPower = RAC.ReadInteger(labor.localPower, 0, 10000000)
            if global then result[#result + 1] = "Saved global labor  " .. global end
            if localPower then result[#result + 1] = "Saved local labor  " .. localPower end
            if not global and not localPower then
                result[#result + 1] = "Waiting for a labor notice with a total."
            end
        end

        local now = os.time()
        local reminders, due = RAC.Modules.farming:ReminderTimes(now)
        if due then
            result[#result + 1] = string.format("%d sheep %s. Next in %s (estimate).",
                reminders, reminders == 1 and "reminder" or "reminders", RAC.FormatDuration(due - now))
        end

        local proficiencies = RAC.Records:Get("proficiency").values
        if type(proficiencies) == "table" then
            local names = {}
            for name in pairs(proficiencies) do names[#names + 1] = name end
            table.sort(names)
            if #names > 0 then
                result[#result + 1] = ""
                result[#result + 1] = "Proficiencies"
            end
            for index = 1, math.min(#names, 6) do
                local name = names[index]
                local proficiency = proficiencies[name]
                local points = type(proficiency) == "table" and RAC.ReadInteger(proficiency.points, 0, RAC.MAX_COUNT)
                if points then
                    local modifier = RAC.ReadInteger(proficiency.modifier, -RAC.MAX_COUNT, RAC.MAX_COUNT) or 0
                    result[#result + 1] = name .. ": " .. points
                        .. (modifier ~= 0 and string.format(" (%+d modifier)", modifier) or "")
                end
            end
        end
        return table.concat(result, "\n")
    end
}

RAC.Modules.settings = {
    actions = { "Chat alerts", "Window size" },
    ActionLabel = function(_, index)
        local settings = RAC.Data.settings
        if index == 1 then return settings.showNotifications and "Turn alerts off" or "Turn alerts on" end
        return settings.compactMode and "Use full-size window" or "Use compact window"
    end,
    GetText = function()
        local settings = RAC.Data.settings
        local feeds, errors = 0, 0
        for _ in pairs(RAC.Capabilities.results) do feeds = feeds + 1 end
        for _ in pairs(RAC.Events.failures) do errors = errors + 1 end
        return table.concat({
            "Chat alerts: " .. (settings.showNotifications and "On" or "Off"),
            "Compact window: " .. (settings.compactMode and "On" or "Off"),
            "",
            "Drag the compass on your HUD to move it.",
            "",
            RAC.StorageMessage(),
            "Version " .. RAC.VERSION,
            string.format("Live data sources read: %d    Collector errors: %d", feeds, errors)
        }, "\n")
    end,
    Action = function(_, index)
        local settings = RAC.Data.settings
        if index == 1 then
            settings.showNotifications = not settings.showNotifications
            RAC.SetStatus(settings.showNotifications and "Chat alerts are on." or "Chat alerts are off.")
        else
            settings.compactMode = not settings.compactMode
            RAC.SetStatus(settings.compactMode and "Compact window selected." or "Full-size window selected.")
        end
        return true
    end
}

local UI = { navigation = {}, buttons = {}, fields = {} }
RAC.UI = UI

local colors = {
    text = { 0.91, 0.95, 0.98, 1 },
    muted = { 0.69, 0.77, 0.83, 1 },
    accent = { 0.53, 0.84, 0.80, 1 },
    warm = { 0.93, 0.78, 0.52, 1 },
    error = { 1, 0.63, 0.54, 1 },
    window = { 0.052, 0.088, 0.129, 0.98 },
    rail = { 0.083, 0.139, 0.198, 1 },
    card = { 0.106, 0.179, 0.245, 1 },
    hover = { 0.156, 0.259, 0.324, 1 },
    line = { 0.225, 0.33, 0.425, 1 }
}

local function createWindow(name)
    return UIParent:CreateWidget("window", name, "UIParent", "")
end

local function place(widget, parent, x, y, width, height)
    widget:RemoveAllAnchors()
    widget:AddAnchor("TOPLEFT", parent, x, y)
    widget:SetExtent(width, height)
end

local function makeText(parent, kind, name, size, color)
    local widget = parent:CreateChildWidget(kind, name, 0, false)
    widget.style:SetFontSize(size)
    widget.style:SetColor(unpack(colors[color or "text"]))
    widget.style:SetAlign(ALIGN_LEFT)
    if kind == "textbox" then
        widget:SetAutoWordwrap(true)
        widget.style:SetAlign(ALIGN_TOP_LEFT or ALIGN_LEFT)
    end
    if kind ~= "editboxmultiline" then widget:EnablePick(false) end
    widget:Show(true)
    return widget
end

local function makeButton(parent, name, style, callback)
    local button = parent:CreateChildWidget("button", name, 0, true)
    if style then button:SetStyle(style) end
    button:SetHandler("OnClick", function(_, mouseButton)
        if mouseButton ~= "RightButton" then callback() end
    end)
    button:Show(true)
    return button
end

local function makeFill(parent, color)
    local red, green, blue, alpha = unpack(colors[color])
    local drawable = parent:CreateColorDrawable(red, green, blue, alpha, "background")
    drawable:Show(true)
    return drawable
end

local function makeInput(parent, name, limit)
    local input = makeText(parent, "editboxmultiline", name, 15)
    input:SetMaxTextLength(limit)
    RAC.SafeCall(input, "SetCursorColorByColorKey", "white")
    local background = makeFill(parent, "card")
    background:AddAnchor("TOPLEFT", input, -4, -2)
    background:AddAnchor("BOTTOMRIGHT", input, 4, 1)
    return { input = input, background = background }
end

local Widgets = { Place = place, Text = makeText, Button = makeButton, Fill = makeFill, Input = makeInput, colors = colors }

local function sourceText(info)
    local lines = {
        info.mode,
        "Source  " .. info.source,
        "Last update  " .. info.updated
    }
    if info.reference then lines[#lines + 1] = "Reference  " .. info.reference end
    lines[#lines + 1] = ""
    lines[#lines + 1] = "Coverage limits"
    lines[#lines + 1] = info.missing
    if info.waiting then lines[#lines + 1] = "Still waiting for " .. info.waiting .. "." end
    lines[#lines + 1] = ""
    lines[#lines + 1] = "Manual input"
    lines[#lines + 1] = info.manual
    return table.concat(lines, "\n")
end

function UI:RefreshText()
    if not self.window or not self.window:IsVisible() then return end

    local page = RAC.State.page
    local module = RAC.Modules[page]
    local browsing = page == "trade" and not module.manual and not module.selected
    self.trade:Refresh(browsing and not self.details)
    local title = pageNames[page]
    if self.details then
        title = title .. " data details"
    elseif page == "trade" then
        if module.manual then title = "Delivery log" end
        if not module.manual and module.selected then title = "Pack details" end
    end
    self.pageTitle:SetText(title)

    self.body:Show(not self.details and not browsing)
    if not self.details and not browsing then
        local body = module:GetText()
        if self.lastBody ~= body then
            self.body:SetText(body)
            self.lastBody = body
        end
    end

    local info = RAC.Capabilities:PageInfo(page)
    local source = sourceText(info)
    if self.lastSource ~= source then
        self.source:SetText(source)
        self.lastSource = source
        self.mode:SetText(info.mode)
        local modeColor = info.mode == "Automatic" and "accent" or info.mode == "Partial" and "warm" or "muted"
        self.mode.style:SetColor(unpack(colors[modeColor]))
        self.sourceSummary:SetText(info.summary)
        self.sourceTime:SetText(info.updated == "Waiting for the first update" and info.updated or ("Updated " .. info.updated))
    end
    self.source:Show(self.details == true)
    self.dataButton:SetText(self.details and "Back to page" or "Data details")
    for index, button in ipairs(self.buttons) do
        local label = not self.details and module.actions and module.actions[index]
        button:Show(label ~= nil and label ~= false)
        if label then button:SetText(module.ActionLabel and module:ActionLabel(index) or label) end
    end

    if self.lastStatus ~= RAC.State.status or self.lastTone ~= RAC.State.tone then
        self.lastStatus, self.lastTone = RAC.State.status, RAC.State.tone
        self.status:SetText(self.lastStatus)
        self.status.style:SetColor(unpack(colors[self.lastTone == "error" and "error" or "accent"]))
    end
    self.status:Show(not self.details and self.lastStatus ~= "")
end

function UI:Layout(reloadValues)
    local window = self.window
    local page = RAC.State.page
    local module = RAC.Modules[page]
    local compact = RAC.Data.settings.compactMode
    local measured, screenWidth, screenHeight = RAC.SafeCall(UIParent, "GetExtent")
    if measured and type(screenWidth) == "number" and type(screenHeight) == "number"
        and screenWidth > 0 and screenHeight > 0 then
        compact = compact or screenWidth < 815 or screenHeight < 625
    end
    local width, height = compact and 664 or 794, compact and 556 or 600
    local margin, sidebarWidth, x, top = 15, 116, 148, 104
    local contentWidth, contentHeight = width - x - 18, height - top - 110
    local gap = 10
    local fieldWidth = math.floor((contentWidth - gap) / 2)
    local fields = module.fields or {}
    local values = reloadValues and module.Values and module:Values() or {}
    local fieldRows = math.ceil(#fields / 2)
    local fieldsTop = top + contentHeight - fieldRows * 46 + 3

    window:SetExtent(width, height)
    place(self.title, window, margin + 3, 9, width - 70, 33)
    place(self.headerLine, window, margin, 49, width - margin * 2, 1)
    place(self.rail, window, margin, 63, sidebarWidth, height - 78)
    for index, entry in ipairs(PAGES) do
        local y = 68 + (index - 1) * 32 + (index > 1 and 8 or 0) + (index > 6 and 8 or 0) + (index > 9 and 10 or 0)
        local button = self.navigation[index]
        place(button, window, margin + 7, y, sidebarWidth - 13, 28)
        if entry[1] == page then place(self.navAccent, window, margin + 2, y + 4, 3, 20) end
    end
    place(self.pageTitle, window, x, 60, contentWidth, 34)
    for index, row in ipairs(self.fields) do
        local label = fields[index]
        if label then
            local fieldX = x + ((index - 1) % 2) * (fieldWidth + gap)
            local y = fieldsTop + math.floor((index - 1) / 2) * 46
            row.label:SetText(label)
            place(row.label, window, fieldX, y, fieldWidth, 17)
            place(row.input, window, fieldX + 4, y + 20, fieldWidth - 8, 22)
            if reloadValues then row.input:SetText(tostring(values[index] or "")) end
        end
        local show = label ~= nil and not self.details
        row.label:Show(show)
        row.background:Show(show)
        row.input:Show(show)
    end

    local bodyHeight = contentHeight - fieldRows * 46 - (fieldRows > 0 and 6 or 0)
    place(self.body, window, x, top, contentWidth, bodyHeight)
    place(self.source, window, x, top, contentWidth, contentHeight)
    self.trade:Layout(x, top, contentWidth, contentHeight)

    place(self.status, window, x, height - 108, contentWidth, 21)
    local buttonWidth = math.floor((contentWidth - 2 * gap) / 3)
    for index, button in ipairs(self.buttons) do
        place(button, window, x + (index - 1) * (buttonWidth + gap), height - 83, buttonWidth, 28)
    end

    place(self.footerLine, window, x, height - 46, contentWidth, 1)
    place(self.mode, window, x, height - 40, 74, 16)
    place(self.sourceSummary, window, x + 76, height - 40, contentWidth - 195, 16)
    place(self.sourceTime, window, x, height - 23, contentWidth - 125, 15)
    place(self.dataButton, window, x + contentWidth - 116, height - 40, 116, 28)
    self:RefreshText()
end

function UI:SetPage(page)
    if page == RAC.State.page then
        if self.details then
            self.details = false
            self:Layout(false)
        end
        return
    end
    RAC.State.page = page
    self.details = false
    self.trade.picker = nil
    RAC.SetStatus("")
    RAC.Collectors:Refresh(page)
    self:Layout(true)
end

function UI:DoAction(index)
    local module = RAC.Modules[RAC.State.page]
    if not module.actions or not module.actions[index] or self.details then return end
    local values = {}
    for field = 1, #(module.fields or {}) do values[field] = self.fields[field].input:GetText() or "" end
    local previousCompact = RAC.Data.settings.compactMode
    local changed, resetValues = module:Action(index, values)
    if changed and not RAC.Records:Manual(RAC.State.page) then
        RAC.SetStatus(RAC.State.status .. " Kept for this session.", "error")
    end
    if resetValues or previousCompact ~= RAC.Data.settings.compactMode then
        self:Layout(resetValues)
    else
        self:RefreshText()
    end
end

function UI:Create()
    local window = createWindow("archeRageCompanionWindow")
    self.window = window
    self.details = false
    self.lastBody, self.lastStatus, self.lastSource = nil, nil, nil
    window:Show(false)
    window:AddAnchor("CENTER", "UIParent", 0, 0)
    window:Clickable(true)
    window:SetCloseOnEscape(true)
    window:EnableDrag(true)
    window:SetHandler("OnDragStart", function(widget) widget:StartMoving() end)
    window:SetHandler("OnDragStop", function(widget) widget:StopMovingOrSizing() end)
    window:SetDeletedHandler(function() self.window = nil end)

    local border = window:CreateDrawable("ui/common/default.dds", "main_bg", "background")
    border:AddAnchor("TOPLEFT", window, -4, -4)
    border:AddAnchor("BOTTOMRIGHT", window, 4, 4)
    border:Show(true)
    local background = makeFill(window, "window")
    background:AddAnchor("TOPLEFT", window, 0, 0)
    background:AddAnchor("BOTTOMRIGHT", window, 0, 0)

    self.rail = makeFill(window, "rail")
    self.headerLine = makeFill(window, "line")
    self.footerLine = makeFill(window, "line")
    self.navAccent = makeFill(window, "accent")
    self.title = makeText(window, "label", "arcTitle", 21)
    self.title:SetText(RAC.NAME)
    self.pageTitle = makeText(window, "label", "arcPageTitle", 23)
    local close = makeButton(window, "arcClose", "btn_close_default", function() window:Show(false) end)
    close:AddAnchor("TOPRIGHT", window, -9, 10)

    for index, entry in ipairs(PAGES) do
        local page = entry[1]
        local button = makeButton(window, "arcNav" .. page, "text_default", function() self:SetPage(page) end)
        button:SetText(entry[2])
        self.navigation[index] = button
    end
    for index = 1, 6 do
        local row = makeInput(window, "arcField" .. index, 120)
        row.label = makeText(window, "label", "arcFieldLabel" .. index, 13, "muted")
        self.fields[index] = row
    end

    self.body = makeText(window, "textbox", "arcBody", 16)
    self.source = makeText(window, "textbox", "arcSources", 15)
    self.mode = makeText(window, "label", "arcSourceMode", 13)
    self.sourceSummary = makeText(window, "label", "arcSourceSummary", 12, "muted")
    self.sourceTime = makeText(window, "label", "arcSourceTime", 12, "muted")
    self.status = makeText(window, "label", "arcStatus", 13, "accent")
    self.dataButton = makeButton(window, "arcDataDetails", "text_default", function()
        self.details = not self.details
        self:Layout(false)
    end)
    for index = 1, 3 do
        local action = index
        self.buttons[index] = makeButton(window, "arcAction" .. action, "text_default", function() self:DoAction(action) end)
    end
    self.trade = RAC.TradeView:Create(window, Widgets, function() self:RefreshText() end, function()
        RAC.SetStatus("")
        self:Layout(false)
    end)
    self:Layout(true)
end

function UI:Toggle(show)
    if type(show) ~= "boolean" then show = not (self.window and self.window:IsVisible()) end
    if show and not self.window then self:Create() end
    if self.window then
        if show then RAC.Collectors:Refresh(RAC.State.page) end
        self.window:Show(show)
        self:RefreshText()
    end
end

local LAUNCHER_SIZE = 36
local LAUNCHER_ASSET = "Addon/ArcheRageCompanion/art/companion.dds"

local function uiScale()
    local ok, scale = RAC.SafeCall(UIParent, "GetUIScale")
    return ok and type(scale) == "number" and scale > 0 and scale or 1
end

local function positionLauncher(button)
    local settings = RAC.Data.settings
    local scale = uiScale()
    local x = settings.launcherX and settings.launcherX / scale or 24
    local y = settings.launcherY and settings.launcherY / scale or 170
    local measured, width, height = RAC.SafeCall(UIParent, "GetExtent")
    if measured and type(width) == "number" and type(height) == "number" and width > 0 and height > 0 then
        x = math.max(0, math.min(x, width - LAUNCHER_SIZE))
        y = math.max(0, math.min(y, height - LAUNCHER_SIZE))
    end
    button:RemoveAllAnchors()
    button:AddAnchor("TOPLEFT", "UIParent", x, y)
end

local function createLauncher()
    local button = UIParent:CreateWidget("button", "archeRageCompanionLauncher", "UIParent", "")
    button:SetExtent(LAUNCHER_SIZE, LAUNCHER_SIZE)
    button:SetText("")
    button:EnableDrag(true)

    local icon = button:CreateIconDrawable("artwork")
    local loaded, result = RAC.SafeCall(icon, "AddTexture", LAUNCHER_ASSET)
    if loaded and result ~= false then
        icon:SetExtent(LAUNCHER_SIZE, LAUNCHER_SIZE)
        icon:AddAnchor("CENTER", button, 0, 0)
        icon:SetVisible(true)
    else
        button:SetStyle("text_default")
        button:SetText("ARC")
        button:SetExtent(LAUNCHER_SIZE, LAUNCHER_SIZE)
    end

    local tooltip = makeText(button, "label", "arcLauncherTooltip", 12)
    tooltip:SetText(RAC.NAME .. "  |  Drag to move")
    tooltip:SetExtent(220, 26)
    tooltip:AddAnchor("TOPLEFT", button, 0, LAUNCHER_SIZE + 4)
    local tooltipBackground = makeFill(tooltip, "window")
    tooltipBackground:AddAnchor("TOPLEFT", tooltip, -5, 0)
    tooltipBackground:AddAnchor("BOTTOMRIGHT", tooltip, 4, 0)
    tooltipBackground:Show(true)
    tooltip:Show(false)
    positionLauncher(button)

    local dragging, clickAfter = false, 0
    button:SetHandler("OnEnter", function()
        if not dragging then
            tooltip:Show(true)
        end
    end)
    button:SetHandler("OnLeave", function()
        tooltip:Show(false)
    end)
    button:SetHandler("OnClick", function(_, mouseButton)
        if mouseButton ~= "RightButton" and not dragging and RAC.Events.now >= clickAfter then
            tooltip:Show(false)
            UI:Toggle()
        end
    end)
    button:SetHandler("OnDragStart", function(widget)
        dragging = true
        tooltip:Show(false)
        widget:StartMoving()
    end)
    button:SetHandler("OnDragStop", function(widget)
        widget:StopMovingOrSizing()
        dragging = false
        clickAfter = RAC.Events.now + 150
        local ok, x, y = RAC.SafeCall(widget, "GetOffset")
        if ok and type(x) == "number" and type(y) == "number" then
            local scale = uiScale()
            local horizontal = RAC.ReadInteger(math.floor(math.max(0, x) * scale + 0.5), 0, 32768)
            local vertical = RAC.ReadInteger(math.floor(math.max(0, y) * scale + 0.5), 0, 32768)
            if horizontal and vertical then
                RAC.Data.settings.launcherX, RAC.Data.settings.launcherY = horizontal, vertical
                positionLauncher(widget)
                RAC.Records:Manual("settings")
            end
        end
    end)
    button:Show(true)
    return button
end

local launcher = createLauncher()

local controller = createWindow("archeRageCompanionController")
controller:SetExtent(1, 1)
controller:AddAnchor("BOTTOMRIGHT", "UIParent", 0, 0)
controller:Clickable(false)
controller:Show(true)

RAC.Events:Listen("window", { "ENTERED_WORLD", "LEAVING_WORLD_STARTED", "LEAVING_WORLD_CANCELED" }, function(event)
    local showLauncher = event ~= "LEAVING_WORLD_STARTED"
    launcher:Show(showLauncher)
    if not showLauncher then
        UI:Toggle(false)
        RAC.Records:Flush(RAC.Events.now)
    end
end)
RAC.Events:Start(controller)
RAC.Collectors:Start()
RAC.Modules.fishing:Start()
RAC.Events:Every("reminders", 1000, function()
    if RAC.Modules.farming:CheckTimers(os.time()) then
        RAC.Records:Changed()
    end
    if RAC.State.page == "fishing" or RAC.State.page == "farming" or RAC.State.page == "home" then
        UI:RefreshText()
    end
end)

ADDON:RegisterContentTriggerFunc(MENU_ID, function(show) UI:Toggle(show) end)
local added, result = RAC.SafeCall(ADDON, "AddEscMenuButton", 5, MENU_ID, "tgos", RAC.NAME)
if not added or result == false then
    X2:AddEscMenuButton(5, MENU_ID, "tgos", RAC.NAME)
end
RAC.Notify(RAC.NAME .. " " .. RAC.VERSION .. " loaded. Click the Companion button on your HUD to open it.")
