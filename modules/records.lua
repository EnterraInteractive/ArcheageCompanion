-- Persist normalized records and retain the last good value after a failed read.
local Records = { dirty = false, retryAt = 0, lastFreshnessRefresh = 0 }
RAC.Records = Records
RAC.Data.records = RAC.Data.records or {}
RAC.Data.manualUpdates = RAC.Data.manualUpdates or {}

local function equal(left, right)
    if left == right then
        return true
    end
    if type(left) ~= "table" or type(right) ~= "table" then
        return false
    end
    for key, value in pairs(left) do
        if not equal(value, right[key]) then
            return false
        end
    end
    for key in pairs(right) do
        if left[key] == nil then
            return false
        end
    end
    return true
end

function Records:GetEntry(key)
    local record = RAC.Data.records[key]
    if type(record) == "table" and type(record.source) == "string"
        and type(record.value) == "table" and RAC.ReadInteger(record.at, 0, 32503680000) then
        return record
    end
end

function Records:Get(key)
    local record = self:GetEntry(key)
    return record and record.value or {}
end

function Records:GetManualTime(page)
    return RAC.ReadInteger(RAC.Data.manualUpdates[page], 0, 32503680000)
end

function Records:Manual(page)
    RAC.Data.manualUpdates[page] = os.time()
    return self:Commit()
end

function Records:Put(key, source, value, partial)
    local now = os.time()
    RAC.Capabilities:Report(key, now, source, partial)
    local old = self:GetEntry(key)
    if not old or old.source ~= source or not equal(old.value, value) then
        RAC.Data.records[key] = { at = now, source = source, value = value }
        self:Changed()
        return true
    end

    -- Keep the visible page's "last update" indicator honest without
    -- rebuilding it on every unchanged fallback poll.
    local ui = RAC.UI
    local window = ui and ui.window
    local page = RAC.Capabilities.pages[RAC.State.page]
    local visibleDataset = false
    if page and window and window:IsVisible() then
        for _, dataset in ipairs(page.data) do
            if dataset == key then
                visibleDataset = true
                break
            end
        end
    end
    if visibleDataset and now - self.lastFreshnessRefresh >= 30 then
        self.lastFreshnessRefresh = now
        self:Refresh()
    end
    return false
end

function Records:Log(key, source, value, maximum)
    local history = RAC.Data.history[key]
    if type(history) ~= "table" then
        history = {}
        RAC.Data.history[key] = history
    end
    history[#history + 1] = { at = os.time(), source = source, value = value }
    if #history > maximum then
        table.remove(history, 1)
    end
    self.dirty = true
end

function Records:Refresh()
    if RAC.UI then
        RAC.UI:RefreshText()
    end
end

function Records:Changed()
    self.dirty = true
    self:Refresh()
end

function Records:Commit()
    self.dirty = true
    self.retryAt = 0
    return self:Flush(RAC.Events.now)
end

function Records:Flush(now)
    if self.dirty and now >= self.retryAt then
        if RAC.Save() then
            local recovered = self.retryAt > 0
            self.dirty = false
            self.retryAt = 0
            if recovered then
                RAC.SetStatus("Pending changes saved.")
                self:Refresh()
            end
        else
            self.retryAt = now + 5000
        end
    end
    return not self.dirty
end
