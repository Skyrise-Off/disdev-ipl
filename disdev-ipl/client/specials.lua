-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Special behaviours of some interiors (catalogue field `special`, docs/catalogue-format.md). Each one runs only
-- for an active interior and, when it needs the player, only while he is near.
--   cayoperico-island          island switched on while the player is near (SET_ISLAND_ENABLED, build 2189+)
--   northyankton               North Yankton minimap while the player is there (SET_MINIMAP_IN_PROLOGUE)
--   exteriorCull:<model>       hides the facade that covers the interior, every frame while the player is inside
--   mansionGenericSwap:<ipl>   removes the "generic" IPL of a villa while the player is within 200 m
--   yachtWater                 jacuzzi water object of the heist yacht while the player is aboard
--   hideModel:<model>@x,y,z    hides one map object while the interior is active
--   object:<model>@x,y,z,h[#room]  local frozen object the game script places, always there while the player is
--                              near (catalogue options and variant values carry the same objects: `objects`)
-- Objects (tags and the `objects` of the chosen options and variants) are local to the player: created while he is
-- near the interior, kept in step with the choices (Specials.syncObjects, one loading thread per change, none per
-- object), deleted when he leaves.
-- Unknown tags are ignored.

DisDevIpl = DisDevIpl or {}
local Specials = DisDevIpl.Specials or {}
DisDevIpl.Specials = Specials

Specials.CAYO_ISLAND = 'HeistIsland'
Specials.MANSION_DISTANCE = 200.0
Specials.HIDE_RADIUS = 5.0
Specials.YACHT_WATER = {
    key = 'yachtWater',
    model = 'apa_mp_apa_yacht_jacuzzi_ripple1',
    x = -2023.773,
    y = -1038.0,
    z = 5.40,
    heading = 0.0,
}

Specials.culls = Specials.culls or {} -- [id] = state of the cull thread
Specials.hidden = Specials.hidden or {} -- [tag] = { x, y, z, hash }
Specials.props = Specials.props or {} -- [id] = { wanted = { [key] = object }, handles = { [key] = handle }, pending }
Specials.MODEL_TIMEOUT_MS = 5000
Specials.swapped = Specials.swapped or {} -- [ipl] = true while removed by the mansion swap
Specials.mansions = Specials.mansions or {} -- { entry, ipls } for the entries with a mansionGenericSwap tag
Specials.hides = Specials.hides or {} -- { entry, tag, hide } for each hideModel tag of the catalogue

---Tags of an entry with a given name, and their argument (`name:arg`).
---@param entry table
---@param name string
---@return string[] args
function Specials.args(entry, name)
    local out = {}
    for _, tag in ipairs(entry.special) do
        local n, arg = tag:match('^([%w%-]+):?(.*)$')
        if n == name then
            out[#out + 1] = arg
        end
    end
    return out
end

local function has(entry, name)
    return #Specials.args(entry, name) > 0
end

---Reads a `model@x,y,z` argument.
---@param arg string
---@return table|nil
function Specials.parseHide(arg)
    local model, x, y, z = arg:match('^([%w_]+)@(%-?[%d.]+),(%-?[%d.]+),(%-?[%d.]+)$')
    if not model then
        return nil
    end
    return { model = model, x = tonumber(x), y = tonumber(y), z = tonumber(z) }
end

---Reads an object argument `model@x,y,z,heading[,pitch,roll][~tint][#room]` (shared/parse.lua). Pure.
---@param arg string
---@return table|nil
function Specials.parseObject(arg)
    return DisDevIpl.Parse.object(arg)
end

---Every object an interior wants for these choices: its `object:` and `yachtWater` tags, then the objects of its options and variants.
---@param entry table
---@param effective table
---@return table[]
function Specials.objectsOf(entry, effective)
    local list = {}
    for _, arg in ipairs(Specials.args(entry, 'object')) do
        list[#list + 1] = Specials.parseObject(arg)
    end
    if has(entry, 'yachtWater') then
        list[#list + 1] = Specials.YACHT_WATER
    end
    for _, o in ipairs(DisDevIpl.Choices.objects(entry, effective)) do
        list[#list + 1] = o
    end
    return list
end

local function place(o, interior)
    local hash = GetHashKey(o.model)
    local obj = CreateObjectNoOffset(hash, o.x, o.y, o.z, false, false, false)
    SetEntityRotation(obj, o.pitch or 0.0, o.roll or 0.0, o.heading, 2, true)
    FreezeEntityPosition(obj, true)
    if o.tint then
        SetObjectTextureVariation(obj, o.tint)
    end
    if o.room and interior and interior ~= 0 then
        ForceRoomForEntity(obj, interior, GetHashKey(o.room))
    end
    return obj
end

---Creates the missing objects of a slot on one thread: every model requested at once, then each object placed when
---its model is in memory (or skipped after Specials.MODEL_TIMEOUT_MS). An object no longer wanted is not created.
local function spawnObjects(slot, list)
    CreateThread(function()
        local hashes = {}
        for _, o in ipairs(list) do
            local hash = GetHashKey(o.model)
            if not hashes[hash] then
                if IsModelValid(hash) then
                    hashes[hash] = true
                    RequestModel(hash)
                else
                    hashes[hash] = false
                    DisDevIpl.Util.logOnce('object:' .. o.model, 'object model "%s" is not in this game build', o.model)
                end
            end
        end
        local deadline = GetGameTimer() + Specials.MODEL_TIMEOUT_MS
        for _, o in ipairs(list) do
            local hash = GetHashKey(o.model)
            while hashes[hash] and not HasModelLoaded(hash) and GetGameTimer() < deadline and not slot.stop do
                Wait(50)
            end
            if slot.stop then
                break
            end
            slot.pending[o.key] = nil
            if hashes[hash] and HasModelLoaded(hash) and slot.wanted[o.key] and not slot.handles[o.key] then
                slot.handles[o.key] = place(o, slot.interior)
            end
        end
        for hash, valid in pairs(hashes) do
            if valid then
                SetModelAsNoLongerNeeded(hash)
            end
        end
    end)
end

local function deleteHandle(obj)
    if obj and DoesEntityExist(obj) then
        DeleteEntity(obj)
    end
end

---Deletes the objects of an entry and stops their creation.
local function removeObjects(id)
    local slot = Specials.props[id]
    Specials.props[id] = nil
    if not slot then
        return
    end
    slot.stop = true
    for _, obj in pairs(slot.handles) do
        deleteHandle(obj)
    end
end

---Keeps the objects of an interior the player is in, in step with its choices: objects no longer wanted are
---deleted, new ones created (one thread for all of them), the others are left untouched.
---@param entry table
---@param interior integer interior handle (0 when the entry has nothing to set inside)
---@param effective table effective choices
function Specials.syncObjects(entry, interior, effective)
    local id = entry.id
    local list = Specials.objectsOf(entry, effective)
    local slot = Specials.props[id]
    if #list == 0 then
        removeObjects(id)
        return
    end
    if not slot then
        slot = { wanted = {}, handles = {}, pending = {}, stop = false }
        Specials.props[id] = slot
    end
    slot.interior = interior
    local wanted = {}
    for _, o in ipairs(list) do
        wanted[o.key] = o
    end
    slot.wanted = wanted
    for key, obj in pairs(slot.handles) do
        if not wanted[key] then
            deleteHandle(obj)
            slot.handles[key] = nil
        end
    end
    local missing = {}
    for _, o in ipairs(list) do
        if not slot.handles[o.key] and not slot.pending[o.key] then
            slot.pending[o.key] = true
            missing[#missing + 1] = o
        end
    end
    if #missing > 0 then
        spawnObjects(slot, missing)
    end
end

---Reads once the tags looked at on every watcher tick or after every state change.
---@param list table[]
function Specials.index(list)
    local mansions, hides = {}, {}
    for _, entry in ipairs(list) do
        local ipls = Specials.args(entry, 'mansionGenericSwap')
        if #ipls > 0 then
            mansions[#mansions + 1] = { entry = entry, ipls = ipls }
        end
        for _, tag in ipairs(Specials.args(entry, 'hideModel')) do
            hides[#hides + 1] = { entry = entry, tag = tag, hide = Specials.parseHide(tag) }
        end
    end
    Specials.mansions, Specials.hides = mansions, hides
end

local function cullThread(interior, models, state)
    DisDevIpl.Apply.whileInside(interior, state, function()
        for i = 1, #models do
            EnableExteriorCullModelThisFrame(models[i])
        end
        DisableOcclusionThisFrame()
    end)
end

---The player came near an active interior.
---@param entry table
---@param interior? integer interior handle (0 or nil when the entry has nothing to set inside)
function Specials.onEnter(entry, interior)
    local id = entry.id
    if has(entry, 'cayoperico-island') and DisDevIpl.Build.number >= 2189 then
        SetIslandEnabled(Specials.CAYO_ISLAND, true)
    end
    if has(entry, 'northyankton') or entry.group == 'northyankton' then
        SetMinimapInPrologue(true)
    end
    local cull = Specials.args(entry, 'exteriorCull')
    if #cull > 0 and not Specials.culls[id] then
        local models = {}
        for i, m in ipairs(cull) do
            models[i] = GetHashKey(m)
        end
        local state = { stop = false }
        Specials.culls[id] = state
        CreateThread(function()
            cullThread(interior or 0, models, state)
        end)
    end
end

---The player left the interior (or it was switched off).
---@param entry table
function Specials.onExit(entry)
    local id = entry.id
    if has(entry, 'cayoperico-island') and DisDevIpl.Build.number >= 2189 then
        SetIslandEnabled(Specials.CAYO_ISLAND, false)
    end
    if has(entry, 'northyankton') or entry.group == 'northyankton' then
        SetMinimapInPrologue(false)
    end
    if Specials.culls[id] then
        Specials.culls[id].stop = true
        Specials.culls[id] = nil
    end
    removeObjects(id)
end

---World part (no player needed): hides the map objects of the active interiors. Called after each state change.
---@param isActive fun(entry: table): boolean
function Specials.syncWorld(isActive)
    local wanted = {}
    for _, item in ipairs(Specials.hides) do
        if item.hide and isActive(item.entry) then
            wanted[item.tag] = item.hide
        end
    end
    for tag, h in pairs(Specials.hidden) do
        if not wanted[tag] then
            RemoveModelHide(h.x, h.y, h.z, Specials.HIDE_RADIUS, GetHashKey(h.model), false)
            Specials.hidden[tag] = nil
        end
    end
    for tag, h in pairs(wanted) do
        if not Specials.hidden[tag] then
            CreateModelHide(h.x, h.y, h.z, Specials.HIDE_RADIUS, GetHashKey(h.model), true)
            Specials.hidden[tag] = h
        end
    end
end

---Watcher tick part: the villa swap (a few entries, distance only).
---@param pos table player position
---@param isActive fun(entry: table): boolean
function Specials.tick(pos, isActive)
    local r2 = Specials.MANSION_DISTANCE * Specials.MANSION_DISTANCE
    for _, m in ipairs(Specials.mansions) do
        local c = m.entry.coords
        local dx, dy = pos.x - c.x, pos.y - c.y
        local near = isActive(m.entry) and dx * dx + dy * dy <= r2
        for _, ipl in ipairs(m.ipls) do
            if near and not Specials.swapped[ipl] then
                RemoveIpl(ipl)
                Specials.swapped[ipl] = true
            elseif not near and Specials.swapped[ipl] then
                RequestIpl(ipl)
                Specials.swapped[ipl] = nil
            end
        end
    end
end

---Gives everything back (resource stop): culls stopped, objects deleted, hidden objects shown, villas restored.
function Specials.stopAll()
    for id, state in pairs(Specials.culls) do
        state.stop = true
        Specials.culls[id] = nil
    end
    for id in pairs(Specials.props) do
        removeObjects(id)
    end
    for tag, h in pairs(Specials.hidden) do
        RemoveModelHide(h.x, h.y, h.z, Specials.HIDE_RADIUS, GetHashKey(h.model), false)
        Specials.hidden[tag] = nil
    end
    for ipl in pairs(Specials.swapped) do
        RequestIpl(ipl)
        Specials.swapped[ipl] = nil
    end
end
