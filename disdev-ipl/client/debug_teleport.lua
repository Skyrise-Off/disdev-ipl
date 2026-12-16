-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Teleport of the debug tool (client/debug.lua) and floor search of a place without a measured entry point.
-- The coordinates of 49 places are the origin of their MLO, under the floor: the teleport loads the collision
-- there, then looks for a floor with straight probes down from a little above the coordinates (and a few metres
-- around them), and puts the player on the one nearest to the coordinates that is inside an interior with room
-- above it. No floor = the player stays where he was and is told.

DisDevIpl = DisDevIpl or {}
local Debug = DisDevIpl.Debug or {}
DisDevIpl.Debug = Debug

Debug.COLLISION_TIMEOUT_MS = 5000 -- longest wait for the collision and the interior around the coordinates
Debug.PROBE_TIMEOUT_MS = 500 -- longest wait for one probe
Debug.FLOOR_STARTS = { 0.5, 1.5, 3.0, 5.0 } -- metres above the coordinates where a probe starts
Debug.FLOOR_DEPTH = 15.0 -- metres below the coordinates where a probe ends
Debug.FLOOR_OFFSETS = { { 0, 0 }, { 2, 0 }, { -2, 0 }, { 0, 2 }, { 0, -2 }, { 4, 0 }, { -4, 0 }, { 0, 4 }, { 0, -4 } }
Debug.HEADROOM = 1.8 -- free height needed above a floor (the player stands there)
Debug.PED_ABOVE_FLOOR = 1.0 -- height of the player position above the floor (same as the measured entry points)
Debug.OTHER_INTERIOR_PENALTY = 50.0 -- a floor in another interior than the place loses against any floor in it
Debug.WORLD = 1 -- trace flag: the map and the interiors (no vehicle, ped or object)
Debug.IGNORE = 7 -- option flags: glass, see-through and no-collision surfaces ignored
Debug.CANDIDATE_DEPTH = 4.0 -- metres below a candidate entry point (not measured yet) where its floor must be
Debug.trip = nil -- { ped, from, heading } while a teleport runs
Debug.computed = {} -- [id] = { x, y, z } floor found by the last teleport (shown by the panel)

---Best floor among the candidates: inside an interior, room above, nearest to the coordinates (the place itself first).
---Pure (no native): tested offline.
---@param origin table { x, y, z }
---@param candidates table[] { x, y, z, headroom = boolean, interior = boolean (inside one), same = boolean (the place) }
---@return table|nil floor { x, y, z }
function Debug.pickFloor(origin, candidates)
    local best, bestScore
    for _, c in ipairs(candidates) do
        if c.headroom and c.interior then
            local dx, dy, dz = c.x - origin.x, c.y - origin.y, c.z - origin.z
            local score = math.sqrt(dx * dx + dy * dy + dz * dz) + (c.same and 0 or Debug.OTHER_INTERIOR_PENALTY)
            if not bestScore or score < bestScore then
                best, bestScore = c, score
            end
        end
    end
    return best and { x = best.x, y = best.y, z = best.z } or nil
end

---One straight probe against the map, waited for at most PROBE_TIMEOUT_MS.
---@return table|nil hit position of the first surface met, nil when none
local function probe(x1, y1, z1, x2, y2, z2, ped)
    local handle = StartShapeTestLosProbe(x1, y1, z1, x2, y2, z2, Debug.WORLD, ped, Debug.IGNORE)
    local deadline = GetGameTimer() + Debug.PROBE_TIMEOUT_MS
    while true do
        local status, hit, coords = GetShapeTestResult(handle)
        if status ~= 1 then
            return status == 2 and (hit == true or hit == 1) and coords or nil
        end
        if GetGameTimer() > deadline then
            return nil
        end
        Wait(0) -- slice: one probe, at most PROBE_TIMEOUT_MS, only during a teleport
    end
end

---Room to stand above a point (HEADROOM)?
local function hasRoom(x, y, z, ped)
    return probe(x, y, z, x, y, z + Debug.HEADROOM, ped) == nil
end

---Floors under the coordinates of a place (collision loaded), then the best one.
---@param entry table
---@param interior integer handle of the place, or 0
---@param ped integer
---@return table|nil floor { x, y, z }
function Debug.findFloor(entry, interior, ped)
    local c = entry.coords
    local anyInterior = #entry.archetypes == 0 -- a map state (no interior): any floor will do
    local candidates, seen = {}, {}
    for _, o in ipairs(Debug.FLOOR_OFFSETS) do
        local x, y = c.x + o[1], c.y + o[2]
        for _, up in ipairs(Debug.FLOOR_STARTS) do
            local hit = probe(x, y, c.z + up, x, y, c.z - Debug.FLOOR_DEPTH, ped)
            local key = hit and ('%.1f:%.1f:%.1f'):format(hit.x, hit.y, hit.z) or ''
            if hit and not seen[key] then
                seen[key] = true
                local z = hit.z + 0.05
                local here = GetInteriorAtCoords(hit.x, hit.y, z + Debug.PED_ABOVE_FLOOR)
                candidates[#candidates + 1] = {
                    x = hit.x,
                    y = hit.y,
                    z = hit.z,
                    headroom = hasRoom(hit.x, hit.y, z, ped),
                    interior = anyInterior or here ~= 0,
                    same = anyInterior or (interior ~= 0 and here == interior),
                }
            end
        end
    end
    return Debug.pickFloor(c, candidates)
end

