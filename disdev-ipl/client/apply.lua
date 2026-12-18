-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Client side of the state: reads the state bags written by the server and applies them.
--   IPLs: requested for every enabled interior at start and after each change (the game streams them by distance).
--   Entity sets, tints and room timecycles: only when the player is near (client/watcher.lua calls Apply.interior).

DisDevIpl = DisDevIpl or {}
local Apply = DisDevIpl.Apply or {}
DisDevIpl.Apply = Apply

Apply.BAG_KEY = 'disdev-ipl'
Apply.VIEW_KEY = 'disdev-ipl:view'

Apply.global = Apply.global or { i = {}, e = {}, o = {}, x = {}, s = true } -- GlobalState['disdev-ipl']
Apply.view = Apply.view or {} -- own view (SetPlayerView)
Apply.previews = Apply.previews or {} -- [id] = layer (Preview)
Apply.loadedIpls = Apply.loadedIpls or {} -- [ipl] = true when requested by this resource
Apply.conflicts = Apply.conflicts or {} -- [id] = true: another interior is streamed there (custom MLO)
Apply.applied = Apply.applied or {} -- [id] = { interior, choices, tints } while the player is inside
Apply.removedIpls = Apply.removedIpls or {} -- [ipl] = true when removed for an active interior (ipls.remove)
-- [ipl] = true: loaded by the game itself (or another script) before this resource requested or removed it. Never
-- removed when no longer wanted, given back when no active place forbids it any more (a world state turned off after
-- "Destroyed" shows the game's normal house again, not a hole).
Apply.gameIpls = Apply.gameIpls or {}
-- IPLs this resource had requested before a restart in the same session (client KVP): still active, but not the game's
Apply.oursBefore = nil
Apply.OURS_KVP = 'loaded-ipls'

---Reads the IPLs requested before a restart of the resource, kept only for the same connection (same server id,
---game timer not gone back): after a reconnect the game has loaded its map again.
---@return table<string, boolean>
function Apply.readOursBefore()
    local ok, data = pcall(json.decode, GetResourceKvpString(Apply.OURS_KVP) or '')
    local set = {}
    if
        ok
        and type(data) == 'table'
        and data.id == GetPlayerServerId(PlayerId())
        and type(data.t) == 'number'
        and data.t <= GetGameTimer()
        and type(data.names) == 'table'
        and type(data.game) == 'table'
    then
        for _, name in ipairs(data.game) do
            if type(name) == 'string' then
                Apply.gameIpls[name] = true
            end
        end
        for _, name in ipairs(data.names) do
            if type(name) == 'string' and not Apply.gameIpls[name] then
                set[name] = true
            end
        end
    end
    return set
end

---Keeps the IPLs requested by this resource and the game's own ones it touched, for a restart in the same session
---(read by readOursBefore).
function Apply.saveOurs()
    SetResourceKvp(
        Apply.OURS_KVP,
        json.encode({
            id = GetPlayerServerId(PlayerId()),
            t = GetGameTimer(),
            names = DisDevIpl.Util.sortedKeys(Apply.loadedIpls),
            game = DisDevIpl.Util.sortedKeys(Apply.gameIpls),
        })
    )
end

---Was this IPL loaded by the game (or another script), not by this resource before a restart?
---@param name string
---@return boolean
local function gameLoaded(name)
    if not Apply.oursBefore then
        Apply.oursBefore = Apply.readOursBefore()
    end
    return not Apply.oursBefore[name] and IsIplActive(name) and true or false
end
Apply.history = Apply.history or {} -- last HISTORY_MAX writes to interiors (debug dump, client/dump.lua)
Apply.HISTORY_MAX = 30

---Remembers one write to an interior for the debug dump (/ipldebug dump). Only on a real change.
---@param id string
---@param interior integer
---@param what string
local function remember(id, interior, what)
    local h = Apply.history
    h[#h + 1] = { t = GetGameTimer(), id = id, interior = interior, what = what }
    if #h > Apply.HISTORY_MAX then
        table.remove(h, 1)
    end
end

local function C()
    return DisDevIpl.Catalogue
end
local function Ch()
    return DisDevIpl.Choices
end

---Keeps the layers of known interiors that pass validation against this client's catalogue (a catalogue that
---differs from the server's, or a forged bag, must never break the client).
---@param value any { [id] = layer }
---@return table
local function validLayers(value)
    local out = {}
    if type(value) ~= 'table' then
        return out
    end
    for id, layer in pairs(value) do
        local entry = type(id) == 'string' and C().byId[id] or nil
        if entry and type(layer) == 'table' and Ch().validate(entry, layer) then
            out[id] = layer
        end
    end
    return out
end
Apply.validLayers = validLayers

---Keeps the boolean values of known interiors.
local function validFlags(value)
    local out = {}
    if type(value) ~= 'table' then
        return out
    end
    for id, flag in pairs(value) do
        if type(id) == 'string' and C().byId[id] and type(flag) == 'boolean' then
            out[id] = flag
        end
    end
    return out
end

---Reads a state bag value; every part is checked, anything invalid is left out.
local function readGlobal(value)
    if type(value) ~= 'table' then
        return { i = {}, e = {}, o = {}, x = {}, s = true }
    end
    return {
        i = validLayers(value.i),
        e = validFlags(value.e),
        o = validFlags(value.o),
        x = validFlags(value.x),
        s = value.s ~= false,
    }
end
Apply.readGlobal = readGlobal

---Is the interior handled here: known by the build, enabled by the server, not in Config.Disabled, no MLO there.
---@param entry table
---@return boolean
function Apply.isActive(entry)
    local g = Apply.global
    if g.x[entry.id] or Apply.conflicts[entry.id] then
        return false
    end
    if not DisDevIpl.Build.check(entry) then
        return false
    end
    local e = g.e[entry.id]
    if e ~= nil then
        return e == true
    end
    return entry.default
end

---Was the place switched off by an admin (not only off out of the box or with its group)? What the game itself shows
---of it is then taken away too.
---@param entry table
---@return boolean
function Apply.isSwitchedOff(entry)
    local g = Apply.global
    return g.o[entry.id] == true
        and not g.x[entry.id]
        and not Apply.conflicts[entry.id]
        and DisDevIpl.Build.check(entry) == true
end

---Is the place there for the player (export IsEnabled of the client)? A room of the base map always is.
---@param entry table
---@return boolean
function Apply.isPresent(entry)
    if Ch().switchable(entry) or Apply.global.x[entry.id] or Apply.conflicts[entry.id] then
        return Apply.isActive(entry)
    end
    local parent = entry.partOf and C().byId[entry.partOf]
    return DisDevIpl.Build.check(entry) == true and (not parent or Apply.isActive(parent))
end

---Effective choices on this client: global state < own view < preview.
---@param entry table
---@return table
function Apply.effective(entry)
    local id = entry.id
    local view = type(Apply.view[id]) == 'table' and Apply.view[id] or nil
    return Ch().merge(entry, Apply.global.i[id], view, Apply.previews[id])
end

local function addNames(set, names)
    for name in pairs(names) do
        set[name] = true
    end
end

---Adds to `removed` what goes away with a place switched off: `true`, or 'room' for a file the game loads by itself.
local function addSwitchedOff(removed, entry)
    for name in pairs(Ch().allIpls(entry)) do
        removed[name] = removed[name] or true
    end
    for _, name in ipairs(entry.ipls.room) do
        removed[name] = removed[name] or 'room'
    end
end

---IPLs wanted and IPLs to remove (exclusive states of an active interior), for the whole catalogue.
---Pure (no native): tested offline.
---@return table<string, boolean> wanted
---@return table<string, boolean> forbidden IPLs of the exclusive states of an active interior
---@return table<string, boolean|string> removed IPLs to remove: `ipls.remove` of the active interiors, IPLs of those an admin
---switched off ('room' = loaded by the game itself, given back later)
---@return table<string, boolean> held rooms of the active interiors: never requested, never removed
function Apply.iplPlan()
    local wanted, forbidden, removed, held = {}, {}, {}, {}
    for _, entry in ipairs(C().list) do
        -- a place without any IPL (a room of the base map) has nothing to plan
        local hasIpls = next(Ch().ownIpls(entry)) or #entry.ipls.remove > 0 or #entry.exclusiveWith > 0
        if hasIpls and Apply.isActive(entry) then
            addNames(wanted, Ch().planIpls(entry, Apply.effective(entry)))
            for _, name in ipairs(entry.ipls.remove) do
                removed[name] = true
            end
            for _, name in ipairs(entry.ipls.room) do
                held[name] = true
            end
            -- IPLs of the styles and variant values not chosen: never two decors at once, even when another
            -- resource requested one of them (kept when another active place wants it, see below)
            addNames(forbidden, Ch().decorIpls(entry))
            for _, otherId in ipairs(entry.exclusiveWith) do
                local other = C().byId[otherId]
                if other and not Apply.global.x[otherId] then
                    addNames(forbidden, Ch().allIpls(other))
                end
            end
        elseif hasIpls and Apply.isSwitchedOff(entry) then
            addSwitchedOff(removed, entry)
        end
    end
    for name in pairs(wanted) do
        forbidden[name] = nil
        removed[name] = nil
    end
    for name in pairs(held) do
        removed[name] = nil
    end
    return wanted, forbidden, removed, held
end

---Requests and removes IPLs so the world matches the state. Only touches what this resource loaded, the
---exclusive states of an active interior and the IPLs an active interior removes (given back when it is not).
---@param pace? fun() called after each new request (the start spreads its hundreds of requests over many frames)
function Apply.syncIpls(pace)
    local wanted, forbidden, removed, held = Apply.iplPlan()
    local changed = false
    for name in pairs(wanted) do
        if not Apply.loadedIpls[name] then
            if gameLoaded(name) then
                Apply.gameIpls[name] = true
            end
            RequestIpl(name)
            Apply.loadedIpls[name] = true
            changed = true
            if pace then
                pace()
            end
        end
    end
    local dropped = {} -- ours: never given back by the last loop, even if the game still reports them as active
    for name in pairs(Apply.loadedIpls) do
        if not wanted[name] and not held[name] then
            if not Apply.gameIpls[name] then
                RemoveIpl(name)
                dropped[name] = true
            end
            Apply.loadedIpls[name] = nil
            changed = true
        end
    end
    for name in pairs(forbidden) do
        if not dropped[name] and IsIplActive(name) then
            if not Apply.gameIpls[name] and gameLoaded(name) then
                Apply.gameIpls[name] = true
                changed = true
            end
            RemoveIpl(name)
        end
    end
    if changed then
        Apply.saveOurs()
    end
    -- the game's own IPLs come back once nothing forbids or removes them
    for name in pairs(Apply.gameIpls) do
        if not forbidden[name] and not removed[name] and not Apply.removedIpls[name] and not IsIplActive(name) then
            RequestIpl(name)
        end
    end
    for name, kind in pairs(removed) do
        if kind == 'room' or (not dropped[name] and IsIplActive(name)) then
            RemoveIpl(name)
            Apply.removedIpls[name] = true
        end
    end
    for name in pairs(Apply.removedIpls) do
        if not removed[name] then
            RequestIpl(name)
            Apply.removedIpls[name] = nil
        end
    end
    DisDevIpl.Specials.syncWorld(Apply.isActive)
end

---Is the room of a place switched off still there: nothing takes it away, or another active place keeps its file?
---@param entry table
---@return boolean
function Apply.roomLeft(entry)
    if not Ch().needsInterior(entry) or Ch().roomStays(entry) then
        return Ch().needsInterior(entry)
    end
    for _, name in ipairs(entry.ipls.room) do
        if not Apply.removedIpls[name] and IsIplActive(name) then
            return true
        end
    end
    return false
end

---The player comes near a place switched off: its room is taken away again if the game loaded it since.
---@param entry table
function Apply.dropRoom(entry)
    for _, name in ipairs(entry.ipls.room) do
        if Apply.removedIpls[name] and IsIplActive(name) then
            RemoveIpl(name)
        end
    end
end

---Resource stop: ends the local previews. The IPLs loaded and removed for the state stay as they are, so that a
---restart never shows two buildings at once nor drops a player through the floor.
function Apply.stop()
    if next(Apply.previews) then
        Apply.previews = {}
        Apply.syncIpls()
    end
end

Apply.INSIDE_CHECK_MS = 500 -- how often a per-frame thread checks that the player is still inside

---Is the player inside this interior (handle 0 = inside any interior)? Read by the per-frame threads (signs,
---facade culling) every INSIDE_CHECK_MS so they draw only inside, not in the street within the radius.
---@param interior integer
---@return boolean
function Apply.isPlayerIn(interior)
    local current = GetInteriorFromEntity(PlayerPedId())
    if interior == 0 then
        return current ~= 0
    end
    return current == interior
end

---Runs `frame()` every frame while the player is inside the interior, and sleeps INSIDE_CHECK_MS otherwise,
---until state.stop is set. `check()` (optional) runs at each inside check while the player is inside;
---state.inside tells the debug panel what the last check found.
---@param interior integer
---@param state table { stop = boolean, inside = boolean }
---@param frame fun()
---@param check? fun()
function Apply.whileInside(interior, state, frame, check)
    local inside, nextCheck = false, 0
    while not state.stop do
        local now = GetGameTimer()
        if now >= nextCheck then
            inside = Apply.isPlayerIn(interior)
            state.inside = inside
            nextCheck = now + Apply.INSIDE_CHECK_MS
            if inside and check then
                check()
            end
        end
        if inside then
            frame()
            Wait(0) -- frame: only while the player is inside this interior
        else
            Wait(Apply.INSIDE_CHECK_MS)
        end
    end
end

---Interior handle of a catalogue entry at its coordinates, or 0. With a known archetype, the interior of that type
---is asked first, as the game scripts do (GET_INTERIOR_AT_COORDS_WITH_TYPE): a neighbouring interior (villa
---basement, garage under an office) can never be taken for it. Otherwise, whatever interior is there.
---@param entry table
---@return integer
function Apply.handleOf(entry)
    local c = entry.coords
    for _, name in ipairs(entry.archetypes) do
        local handle = GetInteriorAtCoordsWithType(c.x, c.y, c.z, name)
        if handle ~= 0 then
            return handle
        end
    end
    return GetInteriorAtCoords(c.x, c.y, c.z)
end

---Archetype hash (unsigned) of an interior.
---@param interior integer
---@return integer
function Apply.archetypeOf(interior)
    local _, hash = GetInteriorLocationAndNamehash(interior)
    return (hash or 0) & 0xFFFFFFFF
end

---Is the interior found there the one of the game (same archetype)? A different one = custom MLO.
---@param entry table
---@param interior integer
---@return boolean
function Apply.isOurs(entry, interior)
    if not next(entry.archetypeHashes) then
        return true -- archetype not known: no conflict check (never a false alarm)
    end
    return entry.archetypeHashes[Apply.archetypeOf(interior)] == true
end

---Is the interior one of the game that the catalogue knows (a neighbour found at these coordinates, never a
---custom MLO)?
---@param interior integer
---@return boolean
function Apply.isGameInterior(interior)
    return DisDevIpl.Catalogue.gameArchetypes[Apply.archetypeOf(interior)] == true
end

---Marks an interior as replaced by another one (custom MLO) and gives back what this resource loaded there.
---@param entry table
function Apply.markConflict(entry)
    Apply.conflicts[entry.id] = true
    if DisDevIpl.Debug and DisDevIpl.Debug.enabled() then
        DisDevIpl.Util.logOnce('mlo:' .. entry.id, '%s left untouched: another interior is streamed here', entry.id)
    end
    Apply.syncIpls()
end

---Room index of a timecycle entry (room name hash or index), -1 when not found.
local function roomIndex(interior, room)
    if math.type(room) == 'integer' then
        return room
    end
    return GetInteriorRoomIndexByHash(interior, GetHashKey(room))
end

---Applies the entity sets, tints and timecycles of an interior, then one RefreshInterior.
---Nothing is done when the interior already matches the choices. Otherwise (other choices than the last ones applied
---here, or `force`: first apply on entering, another IPL resource started), the game is never trusted: EVERY set
---the catalogue knows for this place and that is not chosen is switched off, EVERY chosen set is switched on (even
---one IsInteriorEntitySetActive still reports as on: a decor chosen again after another one, ceiling beams -> mirror
----> beams, arcade derelict -> normal, stayed off), and every tint is set again.
---@param entry table
---@param interior integer ready interior handle
---@param force? boolean rewrite the whole place even when it looks applied
---@return table effective choices applied
---@return boolean changed something was changed
function Apply.interior(entry, interior, force)
    local effective = Apply.effective(entry)
    local plan = Ch().plan(entry, effective)
    local activate, deactivate = Ch().setDelta(entry, plan, function(set)
        return IsInteriorEntitySetActive(interior, set)
    end)
    local before = Apply.applied[entry.id]
    local oldTints = (before and before.interior == interior) and before.tints or {}
    local tintsDiffer = false
    for set, tint in pairs(plan.tints) do
        if oldTints[set] ~= tint then
            tintsDiffer = true
        end
    end
    local sameChoices = before ~= nil and before.interior == interior and Ch().same(before.choices, effective)
    local changed = force == true or not sameChoices or #activate > 0 or #deactivate > 0 or tintsDiffer
    if changed then
        local off = {}
        for set in pairs(Ch().allSets(entry)) do
            if not plan.sets[set] then
                off[#off + 1] = set
            end
        end
        table.sort(off)
        for _, set in ipairs(off) do
            DeactivateInteriorEntitySet(interior, set)
        end
        local on = {}
        for set in pairs(plan.sets) do
            on[#on + 1] = set
        end
        table.sort(on)
        for _, set in ipairs(on) do
            ActivateInteriorEntitySet(interior, set)
        end
        for set, tint in pairs(plan.tints) do
            SetInteriorEntitySetColor(interior, set, tint)
        end
    end
    for _, tc in ipairs(plan.timecycles) do
        local index = roomIndex(interior, tc.room)
        if index and index >= 0 then
            local hash = GetHashKey(tc.timecycle)
            if GetInteriorRoomTimecycle(interior, index) ~= hash then
                SetInteriorRoomTimecycle(interior, index, hash)
                changed = true
            end
        end
    end
    if changed then
        RefreshInterior(interior)
        remember(entry.id, interior, ('apply style=%s force=%s'):format(tostring(effective.style), tostring(force)))
    end
    Apply.applied[entry.id] = { interior = interior, choices = effective, tints = plan.tints }
    return effective, changed
end

---Switches off the decor of an interior the player is near and that was switched off, at once. The sets of the style
---in place are kept, or put on for a player who never had them: some interiors (the arcade) have their walls and
---floors in the sets of their style, and without them the player sees through the walls.
---@param entry table
---@param interior integer
function Apply.clear(entry, interior)
    local applied = Apply.applied[entry.id]
    local style = applied and applied.choices and applied.choices.style or Apply.effective(entry).style
    local keep = Ch().keptSets(entry, style)
    local changed = false
    for set in pairs(keep) do
        if not IsInteriorEntitySetActive(interior, set) then
            ActivateInteriorEntitySet(interior, set)
            changed = true
        end
    end
    for set in pairs(Ch().allSets(entry)) do
        if not keep[set] and IsInteriorEntitySetActive(interior, set) then
            DeactivateInteriorEntitySet(interior, set)
            changed = true
        end
    end
    if changed then
        RefreshInterior(interior)
        remember(entry.id, interior, 'clear')
    end
end

---Forgets what was applied to an interior (the player left: the game may unload it).
---@param id string
function Apply.forget(id)
    Apply.applied[id] = nil
end

---New global state from the server.
---@param value any
function Apply.setGlobal(value)
    Apply.global = readGlobal(value)
end

---New own view from the server.
---@param value any
function Apply.setView(value)
    Apply.view = validLayers(value)
end
