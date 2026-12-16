-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Approach of the interiors. One thread; the catalogue is put in a grid of 256 m cells. Away from every
-- interior it wakes every 1500 ms and only reads the 9 cells around the player. Inside the radius of an interior,
-- once the game says it is ready, the difference is applied (client/apply.lua) and the sign is started.

DisDevIpl = DisDevIpl or {}
local Watcher = DisDevIpl.Watcher or {}
DisDevIpl.Watcher = Watcher

Watcher.CELL = 256.0
Watcher.IDLE_MS = 1500
Watcher.LOADING_MS = 250 -- near an interior that the game has not finished loading
Watcher.LOADING_TIMEOUT_MS = 20000 -- then it waits like the others (and tries again on the next idle tick)

Watcher.cells = Watcher.cells or {}
Watcher.wide = Watcher.wide or {} -- interiors whose radius is larger than one cell (island, North Yankton)
Watcher.near = Watcher.near or {} -- [id] = entry, inside the radius on the last tick
Watcher.ready = Watcher.ready or {} -- [id] = interior handle once applied
Watcher.dirty = Watcher.dirty or {} -- [id] = true: the choices changed, apply again
Watcher.callbacks = Watcher.callbacks or {} -- [id] = { cb, ... } (OnReady)
Watcher.off = Watcher.off or {} -- [id] = 'waiting' | 'done': decor of a place switched off, near the player
Watcher.entered = Watcher.entered or {} -- [id] = game timer when the player came near
Watcher.pinned = Watcher.pinned or {} -- [id] = { interior, at } pinned here while it was not ready
Watcher.READY_WAIT_MS = 1500 -- longest wait for IsInteriorReady once pinned, then the place is applied anyway
Watcher.running = false

---Pins an interior that is not ready yet, as the game scripts do before setting its entity sets (am_mp_arcade:
---PIN_INTERIOR_IN_MEMORY then IS_INTERIOR_READY). Some never get ready on their own, even with the player inside
---(the arcade: no set was ever applied, the player saw through its walls). Returns when it was pinned.
---@param id string
---@param interior integer
---@return integer at game timer of the pin
function Watcher.pin(id, interior)
    local p = Watcher.pinned[id]
    if p and p.interior == interior then
        return p.at
    end
    if p then
        UnpinInterior(p.interior)
    end
    PinInteriorInMemory(interior)
    Watcher.pinned[id] = { interior = interior, at = GetGameTimer() }
    return Watcher.pinned[id].at
end

---Gives back the interiors pinned here that the player is no longer near nor inside (UNPIN_INTERIOR with the
---player inside makes everything invisible, so never then). `all` = resource stop.
---@param all? boolean
function Watcher.releasePins(all)
    for id, p in pairs(Watcher.pinned) do
        local used = Watcher.near[id] or Watcher.off[id] == 'waiting'
        if (all or not used) and not DisDevIpl.Apply.isPlayerIn(p.interior) then
            UnpinInterior(p.interior)
            Watcher.pinned[id] = nil
        end
    end
end

local function cellOf(v)
    return math.floor(v / Watcher.CELL)
end

local function key(cx, cy)
    return cx * 65536 + cy
end