---Floor right under a candidate entry point (not measured yet), with room above it, or nil.
---@param p table { x, y, z }
---@param ped integer
---@return table|nil floor { x, y, z }
local function candidateFloor(p, ped)
    local hit = probe(p.x, p.y, p.z + 0.5, p.x, p.y, p.z - Debug.CANDIDATE_DEPTH, ped)
    if hit and hasRoom(hit.x, hit.y, hit.z + 0.05, ped) then
        return { x = hit.x, y = hit.y, z = hit.z }
    end
    return nil
end

---Waits (at most COLLISION_TIMEOUT_MS) for the collision around the player and the interior of the place.
---@param entry table
---@param ped integer
---@return integer interior handle of the place, or 0
local function waitLoaded(entry, ped)
    local c = entry.coords
    local deadline = GetGameTimer() + Debug.COLLISION_TIMEOUT_MS
    local interior = 0
    while GetGameTimer() < deadline do
        RequestCollisionAtCoord(c.x, c.y, c.z)
        interior = DisDevIpl.Apply.handleOf(entry)
        if interior ~= 0 then
            DisDevIpl.Watcher.pin(entry.id, interior) -- given back by the watcher once the player is away
        end
        local inside = #entry.archetypes == 0 or (interior ~= 0 and IsInteriorReady(interior))
        if inside and HasCollisionLoadedAroundEntity(ped) then
            return interior
        end
        Wait(50) -- slice: the teleport waits for the collision, at most COLLISION_TIMEOUT_MS
    end
    return interior
end

---Tells the player a text of the locales: in the menu when it is open, else a notification of the game.
---@param key string
local function tell(key, id)
    local _, strings = DisDevIpl.ClientMenu.texts()
    local text = strings[key] or key
    if DisDevIpl.ClientMenu.isOpen then
        TriggerEvent('disdev-ipl:teleportFailed', id, text)
        return
    end
    BeginTextCommandThefeedPost('STRING') -- notify: standalone library, no ox_lib to notify with
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandThefeedPostTicker(false, true) -- notify: standalone library, no ox_lib to notify with
end

local function fadeOut()
    DoScreenFadeOut(250)
    local deadline = GetGameTimer() + 1000
    while not IsScreenFadedOut() and GetGameTimer() < deadline do
        Wait(0) -- slice: waiting for the fade, at most 1 s
    end
end

---Puts the player on the entry point of the catalogue. A candidate point (entryVerified: false) is kept only with a
---floor and room right under it, looked for once the place is loaded (the player waits frozen).
---@return string|nil how nil when the point cannot be used
local function goToEntry(entry, ped)
    local p = entry.entry
    if not p then
        return nil
    end
    RequestCollisionAtCoord(p.x, p.y, p.z)
    SetEntityCoordsNoOffset(ped, p.x, p.y, p.z, false, false, false)
    SetEntityHeading(ped, p.w)
    local deadline = GetGameTimer() + Debug.COLLISION_TIMEOUT_MS
    while not HasCollisionLoadedAroundEntity(ped) and GetGameTimer() < deadline do
        RequestCollisionAtCoord(p.x, p.y, p.z)
        Wait(50)
    end
    if p.verified then
        return 'entry point'
    end
    FreezeEntityPosition(ped, true)
    waitLoaded(entry, ped)
    local floor = candidateFloor(p, ped)
    FreezeEntityPosition(ped, false)
    if not floor then
        return nil
    end
    SetEntityCoordsNoOffset(ped, p.x, p.y, floor.z + Debug.PED_ABOVE_FLOOR, false, false, false)
    return 'candidate entry point (measure it: /ipldebug entry)'
end

---Puts the player on the floor found at the coordinates of the place (he waits there frozen while it loads).
---@return string|nil how nil when no floor was found
local function goToFloor(entry, ped)
    local c = entry.coords
    FreezeEntityPosition(ped, true)
    SetEntityCoordsNoOffset(ped, c.x, c.y, c.z, false, false, false)
    local floor = Debug.findFloor(entry, waitLoaded(entry, ped), ped)
    if not floor then
        return nil -- still frozen: Debug.goBack puts him back first
    end
    Debug.computed[entry.id] = floor
    SetEntityCoordsNoOffset(ped, floor.x, floor.y, floor.z + Debug.PED_ABOVE_FLOOR, false, false, false)
    FreezeEntityPosition(ped, false)
    return 'floor found at its coordinates'
end

---Puts the player back where the running teleport took him (no floor found, or the resource stops).
function Debug.goBack()
    local trip = Debug.trip
    if not trip then
        return
    end
    Debug.trip = nil
    SetEntityCoordsNoOffset(trip.ped, trip.from.x, trip.from.y, trip.from.z, false, false, false)
    SetEntityHeading(trip.ped, trip.heading)
    FreezeEntityPosition(trip.ped, false)
    DoScreenFadeIn(250)
end

---Teleports the player to an interior: its measured entry point, a candidate entry point with a floor under it, else
---a floor found at its coordinates.
---@param entry table
function Debug.teleport(entry)
    CreateThread(function()
        local ped = PlayerPedId()
        -- a teleport asked during another one keeps the place the player really left
        Debug.trip = Debug.trip or { ped = ped, from = GetEntityCoords(ped), heading = GetEntityHeading(ped) }
        fadeOut()
        local how = goToEntry(entry, ped) or goToFloor(entry, ped)
        if not how then
            Debug.goBack()
            DisDevIpl.Util.log('no floor found at %s (%s): you stay where you were', entry.id, entry.name)
            tell('teleport_no_floor', entry.id)
            return
        end
        Debug.trip = nil
        DoScreenFadeIn(250)
        DisDevIpl.Util.log('teleported to %s (%s), %s', entry.id, entry.name, how)
        -- local event: the menu opens its panel on this place (client/menu_panel.lua)
        TriggerEvent('disdev-ipl:teleported', entry.id)
    end)
end
