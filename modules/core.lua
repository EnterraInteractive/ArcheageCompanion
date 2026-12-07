-- Shared runtime for ArcheRage Companion.
RAC = {
    VERSION = "1.4.8",
    NAME = "ArcheRage Companion",
    MAX_COPPER = 999999999999,
    MAX_COUNT = 2147483647,
    MAX_NOTES = 100,
    Modules = {},
    State = { page = "home", status = "", tone = "normal" }
}

function RAC.SafeCall(object, method, ...)
    local operation = object and object[method]
    if type(operation) ~= "function" then
        return false
    end
    return pcall(operation, object, ...)
end

function RAC.SetStatus(message, tone)
    RAC.State.status = message
    RAC.State.tone = tone or "normal"
end

function RAC.Notify(message)
    if RAC.Data.settings.showNotifications then
        RAC.Capabilities:Read("CHAT", "DispatchChatMessage", CMF_SYSTEM, "[ARC] " .. message)
    end
end

function RAC.ReadInteger(value, minimum, maximum)
    if type(value) == "string" then
        if not value:match("^%s*[-+]?%d+%s*$") then
            return nil
        end
        value = tonumber(value)
    end
    if type(value) == "number" and value >= minimum and value <= maximum and value % 1 == 0 then
        return value
    end
end

function RAC.ReadCopper(value, allowNegative)
    return RAC.ReadInteger(value, allowNegative and -RAC.MAX_COPPER or 0, RAC.MAX_COPPER)
end

function RAC.CleanText(value, maxBytes)
    if type(value) ~= "string" then
        return nil
    end
    local text = value:gsub("%c", " "):gsub("|", "/"):match("^%s*(.-)%s*$")
    if text ~= "" and #text <= maxBytes then
        return text
    end
end

function RAC.FormatDuration(seconds)
    local whole = math.max(0, math.floor(seconds))
    local hours = math.floor(whole / 3600)
    local minutes = math.floor(whole / 60) % 60
    local remainder = whole % 60
    if hours > 0 then
        return string.format("%dh %02dm %02ds", hours, minutes, remainder)
    end
    if minutes > 0 then
        return string.format("%dm %02ds", minutes, remainder)
    end
    return string.format("%ds", remainder)
end

function RAC.FormatGold(copper)
    local amount = math.abs(copper)
    return string.format("%s%dg %02ds %02dc", copper < 0 and "-" or "",
        math.floor(amount / 10000), math.floor(amount / 100) % 100, amount % 100)
end
