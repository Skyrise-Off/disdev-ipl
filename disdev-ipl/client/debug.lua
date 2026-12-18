-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Debug tool, only when the server sets `setr disdev_ipl_debug true` AND gives this player the ACE
-- command.ipldebug (/ipldebug is a server command: the ACE is checked there at each use, server/debug.lua).
-- Off by default: the command answers that it is off and no thread runs.
--   /ipldebug            shows or hides the panel: interior id, archetype, hash, active entity sets, build
--   /ipldebug next|prev  teleports to the next / previous interior of the catalogue (available on this build)
--   /ipldebug tp <id>    teleports to one interior (its entry point, a candidate point when a floor is under it,
--                        else a floor found at its coordinates: client/debug_teleport.lua)
--   /ipldebug entry      prints the "entry" line of the catalogue for the player's position (F8 console)
--   /ipldebug dump [id]  sends the state of the places around the player (or of one place, wherever the player is)
--                        to the server console (client/dump.lua)
--   /ipldebug find <model> [radius]  prints the hideModel/object tags of the closest map object of a model (F8)
--   /ipldebug pictures [family]  checks the game pictures of the menu, then shows them one by one (client/pictures.lua)

DisDevIpl = DisDevIpl or {}
local Debug = DisDevIpl.Debug or {}
DisDevIpl.Debug = Debug

Debug.CONVAR = 'disdev_ipl_debug'
Debug.BAG_KEY = 'disdev-ipl:debug'
Debug.ACE = 'command.ipldebug'
Debug.REFRESH_MS = 500
Debug.panel = false
Debug.index = 0
Debug.lines = {}
Debug.generation = 0 -- one panel thread at most: an older thread ends when this changes

---Is the debug tool switched on by the server (convar)?
---@return boolean
function Debug.enabled()
    return GetConvar(Debug.CONVAR, 'false') == 'true'
end

---May this player use it (convar and the ACE checked by the server)?
---@return boolean
function Debug.allowed()
    return Debug.enabled() and LocalPlayer.state[Debug.BAG_KEY] == true
end

local function say(fmt, ...)
    DisDevIpl.Util.log(fmt, ...)
end

