-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Server state: the server decides, the clients apply. Only the server writes the state bags.
--   GlobalState['disdev-ipl'] = {
--       r = revision,
--       i = { [id] = compact choices },  -- Config.Interiors under the console / API choices, defaults left out
--       e = { [id] = true|false },       -- enabled state when it differs from the catalogue `default`
--       o = { [id] = true },             -- switched off by an admin: its IPLs go away even if the game loaded them
--       x = { [id] = true },             -- Config.Disabled: never touched by the clients
--       s = true|false,                  -- Config.Signage
--   }
--   Player(src).state['disdev-ipl:view'] = { [id] = compact choices } -- view of one player (SetPlayerView)
-- Every function returns `true` or `false, reason[, detail]`; an invalid call changes nothing, and a call that
-- changes nothing (same value) neither writes the KVP nor publishes. Publications are grouped: at most one write of
-- each state bag every PUBLISH_MS, whatever the number of calls (a burst of calls costs the clients one update).

DisDevIpl = DisDevIpl or {}
local State = DisDevIpl.State or {}
DisDevIpl.State = State

State.BAG_KEY = 'disdev-ipl'
State.VIEW_KEY = 'disdev-ipl:view'
State.MAX_VIEW_INTERIORS = 64
State.PUBLISH_MS = 250 -- minimum time between two writes of the same state bag

State.ready = false
State.revision = 0
State.changes = 0 -- one more at each change (State.notify): order of the menu messages (docs/NUI.md)
State.config = {} -- [id] = validated layer of Config.Interiors
State.global = {} -- [id] = compact layer set by the console or the API
State.enabled = {} -- [id] = true|false set by the console or the API
State.views = {} -- [src] = { [id] = compact layer }
State.untouched = {} -- [id] = true (Config.Disabled)
State.groups = {} -- [group] = true|false (Config.Groups with the factory values)
State.pending = false -- GlobalState must be written
State.scheduled = false -- a write (or its cool-down) is planned
State.viewPending = {} -- [src] = true: the view bag of this player must be written
State.viewScheduled = false

local GROUP_DEFAULTS = { world = true, online = true, northyankton = false, cayoperico = false }

local function C()
    return DisDevIpl.Catalogue
end
local function Ch()
    return DisDevIpl.Choices
end
local function U()
    return DisDevIpl.Util
end

---Interior of the catalogue, or nil and the reason.
---@param id any
---@return table|nil entry
---@return string|nil reason
function State.find(id)
    local entry = type(id) == 'string' and #id <= 96 and C().byId[id] or nil
    if not entry then
        return nil, 'unknown_interior'
    end
    return entry
end

---Is the interior usable on this server (build, platform, Config.Disabled)?
---@param entry table
---@return boolean ok
---@return string|nil reason
---@return integer|nil build needed
function State.usable(entry)
    if State.untouched[entry.id] then
        return false, 'disabled'
    end
    return DisDevIpl.Build.check(entry)
end

---Enabled state without the console / API change: catalogue default and its group switched on.
---@param entry table
---@return boolean
function State.defaultEnabled(entry)
    return entry.default and State.groups[entry.group] == true
end

---Can the place be switched on and off? Not when nothing would change (Choices.switchable).
---@param entry table
---@return boolean
function State.switchable(entry)
    return Ch().switchable(entry)
end

---Is the place on for everyone? One that cannot be switched off always is, or follows the place it is part of.
---@param entry table
---@return boolean
function State.isEnabled(entry)
    if not State.switchable(entry) then
        local parent = entry.partOf and C().byId[entry.partOf]
        return not parent or State.isEnabled(parent)
    end
    local set = State.enabled[entry.id]
    if set ~= nil then
        return set
    end
    return State.defaultEnabled(entry)
end

---Is the decor of the place applied by the clients? A place that cannot be switched off: when its group is on, or as
---soon as choices are set for it.
---@param entry table
---@return boolean
function State.applied(entry)
    if State.switchable(entry) then
        return State.isEnabled(entry)
    end
    return State.defaultEnabled(entry) or State.config[entry.id] ~= nil or State.global[entry.id] ~= nil
end

