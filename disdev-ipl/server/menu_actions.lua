-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Actions of the in-game menu, server side (docs/NUI.md 3): read, apply, enable, reset, undo, teleport. Each one gets
-- a player whose access was checked and data of a limited size (server/menu.lua), checks the values against the
-- catalogue, changes the state through DisDevIpl.Api and returns `ok, reason, detail, data`.

DisDevIpl = DisDevIpl or {}
local Menu = DisDevIpl.Menu or {}
DisDevIpl.Menu = Menu

local function S()
    return DisDevIpl.State
end
local function U()
    return DisDevIpl.Util
end

Menu.MAX_ID = 64 -- longest id of a place in a request
Menu.UNDO_MS = 8000 -- the page offers undo for 6 s; 2 s more for the network

Menu.undos = Menu.undos or {} -- [src] = { at, items = { { id, before, after } } }

-- Console line and undo ------------------------------------------------------------------------------------

---Short text of a patch for the console line: style warm, tint 3, options cash_01 on...
---@param patch table checked patch
---@return string
function Menu.describePatch(patch)
    local parts = {}
    if patch.style ~= nil then
        parts[#parts + 1] = 'style ' .. tostring(patch.style)
    end
    if patch.tint ~= nil then
        parts[#parts + 1] = 'tint ' .. tostring(patch.tint)
    end
    for _, field in ipairs({ 'tints', 'variants', 'options' }) do
        local map = patch[field]
        if type(map) == 'table' then
            for _, k in ipairs(U().sortedKeys(map)) do
                local v = map[k]
                if v == true then
                    v = 'on'
                elseif v == false then
                    v = field == 'variants' and 'none' or 'off'
                end
                parts[#parts + 1] = ('%s %s'):format(k, tostring(v))
            end
        end
    end
    if patch.sign ~= nil then
        parts[#parts + 1] = ('sign "%s"'):format(tostring(patch.sign))
    end
    return U().clip(table.concat(parts, ', '), 200)
end

local function logChange(src, id, text)
    U().log('%s (menu): %s %s', U().clip(GetPlayerName(src) or '?', 32), id, text)
end

---Takes the snapshot of interiors before a change.
---@param ids string[]
---@return table[] { { id, before } }
local function before(ids)
    local items = {}
    for _, id in ipairs(ids) do
        items[#items + 1] = { id = id, before = S().snapshot(id) }
    end
    return items
end

local function sameSnap(a, b)
    return a.enabled == b.enabled and DisDevIpl.Choices.same(a.global, b.global)
end

---Keeps the way back of a change when something changed. Returns true when an undo is kept.
---@param src integer
---@param items table[] from before()
---@return boolean
local function keepUndo(src, items)
    local changed = {}
    for _, item in ipairs(items) do
        item.after = S().snapshot(item.id)
        if not sameSnap(item.before, item.after) then
            changed[#changed + 1] = item
        end
    end
    if #changed == 0 then
        return false
    end
    Menu.undos[src] = { at = GetGameTimer(), items = changed }
    return true
end

-- Actions (names accepted from the client: Menu.Actions) ---------------------------------------------------

---Reads the interior id of a request: a string of at most 64 characters known by the catalogue.
---@param data table
---@return table|nil entry
local function entryOf(data)
    local id = data.id
    if type(id) ~= 'string' or #id > Menu.MAX_ID then
        return nil
    end
    return DisDevIpl.Catalogue.byId[id]
end

local function refuse(reason, detail)
    return false, reason, detail
end

---A choice made in the menu on a place that is off turns it on, so the world shows what was picked (a world state
---such as the Paleto Bay house starts off: picking "Destroyed" alone used to change nothing). Left off when an
---exclusive place is on (turning it on would switch that one off: the switch asks first). Returns true when turned on.
---@param entry table
---@return boolean
function Menu.turnOnWithChoice(entry)
    if S().isEnabled(entry) or not S().switchable(entry) then
        return false
    end
    for _, otherId in ipairs(entry.exclusiveWith) do
        local other = DisDevIpl.Catalogue.byId[otherId]
        if other and S().isEnabled(other) then
            return false
        end
    end
    return DisDevIpl.Api.SetEnabled(entry.id, true) == true
end

local Actions = {}
Menu.Actions = Actions

function Actions.get(src, data)
    local entry = entryOf(data)
    if not entry then
        return refuse('unknown_interior')
    end
    return true, nil, nil, { interior = Menu.detail(entry, src) }
end

function Actions.apply(src, data)
    local entry = entryOf(data)
    if not entry then
        return refuse('unknown_interior')
    end
    if type(data.patch) ~= 'table' then
        return refuse('invalid_choice', 'choices must be a table')
    end
    local items = before({ entry.id })
    local ok, reason, detail = DisDevIpl.Api.SetStyle(entry.id, data.patch)
    if not ok then
        return refuse(reason, detail)
    end
    local turnedOn = Menu.turnOnWithChoice(entry)
    local undo = keepUndo(src, items)
    if undo then
        logChange(src, entry.id, Menu.describePatch(data.patch) .. (turnedOn and ', enabled' or ''))
    end
    return true, nil, nil, { choices = S().effective(entry), summary = Menu.summary(entry), undo = undo }
end

function Actions.enable(src, data)
    local entry = entryOf(data)
    if not entry then
        return refuse('unknown_interior')
    end
    if type(data.on) ~= 'boolean' then
        return refuse('invalid_choice', 'state must be true or false')
    end
    local ids = { entry.id, table.unpack(entry.exclusiveWith) }
    local wasOn = {}
    for _, id in ipairs(ids) do
        wasOn[id] = S().isEnabled(DisDevIpl.Catalogue.byId[id])
    end
    local items = before(ids)
    local ok, reason, detail = DisDevIpl.Api.SetEnabled(entry.id, data.on)
    if not ok then
        return refuse(reason, detail)
    end
    local undo = keepUndo(src, items)
    local turnedOff = {}
    for i = 2, #ids do
        local e = DisDevIpl.Catalogue.byId[ids[i]]
        if wasOn[e.id] and not S().isEnabled(e) then
            turnedOff[#turnedOff + 1] = { id = e.id, summary = Menu.summary(e) }
        end
    end
    if undo then
        logChange(src, entry.id, data.on and 'enabled' or 'disabled')
    end
    return true, nil, nil, { summary = Menu.summary(entry), turnedOff = turnedOff, undo = undo }
end

function Actions.reset(src, data)
    local entry = entryOf(data)
    if not entry then
        return refuse('unknown_interior')
    end
    local items = before({ entry.id })
    local ok, reason = DisDevIpl.Api.ResetStyle(entry.id)
    if not ok then
        return refuse(reason)
    end
    local undo = keepUndo(src, items)
    if undo then
        logChange(src, entry.id, 'reset')
    end
    return true, nil, nil, { choices = S().effective(entry), summary = Menu.summary(entry), undo = undo }
end

function Actions.resetAll(src)
    local ids = {}
    for _, entry in ipairs(DisDevIpl.Catalogue.list) do
        if S().modified(entry.id) then
            ids[#ids + 1] = entry.id
        end
    end
    local items = before(ids)
    S().resetAll()
    local undo = keepUndo(src, items)
    local interiors = {}
    for _, id in ipairs(ids) do
        interiors[#interiors + 1] = Menu.summary(DisDevIpl.Catalogue.byId[id])
    end
    if undo then
        logChange(src, 'all', ('reset (%d interiors)'):format(#ids))
    end
    return true, nil, nil, { interiors = interiors, undo = undo }
end

function Actions.undo(src)
    local u = Menu.undos[src]
    Menu.undos[src] = nil -- one undo only, used or not
    if not u or GetGameTimer() - u.at > Menu.UNDO_MS then
        return refuse('undo_expired')
    end
    for _, item in ipairs(u.items) do
        if not sameSnap(S().snapshot(item.id), item.after) then
            return refuse('undo_changed') -- somebody changed it since: nothing is put back
        end
    end
    local out = {}
    for _, item in ipairs(u.items) do
        if S().restore(item.id, item.before) then
            out[#out + 1] = Menu.itemOf(item.id)
        end
    end
    logChange(src, #u.items == 1 and u.items[1].id or ('%d interiors'):format(#u.items), 'undo')
    return true, nil, nil, { items = out }
end

function Actions.teleport(src, data)
    if not Menu.canTeleport(src) then
        return refuse('no_debug')
    end
    local entry = entryOf(data)
    if not entry then
        return refuse('unknown_interior')
    end
    local ok, reason, build = S().usable(entry)
    if not ok then
        return refuse(reason, build)
    end
    -- the position is the one of the catalogue: the client only receives the id and reads its own catalogue
    DisDevIpl.ServerDebug.grant(src)
    TriggerClientEvent('disdev-ipl:debug', src, true, { 'tp', entry.id })
    return true, nil, nil, {}
end
