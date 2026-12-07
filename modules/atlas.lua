local Atlas = {
    fields = { "Optional location note" },
    actions = { "Add Note", "Next Note", "Remove Shown Note" },
    index = 1
}
RAC.Modules.atlas = Atlas

function Atlas:GetText()
    local current = RAC.Records:Get("location")
    local lines = {}
    local area = RAC.CleanText(current.name, 90)
    if area then
        lines[#lines + 1] = "Last observed zone: " .. area
        local visits = RAC.Data.history.location
        if type(visits) == "table" and #visits > 1 then
            lines[#lines + 1] = "Recent visits"
            for index = #visits - 1, math.max(1, #visits - 4), -1 do
                local visit = visits[index]
                local name = type(visit) == "table" and type(visit.value) == "table" and RAC.CleanText(visit.value.name, 90)
                local at = name and RAC.ReadInteger(visit.at, 0, 32503680000)
                if at then lines[#lines + 1] = os.date("%m/%d %H:%M", at) .. "  " .. name end
            end
        end
    else
        lines[#lines + 1] = "Waiting for the client to report your zone."
    end
    local notes = RAC.Data.notes
    if notes[self.index] then
        lines[#lines + 1] = ""
        lines[#lines + 1] = string.format("Location note %d of %d", self.index, #notes)
        lines[#lines + 1] = notes[self.index]
    end
    return table.concat(lines, "\n")
end

function Atlas:Action(index, values)
    local notes = RAC.Data.notes
    if index == 1 then
        local note = RAC.CleanText(values[1], 120)
        if not note then
            RAC.SetStatus("Enter a short location note.", "error")
            return
        end
        if #notes >= RAC.MAX_NOTES then
            RAC.SetStatus("The atlas is full. Remove a note to make room.", "error")
            return
        end
        notes[#notes + 1] = note
        self.index = #notes
        RAC.SetStatus("Location note added.")
        return true, true
    end
    if not notes[self.index] then
        RAC.SetStatus("There are no location notes.")
        return
    end
    if index == 2 then
        self.index = self.index % #notes + 1
        return
    end
    table.remove(notes, self.index)
    self.index = math.max(1, math.min(self.index, #notes))
    RAC.SetStatus("Location note removed.")
    return true
end
