-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- /ipldebug dump (debug tool only, client/debug.lua): the state of every place around the player, as the game
-- sees it, sent to the server console (server/dump.lua) so it can be read without the F8 console.
-- Per place: interiors found (by type, plain, the player's), ready / valid / disabled / capped, archetypes, every
-- entity set of the catalogue with its state, IPLs, timecycles, objects, then the last writes to interiors.

DisDevIpl = DisDevIpl or {}
local Dump = DisDevIpl.Dump or {}
DisDevIpl.Dump = Dump

Dump.EVENT = 'disdev-ipl:dump'
Dump.LINE = 220 -- characters per line (lists are cut into several lines)
Dump.BPS = 20000 -- latent event speed (bytes per second)
Dump.ALWAYS = { 'casinoheist.arcade.main', 'casinoheist.arcade.basement' } -- places always dumped near the player

local function A()
    return DisDevIpl.Apply
end

---Native BOOL as a Lua boolean (the natives answer 1 / 0 or true / false).
local function yes(v)
    return v == true or v == 1
end

local function hashOf(interior)
    if interior == 0 then
        return 0
    end
    return A().archetypeOf(interior)
end

---One interior handle described: valid, ready, disabled, capped, archetype hash.
local function describe(interior)
    if interior == 0 then
        return '0'
    end
    return ('%d(valid=%s ready=%s disabled=%s capped=%s hash=%d)'):format(
        interior,
        tostring(IsValidInterior(interior)),
        tostring(IsInteriorReady(interior)),
        tostring(IsInteriorDisabled(interior)),
        tostring(IsInteriorCapped(interior)),
        hashOf(interior)
    )
end

---Adds `prefix` + items joined by spaces, cut into lines of at most Dump.LINE characters.
local function addList(out, prefix, items)
    if #items == 0 then
        out[#out + 1] = prefix .. '(none)'
        return
    end
    local line = prefix
    for _, item in ipairs(items) do
        if #line + #item + 1 > Dump.LINE and line ~= prefix then
            out[#out + 1] = line
            line = prefix .. '  '
        end
        line = line .. item .. ' '
    end
    out[#out + 1] = line
end

---Room of the player: key, index, name and timecycle.
local function roomOf(ped, interior)
    local key = GetRoomKeyFromEntity(ped)
    if interior == 0 then
        return ('room key %d (outside)'):format(key)
    end
    local index = GetInteriorRoomIndexByHash(interior, key)
    if not index or index < 0 then
        return ('room key %d, index %s'):format(key, tostring(index))
    end
    return ('room key %d, index %d, name %s, timecycle %d'):format(
        key,
        index,
        tostring(GetInteriorRoomName(interior, index)),
        GetInteriorRoomTimecycle(interior, index)
    )
end

---Interiors found at the place and what the resource knows of it.
local function addInteriors(out, entry, handle)
    local W, id, c = DisDevIpl.Watcher, entry.id, entry.coords
    out[#out + 1] = ('== %s (%s) coords %.2f,%.2f,%.2f radius %.0f'):format(id, entry.name, c.x, c.y, c.z, entry.radius)
    out[#out + 1] = ('active=%s enabledFlag=%s conflict=%s near=%s ready=%s dirty=%s needsInterior=%s'):format(
        tostring(A().isActive(entry)),
        tostring(A().global.e[id]),
        tostring(A().conflicts[id] == true),
        tostring(W.near[id] ~= nil),
        tostring(W.ready[id]),
        tostring(W.dirty[id] == true),
        tostring(DisDevIpl.Choices.needsInterior(entry))
    )
    out[#out + 1] = ('handleOf=%s'):format(describe(handle))
    for _, name in ipairs(entry.archetypes) do
        out[#out + 1] = ('  byType %s (hash %d) = %d'):format(
            name,
            DisDevIpl.Catalogue.hash(name),
            GetInteriorAtCoordsWithType(c.x, c.y, c.z, name)
        )
    end
    out[#out + 1] = ('  plain GetInteriorAtCoords(coords) = %s'):format(describe(GetInteriorAtCoords(c.x, c.y, c.z)))
end

---Choices wanted and choices written to the interior.
local function addChoices(out, entry, effective)
    local applied = A().applied[entry.id]
    out[#out + 1] = ('effective style=%s tint=%s; applied to %s (style %s)'):format(
        tostring(effective.style),
        tostring(effective.tint),
        tostring(applied and applied.interior),
        tostring(applied and applied.choices and applied.choices.style)
    )
    local variants = {}
    for _, k in ipairs(DisDevIpl.Util.sortedKeys(effective.variants or {})) do
        variants[#variants + 1] = ('%s=%s'):format(k, tostring(effective.variants[k]))
    end
    addList(out, 'variants: ', variants)
end

---Every set the catalogue knows: P = planned (chosen), then its state on the place and on the player's interior.
local function addSets(out, entry, plan, handle, playerInterior)
    local sets, mismatch = {}, {}
    for _, set in ipairs(DisDevIpl.Util.sortedKeys(DisDevIpl.Choices.allSets(entry))) do
        local on = handle ~= 0 and yes(IsInteriorEntitySetActive(handle, set))
        local mine = playerInterior ~= 0
            and playerInterior ~= handle
            and yes(IsInteriorEntitySetActive(playerInterior, set))
        sets[#sets + 1] = ('%s%s=%d%s'):format(
            plan.sets[set] and 'P:' or '',
            set,
            on and 1 or 0,
            mine and '(ON in player interior)' or ''
        )
        if handle ~= 0 and (plan.sets[set] == true) ~= on then
            mismatch[#mismatch + 1] = set
        end
    end
    addList(out, 'sets: ', sets)
    addList(out, 'sets not as planned: ', mismatch)
end

---Every IPL of the place: P = planned (chosen), G = loaded by the game itself (Apply.gameIpls), then 1 / 0 active.
local function addIpls(out, entry, plan)
    local ipls = {}
    for _, name in ipairs(DisDevIpl.Util.sortedKeys(DisDevIpl.Choices.allIpls(entry))) do
        ipls[#ipls + 1] = ('%s%s%s=%d'):format(
            plan.ipls[name] and 'P:' or '',
            A().gameIpls[name] and 'G:' or '',
            name,
            yes(IsIplActive(name)) and 1 or 0
        )
    end
    addList(out, 'ipls: ', ipls)
end

local function addTimecycles(out, plan, handle)
    local list = {}
    for _, tc in ipairs(plan.timecycles) do
        local index = handle ~= 0 and GetInteriorRoomIndexByHash(handle, GetHashKey(tc.room)) or -1
        list[#list + 1] = ('%s=%s(now %s, want %d)'):format(
            tc.room,
            tc.timecycle,
            tostring(index >= 0 and GetInteriorRoomTimecycle(handle, index) or 'no room'),
            GetHashKey(tc.timecycle)
        )
    end
    addList(out, 'timecycles: ', list)
end

local function addObjects(out, id)
    local slot = DisDevIpl.Specials.props[id]
    local objects = {}
    for _, obj in pairs(slot and slot.handles or {}) do
        local exists = DoesEntityExist(obj)
        local p = exists and GetEntityCoords(obj) or vector3(0, 0, 0)
        objects[#objects + 1] = ('%d(exists=%s at %.2f,%.2f,%.2f interior %d)'):format(
            obj,
            tostring(exists),
            p.x,
            p.y,
            p.z,
            exists and GetInteriorFromEntity(obj) or 0
        )
    end
    addList(out, 'objects created: ', objects)
end

---Lines for one place of the catalogue.
local function addPlace(out, entry, playerInterior)
    local handle = A().handleOf(entry)
    local effective = A().effective(entry)
    local plan = DisDevIpl.Choices.plan(entry, effective)
    addInteriors(out, entry, handle)
    addChoices(out, entry, effective)
    addSets(out, entry, plan, handle, playerInterior)
    addIpls(out, entry, plan)
    addTimecycles(out, plan, handle)
    out[#out + 1] = ('exclusiveWith: %s; special: %s'):format(
        table.concat(entry.exclusiveWith, ','),
        table.concat(entry.special, ' ')
    )
    addObjects(out, entry.id)
end

---Every line of the dump for the player's position, or for one place wherever the player is.
---@param id? string place of the catalogue (the places around the player when nil)
---@return string[]
function Dump.collect(id)
    local ped = PlayerPedId()
    local pos = GetEntityCoords(ped)
    local playerInterior = GetInteriorFromEntity(ped)
    local out = {}
    out[#out + 1] = ('build %d, player at %.3f,%.3f,%.3f heading %.1f'):format(
        DisDevIpl.Build.number,
        pos.x,
        pos.y,
        pos.z,
        GetEntityHeading(ped)
    )
    out[#out + 1] = ('player interior %s; %s'):format(describe(playerInterior), roomOf(ped, playerInterior))
    out[#out + 1] = ('GetInteriorAtCoords(player) = %s'):format(describe(GetInteriorAtCoords(pos.x, pos.y, pos.z)))
    local others = GlobalState['disdev-ipl:others']
    out[#out + 1] = ('other IPL resources: %s'):format(type(others) == 'table' and table.concat(others, ',') or 'none')
    local places = {}
    if id then
        places[id] = DisDevIpl.Catalogue.byId[id]
    else
        places = DisDevIpl.Watcher.inside(pos.x, pos.y, pos.z)
        for _, always in ipairs(Dump.ALWAYS) do
            local entry = DisDevIpl.Catalogue.byId[always]
            local c = entry and entry.coords
            if c and #(pos - vector3(c.x, c.y, c.z)) < 200.0 then
                places[always] = entry
            end
        end
    end
    for _, placeId in ipairs(DisDevIpl.Util.sortedKeys(places)) do
        addPlace(out, places[placeId], playerInterior)
    end
    local now = GetGameTimer()
    out[#out + 1] = ('== last writes to interiors (%d kept)'):format(#A().history)
    for _, h in ipairs(A().history) do
        out[#out + 1] = ('  %.1f s ago: %s on %d: %s'):format((now - h.t) / 1000, h.id, h.interior, h.what)
    end
    return out
end

---Collects the dump and sends it to the server console (the server checks the access again).
---@param id? string one place of the catalogue (the places around the player when nil)
function Dump.run(id)
    local ok, lines = pcall(Dump.collect, id)
    if not ok then
        lines = { 'dump failed: ' .. tostring(lines) }
    end
    for _, line in ipairs(lines) do
        print(line) -- F8 too
    end
    TriggerLatentServerEvent(Dump.EVENT, Dump.BPS, lines)
    DisDevIpl.Util.log('dump sent to the server console (%d lines)', #lines)
end
