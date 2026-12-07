-- One client event receiver and scheduler for all collectors.
-- The client still invokes OnUpdate each frame, but addon work is coalesced
-- to a 20 Hz scheduler. Collector intervals are measured against elapsed time.
local Events = {
    listeners = {}, registered = {}, observed = {}, pending = {}, timers = {},
    subscribers = {}, failures = {}, now = 0, world = true,
    schedulerStep = 0.05, schedulerElapsed = 0
}
RAC.Events = Events

function Events:Listen(owner, events, callback)
    for _, event in ipairs(events) do
        if UIEVENT_TYPE[event] == event then
            local listeners = self.listeners[event] or {}
            listeners[owner] = callback
            self.listeners[event] = listeners
        end
    end
end

function Events:IsRegistered(event)
    return self.registered[event] == true
end

-- A burst of equivalent events schedules one snapshot at the earliest due time.
function Events:Queue(key, delay, callback)
    if self.world and not self.pending[key] then
        self.pending[key] = { due = self.now + delay, callback = callback }
    end
end

function Events:Every(key, interval, callback)
    self.timers[key] = { interval = interval, due = self.now + interval, callback = callback }
end

function Events:Run(owner, callback, ...)
    local ok = pcall(callback, ...)
    self.failures[owner] = not ok and os.time() or nil
end

function Events:Dispatch(event, ...)
    self.observed[event] = os.time()
    if event == "LEAVING_WORLD_STARTED" then
        self.world = false
        self.pending = {}
    elseif event == "ENTERED_WORLD" or event == "LEAVING_WORLD_CANCELED" then
        self.world = true
    elseif not self.world then
        return
    end
    for owner, callback in pairs(self.listeners[event] or {}) do
        self:Run(owner, callback, event, ...)
    end
end

function Events:Subscribe(topic, owner, callback)
    local listeners = self.subscribers[topic] or {}
    listeners[owner] = callback
    self.subscribers[topic] = listeners
end

function Events:Publish(topic, ...)
    for owner, callback in pairs(self.subscribers[topic] or {}) do
        self:Run(owner, callback, ...)
    end
end

function Events:Start(window)
    window:SetHandler("OnEvent", function(_, event, ...)
        self:Dispatch(event, ...)
    end)
    for event in pairs(self.listeners) do
        local ok, result = RAC.SafeCall(window, "RegisterEvent", event)
        self.registered[event] = ok and result ~= false
    end
    window:SetHandler("OnUpdate", function(_, delta)
        if type(delta) ~= "number" or delta <= 0 then
            return
        end

        -- Keep the clock precise, but avoid walking queues, timers, and storage
        -- on every rendered frame. A 50 ms step is comfortably below the
        -- precision needed by collector fallbacks and short event coalescing.
        self.now = self.now + delta
        self.schedulerElapsed = self.schedulerElapsed + delta
        if self.schedulerElapsed < self.schedulerStep then
            return
        end
        self.schedulerElapsed = self.schedulerElapsed % self.schedulerStep

        if next(self.pending) then
            local ready = {}
            for key, task in pairs(self.pending) do
                if task.due <= self.now then
                    self.pending[key] = nil
                    ready[key] = task.callback
                end
            end
            for key, callback in pairs(ready) do
                self:Run(key, callback)
            end
        end
        if self.world then
            for key, timer in pairs(self.timers) do
                if timer.due <= self.now then
                    timer.due = self.now + timer.interval
                    self:Run(key, timer.callback)
                end
            end
        end
        RAC.Records:Flush(self.now)
    end)
end
