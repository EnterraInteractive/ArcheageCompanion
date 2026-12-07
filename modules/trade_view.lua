local View = {}
RAC.TradeView = View

local Trade = RAC.Modules.trade
local catalog = RAC.TradeCatalog
local PAGE_SIZE = 4
local CHOICES_PER_PAGE = 12
local origins, originLabels, destinations = {}, {}, { { label = "Any destination" } }

for _, pack in pairs(catalog.packs) do
    local origin = pack.origin
    if origin and not originLabels[origin] then
        originLabels[origin] = catalog.zones[origin]
        origins[#origins + 1] = { id = origin, label = originLabels[origin] }
    end
end
table.sort(origins, function(left, right) return left.label < right.label end)
for _, destination in ipairs(catalog.destinations) do
    destinations[#destinations + 1] = { id = destination.id, label = catalog.zones[destination.id] }
end
table.sort(destinations, function(left, right) return left.label < right.label end)

function View:CurrentOrigin()
    local zone = Trade:CurrentZone()
    return originLabels[zone] and zone or nil
end

function View:OriginChoices()
    local current = self:CurrentOrigin()
    local choices = {
        { id = "current", label = current and ("Your zone: " .. originLabels[current]) or "Follow my zone" },
        { id = false, label = "All origins" }
    }
    for _, choice in ipairs(origins) do choices[#choices + 1] = choice end
    return choices
end

function View:Create(window, widgets, refresh, relayout)
    local view = setmetatable({
        window = window, widgets = widgets, page = 1, menuPage = 1, from = "current",
        rows = {}, options = {}, shown = {}, choices = {}
    }, { __index = self })

    local function openPicker(which)
        view.picker, view.menuPage = which, 1
        refresh()
    end

    view.originLabel = widgets.Text(window, "label", "arcTradeOriginLabel", 13, "muted")
    view.originLabel:SetText("From")
    view.destinationLabel = widgets.Text(window, "label", "arcTradeDestinationLabel", 13, "muted")
    view.destinationLabel:SetText("Deliver to")
    view.originButton = widgets.Button(window, "arcTradeOrigin", "text_default", function() openPicker("origin") end)
    view.destinationButton = widgets.Button(window, "arcTradeDestination", "text_default", function() openPicker("destination") end)
    view.searchLabel = widgets.Text(window, "label", "arcTradeSearchLabel", 13, "muted")
    view.searchLabel:SetText("Pack name")
    view.search = widgets.Input(window, "arcTradeSearch", 80)
    local function findPacks()
        local query = RAC.CleanText(view.search.input:GetText(), 80)
        view.query, view.page = query and query:lower(), 1
        refresh()
    end
    view.search.input:SetHandler("OnEnterPressed", findPacks)
    view.searchButton = widgets.Button(window, "arcTradeFind", "text_default", findPacks)
    view.searchButton:SetText("Find")
    view.empty = widgets.Text(window, "textbox", "arcTradeEmpty", 15, "muted")
    view.empty:SetText("No packs match these choices. Try a different zone, destination or pack name.")
    view.browseWidgets = {
        view.originLabel, view.originButton, view.destinationLabel, view.destinationButton,
        view.searchLabel, view.search.input, view.search.background, view.searchButton
    }

    for index = 1, PAGE_SIZE do
        local position = index
        local button = widgets.Button(window, "arcTradePack" .. index, nil, function()
            Trade:Select(view.shown[position])
            relayout()
        end)
        local background = widgets.Fill(button, "card")
        background:AddAnchor("TOPLEFT", button, 0, 0)
        background:AddAnchor("BOTTOMRIGHT", button, 0, 0)
        button:SetHandler("OnEnter", function() background:SetColor(unpack(widgets.colors.hover)) end)
        button:SetHandler("OnLeave", function() background:SetColor(unpack(widgets.colors.card)) end)
        local row = {
            button = button,
            name = widgets.Text(button, "label", "arcTradePackName" .. index, 15),
            route = widgets.Text(button, "label", "arcTradePackRoute" .. index, 12, "muted"),
            amount = widgets.Text(button, "label", "arcTradePackAmount" .. index, 15, "accent"),
            note = widgets.Text(button, "label", "arcTradePackNote" .. index, 11, "muted")
        }
        row.amount.style:SetAlign(ALIGN_RIGHT)
        row.note.style:SetAlign(ALIGN_RIGHT)
        view.rows[index] = row
    end

    view.pickerTitle = widgets.Text(window, "label", "arcTradePickerTitle", 17)
    view.cancelPicker = widgets.Button(window, "arcTradePickerCancel", "text_default", function()
        view.picker = nil
        refresh()
    end)
    view.cancelPicker:SetText("Cancel")
    for index = 1, CHOICES_PER_PAGE do
        local position = index
        view.options[index] = widgets.Button(window, "arcTradeChoice" .. index, "text_default", function()
            local choice = view.choices[position]
            if not choice then return end
            if view.picker == "origin" then
                view.from = choice.id
            else
                view.to = choice.id
            end
            view.picker, view.page = nil, 1
            refresh()
        end)
    end

    view.observation = widgets.Text(window, "textbox", "arcTradeObservation", 12, "muted")
    view.results = widgets.Text(window, "label", "arcTradeResults", 13, "muted")
    view.previous = widgets.Button(window, "arcTradePrevious", "text_default", function()
        if view.picker then view.menuPage = view.menuPage - 1 else view.page = view.page - 1 end
        refresh()
    end)
    view.previous:SetText("Previous")
    view.next = widgets.Button(window, "arcTradeNext", "text_default", function()
        if view.picker then view.menuPage = view.menuPage + 1 else view.page = view.page + 1 end
        refresh()
    end)
    view.next:SetText("Next")
    return view
end

function View:Layout(x, y, width, height)
    local place, window = self.widgets.Place, self.window
    local half = math.floor((width - 12) / 2)
    place(self.originLabel, window, x, y, half, 16)
    place(self.destinationLabel, window, x + half + 12, y, half, 16)
    place(self.originButton, window, x, y + 18, half, 29)
    place(self.destinationButton, window, x + half + 12, y + 18, half, 29)
    place(self.searchLabel, window, x, y + 54, 75, 26)
    place(self.search.input, window, x + 80, y + 55, width - 164, 24)
    place(self.searchButton, window, x + width - 78, y + 53, 78, 28)
    place(self.empty, window, x, y + 106, width, 80)

    for index, row in ipairs(self.rows) do
        local amountWidth = 112
        local nameWidth = width - amountWidth - 30
        place(row.button, window, x, y + 88 + (index - 1) * 48, width, 46)
        place(row.name, row.button, 11, 2, nameWidth, 22)
        place(row.route, row.button, 11, 24, nameWidth, 18)
        place(row.amount, row.button, width - amountWidth - 10, 2, amountWidth, 22)
        place(row.note, row.button, width - amountWidth - 10, 24, amountWidth, 18)
    end

    place(self.pickerTitle, window, x, y, width - 96, 30)
    place(self.cancelPicker, window, x + width - 89, y, 89, 28)
    for index, option in ipairs(self.options) do
        local column, row = (index - 1) % 2, math.floor((index - 1) / 2)
        place(option, window, x + column * (half + 12), y + 42 + row * 37, half, 31)
    end

    place(self.observation, window, x, y + 280, width, 31)
    local bottom = y + height - 30
    place(self.results, window, x, bottom, width - 185, 28)
    place(self.previous, window, x + width - 178, bottom, 87, 28)
    place(self.next, window, x + width - 83, bottom, 83, 28)
end

function View:Refresh(visible)
    if not visible and self.visible == false then return end
    self.visible = visible
    local browsing = visible and not self.picker
    local picking = visible and self.picker ~= nil
    for _, widget in ipairs(self.browseWidgets) do widget:Show(browsing) end
    self.pickerTitle:Show(picking)
    self.cancelPicker:Show(picking)

    local total, first, last = 0, 1, 0
    if picking then
        local from = self.picker == "origin"
        local choices = from and self:OriginChoices() or destinations
        self.pickerTitle:SetText(from and "Choose a starting zone" or "Choose a destination")
        total = #choices
        self.menuPage = math.max(1, math.min(self.menuPage, math.ceil(total / CHOICES_PER_PAGE)))
        first = (self.menuPage - 1) * CHOICES_PER_PAGE + 1
        last = math.min(total, first + CHOICES_PER_PAGE - 1)
        for index = 1, CHOICES_PER_PAGE do self.choices[index] = choices[first + index - 1] end
    elseif browsing then
        local origin = self.from == "current" and self:CurrentOrigin() or self.from
        if origin == "current" then origin = nil end
        if origin ~= self.activeOrigin then self.activeOrigin, self.page = origin, 1 end
        local fromLabel = originLabels[origin]
        self.originButton:SetText(fromLabel and (self.from == "current" and ("Your zone: " .. fromLabel) or fromLabel) or "All origins")
        self.destinationButton:SetText(catalog.zones[self.to] or "Any destination")
        local plans = Trade:Plans(self.to, origin, self.query)
        total = #plans
        self.page = math.max(1, math.min(self.page, math.ceil(total / PAGE_SIZE)))
        first = (self.page - 1) * PAGE_SIZE + 1
        last = math.min(total, first + PAGE_SIZE - 1)
        for index = 1, PAGE_SIZE do self.shown[index] = plans[first + index - 1] end
    end

    for index, button in ipairs(self.options) do
        local choice = self.choices[index]
        button:Show(picking and choice ~= nil)
        if picking and choice then button:SetText(choice.label) end
    end
    for index, row in ipairs(self.rows) do
        local plan = self.shown[index]
        row.button:Show(browsing and plan ~= nil)
        if browsing and plan then
            row.name:SetText(plan.name)
            row.route:SetText(Trade:RouteLabel(plan))
            row.amount:SetText(RAC.FormatGold(plan.margin or plan.payout))
            row.amount.style:SetColor(unpack(self.widgets.colors[plan.margin and "accent" or "text"]))
            row.note:SetText(plan.margin and "Margin estimate" or "Payout estimate")
        end
    end

    local observation = browsing and Trade:ObservedText()
    self.observation:Show(type(observation) == "string")
    if observation then self.observation:SetText(observation) end
    self.empty:Show(browsing and total == 0)
    self.previous:Show(visible and first > 1)
    self.next:Show(visible and last < total)
    self.results:Show(visible and total > 0)
    if total == 1 then
        self.results:SetText("1 matching route")
    elseif total > 1 then
        local kind = picking and "zones" or "routes"
        self.results:SetText(string.format("%d-%d of %d %s", first, last, total, kind))
    end
end