---Other IPL resources running (server/conflicts.lua): they change the same interiors.
local function addOthers(lines)
    local others = GlobalState['disdev-ipl:others']
    for _, name in ipairs(type(others) == 'table' and others or {}) do
        if name == 'bob74_ipl' then
            lines[#lines + 1] = 'DisDev IPL replaces bob74_ipl: remove "ensure bob74_ipl" from your server.cfg'
        elseif type(name) == 'string' then
            lines[#lines + 1] = ('%s is also running: stop one of them'):format(name:sub(1, 64))
        end
    end
end

---Where the teleport puts the player in this place.
local function entryText(entry)
    if entry.entry then
        return entry.entry.verified and 'entry: measured (catalogue)'
            or 'entry: candidate from a source, not measured yet'
    end
    local found = Debug.computed[entry.id]
    if found then
        return ('entry: computed, floor %.2f, %.2f, %.2f (no entry in the catalogue)'):format(found.x, found.y, found.z)
    end
    return 'entry: computed at teleport (no entry in the catalogue)'
end

local function setsText(entry, interior)
    local active = {}
    for set in pairs(DisDevIpl.Choices.allSets(entry)) do
        if IsInteriorEntitySetActive(interior, set) then
            active[#active + 1] = set
        end
    end
    table.sort(active)
    return ('sets: %s'):format(#active > 0 and table.concat(active, ', ') or 'none')
end

local function signText(entry, sign)
    local def = DisDevIpl.Catalogue.signageOf(entry)
    local model = def and GetHashKey(def.model)
    return ('sign "%s": %s, target %s (id %s), model %s, linked %s, inside %s'):format(
        sign.text,
        tostring(sign.phase or 'starting'),
        tostring(def and IsNamedRendertargetRegistered(def.renderTarget) and 'registered' or 'missing'),
        tostring(sign.renderId),
        tostring(model and HasModelLoaded(model) and 'loaded' or 'not loaded'),
        tostring(model and IsNamedRendertargetLinked(model)),
        tostring(sign.inside == true)
    )
end

---Lines about a place of the catalogue, the player being in `interior`.
local function addPlace(lines, entry, interior, hash)
    lines[#lines + 1] = ('%s (%s)'):format(entry.id, entry.name)
    lines[#lines + 1] = entryText(entry)
    local custom = next(entry.archetypeHashes) and not entry.archetypeHashes[hash]
    lines[#lines + 1] = ('archetype %s%s'):format(
        tostring(entry.archetype),
        custom and ' - DIFFERENT (custom MLO?)' or ''
    )
    lines[#lines + 1] = setsText(entry, interior)
    local c = DisDevIpl.Apply.effective(entry)
    lines[#lines + 1] = ('style %s, tint %s, ready %s'):format(
        tostring(c.style),
        tostring(c.tint),
        tostring(DisDevIpl.ClientApi.IsReady(entry.id))
    )
    local applied = DisDevIpl.Watcher.ready[entry.id]
    if applied and applied ~= 0 and applied ~= interior then
        lines[#lines + 1] = ('choices applied to interior %d, not this one'):format(applied)
    end
    local sign = DisDevIpl.Signage.active[entry.id]
    if sign then
        lines[#lines + 1] = signText(entry, sign)
    end
end

---Lines of the panel for the player's position.
---@return string[]
function Debug.describeHere()
    local B = DisDevIpl.Build
    local ped = PlayerPedId()
    local pos = GetEntityCoords(ped)
    local lines = { ('disdev-ipl debug - build %d (%s)'):format(B.number, B.label()) }
    addOthers(lines)
    local interior = GetInteriorFromEntity(ped)
    if interior == 0 then
        lines[#lines + 1] = ('outside (%.2f, %.2f, %.2f)'):format(pos.x, pos.y, pos.z)
        return lines
    end
    local _, hash = GetInteriorLocationAndNamehash(interior)
    hash = (hash or 0) & 0xFFFFFFFF
    lines[#lines + 1] = ('interior %d, hash %d'):format(interior, hash)
    local id = DisDevIpl.ClientApi.GetInteriorAt(pos)
    local entry = id and DisDevIpl.Catalogue.byId[id] or nil
    if entry then
        addPlace(lines, entry, interior, hash)
    else
        lines[#lines + 1] = 'not in the catalogue'
    end
    return lines
end

local function drawLine(text, y)
    SetTextFont(0)
    SetTextScale(0.3, 0.3)
    SetTextColour(255, 255, 255, 230)
    SetTextOutline()
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(0.015, y)
end

local function panelThread(generation)
    local nextRefresh = 0
    while Debug.panel and Debug.generation == generation do
        local now = GetGameTimer()
        if now >= nextRefresh then
            Debug.lines = Debug.describeHere()
            nextRefresh = now + Debug.REFRESH_MS
        end
        for i, text in ipairs(Debug.lines) do
            drawLine(text, 0.30 + (i - 1) * 0.022)
        end
        Wait(0) -- frame: the debug panel is drawn only while it is open
    end
end

---Interiors that can be visited on this build, in catalogue order.
---@return table[]
function Debug.visitable()
    local out = {}
    for _, entry in ipairs(DisDevIpl.Catalogue.list) do
        if DisDevIpl.Build.check(entry) then
            out[#out + 1] = entry
        end
    end
    return out
end

---Line `entry` of the catalogue for the player's position (to measure the real entry point of a place).
---@return string
function Debug.entryLine()
    local ped = PlayerPedId()
    local pos = GetEntityCoords(ped)
    local id = DisDevIpl.ClientApi.GetInteriorAt(pos)
    return ('%s"entry": [%.3f, %.3f, %.3f, %.1f]'):format(
        id and (id .. ': ') or '',
        pos.x,
        pos.y,
        pos.z,
        GetEntityHeading(ped)
    )
end

Debug.FIND_RADIUS = 30.0
Debug.FIND_MAX_RADIUS = 200.0

---Closest map object of a model around the player, written as the `hideModel:` and `object:` tags of the
---catalogue (to measure a map fix). Only finds objects (doors, props), not static buildings.
---@param model string
---@param radius? number|string metres (a command argument is a string)
---@return string
function Debug.findLine(model, radius)
    local hash = GetHashKey(model)
    if not IsModelInCdimage(hash) then
        return ('model "%s" is not in this game build'):format(model)
    end
    local r = math.min(math.max(tonumber(radius) or Debug.FIND_RADIUS, 1.0), Debug.FIND_MAX_RADIUS)
    local pos = GetEntityCoords(PlayerPedId())
    local obj = GetClosestObjectOfType(pos.x, pos.y, pos.z, r, hash, false, false, false)
    if obj == 0 then
        return ('no object "%s" within %.0f m (static buildings are not found)'):format(model, r)
    end
    local c = GetEntityCoords(obj)
    return ('"hideModel:%s@%.3f,%.3f,%.3f"  "object:%s@%.3f,%.3f,%.3f,%.1f"'):format(
        model,
        c.x,
        c.y,
        c.z,
        model,
        c.x,
        c.y,
        c.z,
        GetEntityHeading(obj)
    )
end

local function step(dir)
    local list = Debug.visitable()
    if #list == 0 then
        say('the catalogue has no interior for this build')
        return
    end
    Debug.index = ((Debug.index - 1 + dir) % #list) + 1
    say('%d/%d', Debug.index, #list)
    Debug.teleport(list[Debug.index])
end

local function togglePanel()
    Debug.panel = not Debug.panel
    Debug.generation = Debug.generation + 1
    if Debug.panel then
        local mine = Debug.generation
        CreateThread(function()
            panelThread(mine)
        end)
    end
end

-- Sub-commands of /ipldebug; one that returns false was not typed right: the usage is shown
local SUBS = {}

function SUBS.next()
    step(1)
end

function SUBS.prev()
    step(-1)
end

function SUBS.tp(id)
    local entry = DisDevIpl.Catalogue.byId[id or '']
    if not entry then
        say('unknown interior "%s"', tostring(id))
        return
    end
    for i, e in ipairs(Debug.visitable()) do
        if e.id == id then
            Debug.index = i -- next and prev go on from here
        end
    end
    Debug.teleport(entry)
end

function SUBS.entry()
    say('%s', Debug.entryLine())
end

function SUBS.pictures(family)
    DisDevIpl.Pictures.debug(family)
end

function SUBS.dump(id)
    if id and not DisDevIpl.Catalogue.byId[id] then
        return false
    end
    DisDevIpl.Dump.run(id)
end

function SUBS.find(model, radius)
    if not model then
        return false
    end
    say('%s', Debug.findLine(model, radius))
end

---Runs /ipldebug. `allowed` = answer of the server, which reads the ACE again at each use (server/debug.lua);
---without it, the answer written in the player state bag.
---@param args string[]
---@param allowed? boolean
function Debug.command(args, allowed)
    if not Debug.enabled() then
        say('debug tool is off (server: setr %s true)', Debug.CONVAR)
        return
    end
    if allowed == nil then
        allowed = Debug.allowed()
    end
    if not allowed then
        say('debug tool: you need the ACE %s (server: add_ace group.admin %s allow)', Debug.ACE, Debug.ACE)
        return
    end
    if args[1] == nil then
        togglePanel()
        return
    end
    local run = SUBS[args[1]]
    if not run or run(args[2], args[3]) == false then
        say('usage: /ipldebug [next|prev|tp <id>|entry|dump [id]|find <model> [radius]|pictures [family]]')
    end
end

---Resource stop: ends a running teleport (the player would stay frozen on a black screen) and closes the panel.
function Debug.stop()
    Debug.goBack()
    Debug.panel = false
    Debug.generation = Debug.generation + 1
end

-- /ipldebug is a server command (the ACE is checked there at each use); the answer comes back here
RegisterNetEvent('disdev-ipl:debug', function(allowed, args)
    Debug.command(type(args) == 'table' and args or {}, allowed == true)
end)