---Other places that are on and want an IPL of this one: while it is off, they keep that part loaded.
---@param entry table
---@return string[]|nil ids nil when the place shares no IPL with another one
function State.keptBy(entry)
    local shared = C().shared[entry.id]
    if not shared then
        return nil
    end
    local out = {}
    for _, id in ipairs(State.isEnabled(entry) and {} or shared) do
        local other = C().byId[id]
        if State.usable(other) and State.isEnabled(other) then
            local wanted = Ch().planIpls(other, State.effective(other))
            for _, name in ipairs(other.ipls.room) do
                wanted[name] = true
            end
            for name in pairs(Ch().ownIpls(entry)) do
                if wanted[name] then
                    out[#out + 1] = id
                    break
                end
            end
        end
    end
    return out
end

---Global layer of an interior: Config.Interiors under the console / API choices.
---@param id string
---@return table layer
function State.globalLayer(id)
    return Ch().overlay(State.config[id], State.global[id])
end

---Writes GlobalState now. Use State.publish() everywhere else (grouped writes).
function State.write()
    State.revision = State.revision + 1
    local i, e, o = {}, {}, {}
    for _, entry in ipairs(C().list) do
        local id = entry.id
        if State.config[id] or State.global[id] then
            i[id] = Ch().compact(entry, State.globalLayer(id))
        end
        local on = State.applied(entry)
        if on ~= entry.default then
            e[id] = on
        end
        if State.enabled[id] == false then
            o[id] = true
        end
    end
    GlobalState[State.BAG_KEY] =
        { r = State.revision, i = i, e = e, o = o, x = State.untouched, s = Config.Signage ~= false }
end

---Writes pending changes, then waits PUBLISH_MS before the next write (calls made meanwhile are grouped).
function State.flush()
    if State.pending then
        State.pending = false
        State.write()
        SetTimeout(State.PUBLISH_MS, State.flush)
    else
        State.scheduled = false
    end
end

---Asks for a GlobalState write: on the next tick, or after the cool-down of the previous write.
function State.publish()
    State.pending = true
    if not State.scheduled then
        State.scheduled = true
        SetTimeout(0, State.flush)
    end
end

---Writes the view bags of the players whose view changed (same grouping as GlobalState).
function State.flushViews()
    if not next(State.viewPending) then
        State.viewScheduled = false
        return
    end
    local pending = State.viewPending
    State.viewPending = {}
    for n in pairs(pending) do
        if GetPlayerName(n) then
            Player(n).state:set(State.VIEW_KEY, State.views[n] or false, true)
        end
    end
    SetTimeout(State.PUBLISH_MS, State.flushViews)
end

local function publishView(n)
    State.viewPending[n] = true
    if not State.viewScheduled then
        State.viewScheduled = true
        SetTimeout(0, State.flushViews)
    end
end

local function persistOne(id, persist)
    if not persist or Config.Persist == false then
        return
    end
    DisDevIpl.Persist.save(id, { c = State.global[id], e = State.enabled[id] })
end

---Checks that the interior exists and can be changed now.
local function writable(id)
    local entry, reason = State.find(id)
    if not entry then
        return nil, reason
    end
    local ok, why, build = State.usable(entry)
    if not ok then
        return nil, why, build
    end
    return entry
end

---Sets choices for everyone (partial: only the given fields change).
---@param id string
---@param choices table
---@param persist? boolean default true
---@return boolean ok
---@return string|nil reason
---@return any detail message or build needed
function State.setStyle(id, choices, persist)
    local entry, reason, detail = writable(id)
    if not entry then
        return false, reason, detail
    end
    local ok, why, message = Ch().validate(entry, choices)
    if not ok then
        return false, why, message
    end
    -- kept as given (not compared with the catalogue default): it must win over Config.Interiors
    local overlay = Ch().overlay(State.global[id], choices)
    local merged = next(overlay) and overlay or nil
    if Ch().same(merged, State.global[id]) then
        return true -- nothing changes: no disk write, no publication
    end
    State.global[id] = merged
    persistOne(id, persist ~= false)
    State.publish()
    State.notify({ id })
    return true
end

---Removes the console / API choices of an interior (Config.Interiors and the catalogue default stay).
---@param id string
---@return boolean ok
---@return string|nil reason
function State.resetStyle(id)
    local entry, reason = State.find(id)
    if not entry then
        return false, reason
    end
    if State.global[id] == nil and State.enabled[id] == nil then
        return true -- nothing to reset
    end
    State.global[id] = nil
    State.enabled[id] = nil
    persistOne(id, true)
    if Config.Persist == false then
        DisDevIpl.Persist.save(id, nil)
    end
    State.publish()
    State.notify({ id })
    return true
end

---Removes every console / API change.
function State.resetAll()
    local ids = {}
    for _, entry in ipairs(C().list) do
        if State.modified(entry.id) then
            ids[#ids + 1] = entry.id
            State.global[entry.id] = nil
            State.enabled[entry.id] = nil
            DisDevIpl.Persist.save(entry.id, nil) -- only the modified ones: no KVP work for the others
        end
    end
    State.publish()
    State.notify(ids)
end

---Switches an interior on or off for everyone. Switching one on switches off its exclusive states.
---@param id string
---@param on boolean
---@param persist? boolean default true
---@return boolean ok
---@return string|nil reason
---@return any detail
function State.setEnabled(id, on, persist)
    if type(on) ~= 'boolean' then
        return false, 'invalid_choice', 'state must be true or false'
    end
    local entry, reason, detail = writable(id)
    if not entry then
        return false, reason, detail
    end
    if not State.switchable(entry) then
        if State.isEnabled(entry) == on then
            return true -- already so, and nothing to keep
        end
        return false, 'not_switchable', entry.partOf
    end
    if State.enabled[id] == on then
        return true -- same value: nothing to write or publish
    end
    State.enabled[id] = on
    persistOne(id, persist ~= false)
    local ids = { id }
    if on then
        for _, other in ipairs(entry.exclusiveWith) do
            if C().byId[other] and State.isEnabled(C().byId[other]) then
                State.enabled[other] = false
                persistOne(other, persist ~= false)
                ids[#ids + 1] = other
            end
        end
    end
    State.publish()
    State.notify(ids)
    return true
end

---Sets (or clears with nil) the view of one player for one interior. Not persistent; cleared on drop.
---@param src integer
---@param id string
---@param choices table|nil
---@return boolean ok
---@return string|nil reason
---@return any detail
function State.setPlayerView(src, id, choices)
    local n = tonumber(src)
    if not n or n <= 0 or math.type(n) ~= 'integer' or not GetPlayerName(n) then
        return false, 'invalid_player'
    end
    local entry, reason, detail = writable(id)
    if not entry then
        return false, reason, detail
    end
    local views = State.views[n] or {}
    if choices == nil then
        if views[id] == nil then
            return true -- no view to clear
        end
        views[id] = nil
    else
        local ok, why, message = Ch().validate(entry, choices)
        if not ok then
            return false, why, message
        end
        if views[id] == nil and U().count(views) >= State.MAX_VIEW_INTERIORS then
            return false, 'too_many_views'
        end
        if views[id] ~= nil and Ch().same(views[id], choices) then
            return true -- same view: nothing to send
        end
        -- a view always says every field it sets, even a default one (it must win over the global state)
        views[id] = U().copy(choices)
    end
    State.views[n] = next(views) and views or nil
    publishView(n)
    return true
end

---Forgets the views of a player who left.
---@param src integer
function State.dropPlayer(src)
    local n = tonumber(src) or -1
    State.views[n] = nil
    State.viewPending[n] = nil
end

---Was the interior changed by the console, the API or the menu (over config.lua)?
---@param id string
---@return boolean
function State.modified(id)
    return State.global[id] ~= nil or State.enabled[id] ~= nil
end

---Console / API layer of an interior, to put it back later (menu undo).
---@param id string
---@return table snapshot { global = layer|nil, enabled = boolean|nil }
function State.snapshot(id)
    return { global = U().copy(State.global[id]), enabled = State.enabled[id] }
end

---Puts back a snapshot taken by State.snapshot (values that came from the state itself, already checked).
---@param id string
---@param snap table
---@return boolean ok
---@return string|nil reason
function State.restore(id, snap)
    local entry, reason = State.find(id)
    if not entry then
        return false, reason
    end
    State.global[id] = U().copy(snap.global)
    State.enabled[id] = snap.enabled
    if Config.Persist ~= false then
        DisDevIpl.Persist.save(id, { c = State.global[id], e = State.enabled[id] })
    end
    State.publish()
    State.notify({ id })
    return true
end

---Tells the listener (the in-game menu, server/menu.lua) which interiors changed. Never fails the change.
---@param ids string[]
function State.notify(ids)
    State.changes = State.changes + 1
    local listener = State.onChanged
    if listener and #ids > 0 then
        local ok, err = pcall(listener, ids)
        if not ok then
            U().logOnce('notify|' .. tostring(err), 'change listener failed: %s', tostring(err))
        end
    end
end

---Style of an interior for everyone, or nil (the whole choices: State.effective).
---@param entry table
---@return string|nil
function State.style(entry)
    local id = entry.id
    local global, config = State.global[id], State.config[id]
    return global and global.style or config and config.style or entry.styles and entry.styles.default or nil
end

---Effective choices of an interior for everyone.
---@param entry table
---@return table
function State.effective(entry)
    return Ch().merge(entry, State.config[entry.id], State.global[entry.id])
end

-- Start: reads Config, then the saved changes ---------------------------------------------------------------

---A table of config.lua, or an empty one when it is missing or not a table.
local function configTable(name)
    local value = Config[name]
    return type(value) == 'table' and value or {}
end

local function readGroups()
    local groups = configTable('Groups')
    for name, default in pairs(GROUP_DEFAULTS) do
        local value = groups[name]
        if type(value) ~= 'boolean' then
            value = default
        end
        State.groups[name] = value
    end
end

local function readDisabled()
    State.untouched = {}
    for _, id in ipairs(configTable('Disabled')) do
        if C().byId[id] then
            State.untouched[id] = true
        else
            U().log('Config.Disabled: unknown interior "%s" (see ipl list)', tostring(id))
        end
    end
end

local function readInteriors()
    State.config = {}
    for id, choices in pairs(configTable('Interiors')) do
        local entry = C().byId[id]
        if not entry then
            U().log('Config.Interiors: unknown interior "%s" (see ipl list)', tostring(id))
        else
            local ok, _, message = Ch().validate(entry, choices)
            if ok then
                State.config[id] = U().copy(choices)
            else
                U().log('Config.Interiors: %s; the factory value stays', message)
            end
        end
    end
end

---Console, menu and API changes of the last sessions.
local function readSaved()
    State.global, State.enabled = {}, {}
    if Config.Persist == false then
        return
    end
    local records, bad = DisDevIpl.Persist.readAll()
    for _, key in ipairs(bad) do
        DisDevIpl.Persist.deleteKey(key)
    end
    for id, rec in pairs(records) do
        local entry = C().byId[id]
        -- an unknown id is kept in the KVP (its data file may come back) but not used
        if entry then
            if rec.c and Ch().validate(entry, rec.c) then
                State.global[id] = next(rec.c) and U().copy(rec.c) or nil
            elseif rec.c then
                U().log('saved choices of "%s" are no longer valid: removed', id)
                rec.c = nil
                DisDevIpl.Persist.save(id, rec)
            end
            if rec.e ~= nil and not State.switchable(entry) then
                rec.e = nil -- saved before the place was known to have no switch
                DisDevIpl.Persist.save(id, rec)
            end
            State.enabled[id] = rec.e
        end
    end
end

---What works on this build.
---@return table { interiors, skipped = { [id] = { reason, build } }, needBuild, enabledCount }
local function summarize()
    local skipped, needBuild, enabledCount = {}, nil, 0
    for _, entry in ipairs(C().list) do
        local ok, reason, build = DisDevIpl.Build.check(entry)
        if not ok then
            skipped[entry.id] = { reason = reason, build = build }
            if reason == 'needs_build' and (not needBuild or build < needBuild) then
                needBuild = build
            end
        elseif State.isEnabled(entry) and not State.untouched[entry.id] then
            enabledCount = enabledCount + 1
        end
    end
    return { interiors = #C().list, skipped = skipped, needBuild = needBuild, enabledCount = enabledCount }
end

---Reads everything, then writes the first state. Called once at start (server/main.lua).
---@return table summary see summarize
function State.init()
    readGroups()
    readDisabled()
    readInteriors()
    readSaved()
    local summary = summarize()
    State.skipped = summary.skipped
    State.write() -- first state at once: clients that start now read it
    State.ready = true
    return summary
end