---Puts every interior of the catalogue in the grid (center cell; large radius in the `wide` list).
---@param list table[]
function Watcher.index(list)
    DisDevIpl.Specials.index(list)
    local cells, wide = {}, {}
    for _, entry in ipairs(list) do
        if entry.radius > Watcher.CELL then
            wide[#wide + 1] = entry
        else
            local k = key(cellOf(entry.coords.x), cellOf(entry.coords.y))
            local cell = cells[k]
            if not cell then
                cell = {}
                cells[k] = cell
            end
            cell[#cell + 1] = entry
        end
    end
    Watcher.cells, Watcher.wide = cells, wide
end

---Interiors to test around a position: the 9 cells around it, then the wide ones. Pure (tested offline).
---@param x number
---@param y number
---@return table[]
function Watcher.candidates(x, y)
    local out = {}
    local cx, cy = cellOf(x), cellOf(y)
    for dx = -1, 1 do
        for dy = -1, 1 do
            local cell = Watcher.cells[key(cx + dx, cy + dy)]
            if cell then
                for i = 1, #cell do
                    out[#out + 1] = cell[i]
                end
            end
        end
    end
    for i = 1, #Watcher.wide do
        out[#out + 1] = Watcher.wide[i]
    end
    return out
end

---Interiors whose radius holds the position. Pure.
---@param x number
---@param y number
---@param z number
---@return table<string, table>
function Watcher.inside(x, y, z)
    local found = {}
    for _, entry in ipairs(Watcher.candidates(x, y)) do
        local c = entry.coords
        local dx, dy, dz = x - c.x, y - c.y, z - c.z
        if dx * dx + dy * dy + dz * dz <= entry.radius * entry.radius then
            found[entry.id] = entry
        end
    end
    return found
end

local function runCallbacks(entry, interior)
    local list = Watcher.callbacks[entry.id]
    Watcher.callbacks[entry.id] = nil
    for _, cb in ipairs(list or {}) do
        local ok, err = pcall(cb, interior)
        if not ok then
            DisDevIpl.Util.log('OnReady callback of "%s" failed: %s', entry.id, tostring(err))
        end
    end
end

local function onExit(entry)
    Watcher.ready[entry.id] = nil
    Watcher.dirty[entry.id] = nil
    DisDevIpl.Apply.forget(entry.id)
    DisDevIpl.Signage.stop(entry.id)
    if DisDevIpl.Apply.previews[entry.id] then
        DisDevIpl.Apply.previews[entry.id] = nil
        DisDevIpl.Client.requestSync()
    end
    DisDevIpl.Specials.onExit(entry)
end

---Place with map IPLs only: nothing to set inside, ready at once (handle 0).
local function applyMapOnly(entry)
    local first = Watcher.ready[entry.id] == nil
    Watcher.ready[entry.id] = 0
    Watcher.dirty[entry.id] = nil
    local effective = DisDevIpl.Apply.effective(entry)
    if first then
        DisDevIpl.Specials.onEnter(entry, 0)
    end
    DisDevIpl.Specials.syncObjects(entry, 0, effective)
    if first then
        TriggerEvent('disdev-ipl:applied', entry.id, effective)
        runCallbacks(entry, 0)
    end
end

---Place with an interior of the game, loaded: choices, sign, special behaviours, then the scripts are told.
local function applyInterior(entry, interior)
    local choices, changed = DisDevIpl.Apply.interior(entry, interior)
    local first = Watcher.ready[entry.id] == nil
    Watcher.ready[entry.id] = interior
    Watcher.dirty[entry.id] = nil
    DisDevIpl.Signage.update(entry, interior, choices)
    if first then
        DisDevIpl.Specials.onEnter(entry, interior)
    end
    DisDevIpl.Specials.syncObjects(entry, interior, choices)
    -- only when something changed (or on entry): scripts that place objects on it do not redo them for nothing
    if first or changed then
        TriggerEvent('disdev-ipl:applied', entry.id, choices)
    end
    if first then
        runCallbacks(entry, interior)
    end
end

---Interior of an entry once its entity sets can be written, or nil while the game is still loading it.
---@param entry table
---@return integer|nil interior
---@return boolean|nil conflict a custom MLO is there
local function loadedInterior(entry)
    local Apply = DisDevIpl.Apply
    local interior = Apply.handleOf(entry)
    if interior == 0 or not IsValidInterior(interior) then
        return nil
    end
    if not IsInteriorReady(interior) then
        -- pinned, then a short wait; never ready after it = applied anyway (sets on, then RefreshInterior)
        if GetGameTimer() - Watcher.pin(entry.id, interior) < Watcher.READY_WAIT_MS then
            return nil
        end
    end
    if not Apply.isOurs(entry, interior) then
        -- another interior of the game answers here (its own is not streamed yet): not a custom MLO, wait
        return nil, not Apply.isGameInterior(interior)
    end
    return interior
end

---Tries to apply one interior the player is in. Returns false while the game is still loading it.
---@param entry table
---@return boolean done
local function tryApply(entry)
    if not DisDevIpl.Choices.needsInterior(entry) then
        applyMapOnly(entry)
        return true
    end
    local interior, conflict = loadedInterior(entry)
    if conflict then
        DisDevIpl.Apply.markConflict(entry)
        return true
    elseif not interior then
        return false
    end
    applyInterior(entry, interior)
    return true
end

---Place switched off by an admin whose room stays on the map: a player who comes later finds it without its decor,
---like those who were there. Returns false while the game is still loading it.
---@param entry table
---@return boolean done
local function tryClear(entry)
    local id = entry.id
    if Watcher.off[id] == 'done' or not DisDevIpl.Apply.isSwitchedOff(entry) then
        return true
    end
    if not Watcher.off[id] then
        DisDevIpl.Apply.dropRoom(entry)
    end
    if not DisDevIpl.Apply.roomLeft(entry) then
        Watcher.off[id] = 'done'
        return true
    end
    Watcher.off[id] = 'waiting'
    local interior, conflict = loadedInterior(entry)
    if interior then
        DisDevIpl.Apply.clear(entry, interior)
    end
    if interior or conflict then
        Watcher.off[id] = 'done'
        return true
    end
    return false
end

---Forgets the places the player left: near and on (Watcher.near), or near and switched off (Watcher.off).
---@param found table<string, table>
local function leave(found)
    local isActive = DisDevIpl.Apply.isActive
    for id, entry in pairs(Watcher.near) do
        if not found[id] or not isActive(entry) then
            local handle = Watcher.ready[id]
            if found[id] and handle and handle ~= 0 and IsValidInterior(handle) then
                DisDevIpl.Apply.clear(entry, handle) -- switched off while the player is there
                Watcher.off[id] = 'done'
            end
            onExit(entry)
            Watcher.near[id] = nil
        end
    end
    for id in pairs(Watcher.off) do
        if not found[id] or isActive(found[id]) then
            Watcher.off[id] = nil
        end
    end
end

---One tick of the watcher. Returns the time to wait before the next one.
---@return integer ms
function Watcher.tick()
    local pos = GetEntityCoords(PlayerPedId())
    local found = Watcher.inside(pos.x, pos.y, pos.z)
    local sleep = Watcher.IDLE_MS
    DisDevIpl.Specials.tick(pos, DisDevIpl.Apply.isActive)
    leave(found)
    local now = GetGameTimer()
    for id, entry in pairs(found) do
        local done = true
        if DisDevIpl.Apply.isActive(entry) then
            if not Watcher.near[id] then
                Watcher.near[id] = entry
                Watcher.entered[id] = now
            end
            if Watcher.ready[id] == nil or Watcher.dirty[id] then
                done = tryApply(entry)
            end
        else
            if not Watcher.off[id] then
                Watcher.entered[id] = now
            end
            done = tryClear(entry)
        end
        if not done and now - (Watcher.entered[id] or now) < Watcher.LOADING_TIMEOUT_MS then
            sleep = Watcher.LOADING_MS
        end
    end
    if next(Watcher.pinned) then
        Watcher.releasePins()
    end
    return sleep
end

---Starts the single watcher thread (once).
function Watcher.start()
    if Watcher.running then
        return
    end
    Watcher.running = true
    CreateThread(function()
        while Watcher.running do
            Wait(Watcher.tick())
        end
    end)
end

---The choices changed: every interior the player is in is applied again on the next tick (now).
function Watcher.invalidate()
    for id in pairs(Watcher.near) do
        Watcher.dirty[id] = true
    end
    for id in pairs(Watcher.ready) do
        Watcher.dirty[id] = true
    end
    if Watcher.running then
        Watcher.tick()
    end
end

---Stops the thread and gives back what was changed (resource stop).
function Watcher.stop()
    Watcher.running = false
    for _, entry in pairs(Watcher.near) do
        onExit(entry)
    end
    Watcher.near, Watcher.off = {}, {}
    Watcher.releasePins(true)
end
