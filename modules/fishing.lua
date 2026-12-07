-- Sport fishing cues. A completed cue sequence does not establish a catch.
local Fishing = { actions = { "Reset cue stats", "Log a catch", "Undo one catch" } }
RAC.Modules.fishing = Fishing

local slots = { [5264] = 4, [5265] = 3, [5267] = 5, [5266] = 6, [5508] = 7 }
local events = RAC.Events
local api = RAC.Capabilities
local saved = RAC.Records:Get("fishing")
for _, key in ipairs({ "encounters", "prompts", "changes", "ended", "activeSeconds" }) do
    Fishing[key] = RAC.ReadInteger(saved[key], 0, RAC.MAX_COUNT) or 0
end

local function detectSlot(target)
    if not target or target == 0 or target == "0" or target == "" then
        return nil
    end
    local ok, count = api:Read("UNIT", "UnitBuffCount", "target")
    count = ok and RAC.ReadInteger(count, 0, 1024)
    if not count then
        return nil, "Target buff data unavailable."
    end
    for index = 1, count do
        local found, info = api:Read("UNIT", "UnitBuff", "target", index)
        local slot = found and type(info) == "table" and slots[tonumber(info.buff_id)]
        if slot then
            local zoneOk, zone = api:Read("UNIT", "GetCurrentZoneGroup")
            if zoneOk and tonumber(zone) then
                return tonumber(zone) == 49 and slot - 1 or slot
            end
            return nil, "Fishing target detected. Zone unavailable."
        end
    end
end

function Fishing:Persist()
    RAC.Records:Put("fishing", "X2Unit fishing buff cues", {
        encounters = self.encounters, prompts = self.prompts, changes = self.changes,
        ended = self.ended, activeSeconds = math.floor(self.activeSeconds)
    }, true)
end

function Fishing:EndSequence()
    if not self.target then
        return false
    end
    self.ended = self.ended + 1
    self.activeSeconds = self.activeSeconds + (events.now - self.activeAt) / 1000
    self.target, self.slot, self.activeAt = nil, nil, nil
    return true
end

function Fishing:Sample()
    local available, target = api:Read("UNIT", "GetTargetUnitId")
    local slot, warning = detectSlot(available and target)
    local previousWarning = self.warning
    self.warning = not available and "Fishing detection is unavailable." or warning
    if available and not warning and not RAC.Capabilities.results.fishing then
        RAC.Capabilities:Report("fishing", os.time(), "X2Unit target and buff reads", true)
    end

    if not slot then
        local ended = self:EndSequence()
        if ended then
            self:Persist()
        elseif previousWarning ~= self.warning then
            RAC.Records:Refresh()
        end
        return
    end
    if target ~= self.target then
        self:EndSequence()
        self.target, self.activeAt = target, events.now
        self.encounters = self.encounters + 1
    elseif slot ~= self.slot then
        self.changes = self.changes + 1
    end
    if slot ~= self.slot then
        self.slot = slot
        self.prompts = self.prompts + 1
        RAC.Records:Log("fishing", "X2Unit fishing buff cue", { slot = slot }, 100)
        self:Persist()
        RAC.Notify("Fishing: use mode action-bar slot " .. slot .. ".")
    end
end

local function schedule()
    events:Queue("fishing", 75, function() Fishing:Sample() end)
end

events:Listen("fishing", api.providers.fishing.events, schedule)
events:Listen("fishing", { "LEAVING_WORLD_STARTED" }, function()
    if Fishing:EndSequence() then
        Fishing:Persist()
    end
end)

function Fishing:Start()
    schedule()
    if not events:IsRegistered("BUFF_UPDATE") or not events:IsRegistered("TARGET_CHANGED") then
        events:Every("fishing", 500, function() self:Sample() end)
    end
end

function Fishing:GetText()
    local current = self.warning or "Target a fish during sport fishing to see which skill to use."
    if self.slot then
        current = "Press slot " .. self.slot .. " on your fishing action bar."
    end
    local seconds = self.activeSeconds + (self.activeAt and ((events.now - self.activeAt) / 1000) or 0)
    return string.format("%s\n\nCatches you logged: %d\n\nFishing cues\nRecorded sequences: %d\nPrompts: %d\nSkill changes: %d\nSequences ended: %d\nDetection time: %s",
        current, RAC.Data.manualCatches, self.encounters, self.prompts, self.changes, self.ended, RAC.FormatDuration(seconds))
end

function Fishing:Action(index)
    if index == 2 or index == 3 then
        local before = RAC.Data.manualCatches
        local after = index == 2 and math.min(before + 1, RAC.MAX_COUNT) or math.max(before - 1, 0)
        if after == before then
            RAC.SetStatus(index == 2 and "Catch count is full." or "You have no catches to undo.")
            return
        end
        RAC.Data.manualCatches = after
        RAC.SetStatus(index == 2 and "Catch logged." or "Removed one manual catch.")
        return true
    end

    self.encounters = self.target and 1 or 0
    self.prompts = self.slot and 1 or 0
    self.changes, self.ended, self.activeSeconds = 0, 0, 0
    self.activeAt = self.target and events.now or nil
    self:Persist()
    RAC.SetStatus("Fishing cue stats reset.")
    return true
end
