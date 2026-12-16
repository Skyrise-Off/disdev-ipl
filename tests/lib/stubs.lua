-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Fakes of the FiveM natives used by the resource, and a loader that runs the real files in the order of the real
-- fxmanifest.lua (server side or client side), with a fake world (IPLs, interiors, KVP, state bags).

local Stubs = {}

local root = (arg and arg[0] or ''):match('^(.*)[/\\]tests[/\\]') or '.'
Stubs.root = root
Stubs.resource = root .. '/disdev-ipl'
local Json = dofile(root .. '/tests/lib/json.lua')
Stubs.Json = Json

---joaat as the game computes it, returned signed like GetHashKey in FiveM.
function Stubs.joaat(s)
    s = s:lower()
    local h = 0
    for i = 1, #s do
        h = (h + s:byte(i)) & 0xFFFFFFFF
        h = (h + (h << 10)) & 0xFFFFFFFF
        h = h ~ (h >> 6)
    end
    h = (h + (h << 3)) & 0xFFFFFFFF
    h = h ~ (h >> 11)
    h = (h + (h << 15)) & 0xFFFFFFFF
    if h >= 0x80000000 then
        h = h - 0x100000000
    end
    return h
end

local function readFile(path)
    local f = io.open(path, 'rb')
    if not f then
        return nil
    end
    local s = f:read('a')
    f:close()
    return s
end
Stubs.readFile = readFile

---Files of a block of the real fxmanifest (shared_scripts, server_scripts, client_scripts).
function Stubs.manifestFiles(block)
    local text = readFile(Stubs.resource .. '/fxmanifest.lua')
    local body = text:match(block .. '%s*%(?%s*(%b{})')
    local files = {}
    for name in body:gmatch("'([^']+)'") do
        files[#files + 1] = name
    end
    return files
end

-- Every global the resource may set or the fakes define, cleared before each environment.
local GLOBALS = {
    'DisDevIpl',
    'Config',
    'GlobalState',
    'LocalPlayer',
    'json',
    'exports',
    'source',
}

---Builds a fresh environment. `side` = 'server' | 'client'. Options:
---  build (game build), enhanced (bool), files (data files: { [path] = text } or nil = disk), kvp (table to reuse),
---  config (function(Config) changing the factory config before the start)
function Stubs.env(side, opts)
    opts = opts or {}
    for _, g in ipairs(GLOBALS) do
        _G[g] = nil
    end
    local w = {
        side = side,
        logs = {},
        exports = {},
        commands = {},
        events = {},
        netEvents = {},
        clientEvents = {},
        threads = {},
        timers = {},
        aces = opts.aces or {},
        kvp = opts.kvp or {},
        players = { [1] = 'Alice', [2] = 'Bob' },
        playerState = {},
        ipls = {},
        requested = {},
        removed = {},
        interiors = {},
        refreshes = 0,
        bagHandlers = {},
        time = 0,
        pos = { x = 0.0, y = 0.0, z = 0.0 },
        resources = opts.resources or {},
        convars = opts.convars or {},
        islands = {},
    }
    Stubs.w = w

    _G.json = { encode = Json.encode, decode = Json.decode }
    _G.print = function(...)
        local parts = {}
        for i = 1, select('#', ...) do
            parts[#parts + 1] = tostring(select(i, ...))
        end
        w.logs[#w.logs + 1] = table.concat(parts, ' ')
    end
    _G.IsDuplicityVersion = function()
        return side == 'server'
    end
    _G.GetHashKey = Stubs.joaat
    _G.GetConvarInt = function(name, def)
        if name == 'sv_enforceGameBuild' then
            return opts.build or 0
        end
        return tonumber(w.convars[name]) or def
    end
    _G.GetConvar = function(name, def)
        return w.convars[name] or def
    end
    _G.GetGameBuildNumber = function()
        return side == 'server' and 0 or (opts.build or 3889)
    end
    _G.IsModelInCdimage = function(hash)
        return opts.enhanced == true and hash == Stubs.joaat('s95')
    end
    _G.GetCurrentResourceName = function()
        return 'disdev-ipl'
    end
    _G.LoadResourceFile = function(_, path)
        if opts.files then
            return opts.files[path]
        end
        return readFile(Stubs.resource .. '/' .. path)
    end
    _G.GetResourceState = function(name)
        return w.resources[name] or 'missing'
    end
    _G.exports = function(name, fn)
        w.exports[name] = fn
    end
    _G.RegisterCommand = function(name, fn, restricted)
        w.commands[name] = { fn = fn, restricted = restricted }
    end
    _G.AddEventHandler = function(name, fn)
        w.events[name] = w.events[name] or {}
        table.insert(w.events[name], fn)
    end
    _G.RegisterNetEvent = function(name, fn)
        w.netEvents[name] = fn
    end
    _G.TriggerEvent = function(name, ...)
        w.clientEvents[#w.clientEvents + 1] = { name = name, args = { ... } }
    end
    _G.TriggerClientEvent = function(name, target, ...)
        w.clientEvents[#w.clientEvents + 1] = { name = name, target = target, args = { ... } }
    end
    _G.TriggerLatentClientEvent = function(name, target, bps, ...)
        w.clientEvents[#w.clientEvents + 1] = { name = name, target = target, bps = bps, latent = true, args = { ... } }
    end
    -- NUI and texture dictionaries (client/menu.lua)
    w.nuiMessages, w.nuiCallbacks, w.serverEvents, w.focus = {}, {}, {}, nil
    w.dicts, w.dictRequests, w.textures, w.language = {}, {}, {}, opts.language or 0
    _G.TriggerServerEvent = function(name, ...)
        w.serverEvents[#w.serverEvents + 1] = { name = name, args = { ... } }
    end
    _G.SendNUIMessage = function(msg)
        w.nuiMessages[#w.nuiMessages + 1] = msg
    end
    _G.RegisterNUICallback = function(name, fn)
        w.nuiCallbacks[name] = fn
    end
    _G.SetNuiFocus = function(focus, cursor)
        w.focus = focus and cursor
        w.focusCalls = (w.focusCalls or 0) + 1
    end
    _G.SetNuiFocusKeepInput = function(keep)
        w.keepInput = keep
        w.keepCalls = (w.keepCalls or 0) + 1
    end
    -- controls disabled this frame: [control] = true (cleared by the test)
    w.disabledControls = {}
    _G.DisableControlAction = function(pad, control, disable)
        w.disabledControls[control] = disable and pad == 0 or nil
    end
    _G.GetCurrentLanguage = function()
        return w.language
    end
    -- key of the panel (client/menu.lua): w.keyLabel = what the game answers ("t_F3"), w.paused = pause menu
    w.keyMappings, w.keyLabel, w.paused = {}, 't_F3', false
    _G.RegisterKeyMapping = function(command, description, mapper, key)
        w.keyMappings[command] = { description = description, mapper = mapper, key = key }
    end
    _G.GetControlInstructionalButton = function(pad, control)
        w.lastControl = control
        return w.keyLabel
    end
    _G.IsPauseMenuActive = function()
        return w.paused
    end
    _G.RequestStreamedTextureDict = function(dict)
        w.dictRequests[#w.dictRequests + 1] = dict
        if w.textures[dict] then
            w.dicts[dict] = true
        end
    end
    _G.HasStreamedTextureDictLoaded = function(dict)
        return w.dicts[dict] == true
    end
    _G.SetStreamedTextureDictAsNoLongerNeeded = function(dict)
        w.dicts[dict] = nil
    end
    _G.GetTextureResolution = function(dict, texture)
        local size = w.dicts[dict] and w.textures[dict] and w.textures[dict][texture]
        local v = size and { x = size, y = size } or { x = 4, y = 4 }
        return setmetatable(v, { __name = 'vector3' })
    end
    _G.CreateThread = function(fn)
        w.threads[#w.threads + 1] = fn
    end
    _G.Wait = function(ms)
        w.time = w.time + (ms or 0)
    end
    _G.GetGameTimer = function()
        return w.time
    end
    _G.SetTimeout = function(ms, fn)
        w.timers[#w.timers + 1] = { at = w.time + (ms or 0), fn = fn }
    end
    _G.vector3 = function(x, y, z)
        return { x = x, y = y, z = z }
    end
    _G.vector4 = function(x, y, z, h)
        return { x = x, y = y, z = z, w = h }
    end

    -- KVP
    _G.SetResourceKvp = function(k, v)
        w.kvp[k] = v
    end
    _G.GetResourceKvpString = function(k)
        return w.kvp[k]
    end
    _G.DeleteResourceKvp = function(k)
        w.kvp[k] = nil
    end
    local finds = {}
    _G.StartFindKvp = function(prefix)
        local keys = {}
        for k in pairs(w.kvp) do
            if k:sub(1, #prefix) == prefix then
                keys[#keys + 1] = k
            end
        end
        if #keys == 0 then
            return -1
        end
        table.sort(keys)
        finds[#finds + 1] = { keys = keys, i = 0 }
        return #finds
    end
    _G.FindKvp = function(h)
        local f = finds[h]
        f.i = f.i + 1
        return f.keys[f.i]
    end
    _G.EndFindKvp = function(h)
        finds[h] = nil
    end

    -- State bags
    -- GlobalState as the clients see it: reading it first runs the planned writes (grouped publications)
    local globalValues = {}
    _G.GlobalState = setmetatable({}, {
        __index = function(_, k)
            Stubs.flushTimers()
            return globalValues[k]
        end,
        __newindex = function(_, k, v)
            globalValues[k] = v
        end,
    })
    _G.GetPlayerName = function(src)
        return w.players[src]
    end
    _G.GetPlayers = function()
        local out = {}
        for src in pairs(w.players) do
            out[#out + 1] = tostring(src)
        end
        return out
    end
    _G.IsPlayerAceAllowed = function(src, ace)
        local a = w.aces[tonumber(src)]
        if type(a) == 'table' then
            return a[ace] and 1 or false
        end
        return a == ace and 1 or false -- like the game: 1, not true
    end
    _G.Player = function(src)
        return {
            state = {
                set = function(_, key, value, replicated)
                    w.playerState[src] = w.playerState[src] or {}
                    w.playerState[src][key] = { value = value, replicated = replicated }
                end,
            },
        }
    end
    _G.LocalPlayer = { state = {} }
    _G.AddStateBagChangeHandler = function(key, bag, fn)
        w.bagHandlers[#w.bagHandlers + 1] = { key = key, bag = bag, fn = fn }
        return #w.bagHandlers
    end
    _G.GetPlayerServerId = function()
        return 1
    end
    _G.PlayerId = function()
        return 0
    end

    -- World (client)
    _G.RequestIpl = function(name)
        w.ipls[name] = true
        w.requested[#w.requested + 1] = name
    end
    _G.RemoveIpl = function(name)
        w.ipls[name] = nil
        w.removed[#w.removed + 1] = name
    end
    _G.IsIplActive = function(name)
        return w.ipls[name] == true
    end
    _G.SetIslandEnabled = function(name, on)
        w.islands[name] = on
    end
    _G.SetMinimapInPrologue = function(on)
        w.prologue = on
    end
    _G.PlayerPedId = function()
        return 1
    end
    -- render targets: w.rt = { [name] = render id } registered, w.rtLog = calls in order
    w.rt, w.rtLinked, w.rtLog, w.rtNext = {}, {}, {}, 0
    _G.IsNamedRendertargetRegistered = function(name)
        return w.rt[name] ~= nil
    end
    _G.RegisterNamedRendertarget = function(name)
        w.rtNext = w.rtNext + 1
        w.rt[name] = w.rtNext
        w.rtLog[#w.rtLog + 1] = 'register ' .. name
        return true
    end
    _G.ReleaseNamedRendertarget = function(name)
        w.rt[name] = nil
        w.rtLog[#w.rtLog + 1] = 'release ' .. name
        return true
    end
    _G.IsNamedRendertargetLinked = function(hash)
        return w.rtLinked[hash] == true
    end
    _G.LinkNamedRendertarget = function(hash)
        w.rtLinked[hash] = true
    end
    _G.GetNamedRendertargetRenderId = function(name)
        return w.rt[name] or 0
    end
    _G.GetInteriorFromEntity = function()
        return w.playerInterior or 0
    end
    _G.GetEntityCoords = function()
        return w.pos
    end
    _G.GetInteriorAtCoords = function(x, y, z)
        for handle, it in pairs(w.interiors) do
            local dx, dy, dz = x - it.x, y - it.y, z - it.z
            if dx * dx + dy * dy + dz * dz < 900 then
                return handle
            end
        end
        return 0
    end
    _G.GetInteriorAtCoordsWithType = function(x, y, z, typeName)
        local want = Stubs.joaat(typeName) & 0xFFFFFFFF
        for handle, it in pairs(w.interiors) do
            local dx, dy, dz = x - it.x, y - it.y, z - it.z
            if dx * dx + dy * dy + dz * dz < 900 and ((it.hash or 0) & 0xFFFFFFFF) == want then
                return handle
            end
        end
        return 0
    end
    _G.IsValidInterior = function(h)
        return w.interiors[h] ~= nil
    end
    _G.IsInteriorReady = function(h)
        return w.interiors[h] ~= nil and w.interiors[h].ready
    end
    -- an interior added with ready = false and needsPin = true gets ready once pinned (the arcade)
    _G.PinInteriorInMemory = function(h)
        local it = w.interiors[h]
        it.pins = (it.pins or 0) + 1
        if it.needsPin then
            it.ready = true
        end
    end
    _G.UnpinInterior = function(h)
        local it = w.interiors[h]
        it.unpins = (it.unpins or 0) + 1
    end
    _G.GetInteriorLocationAndNamehash = function(h)
        local it = w.interiors[h]
        return { x = it.x, y = it.y, z = it.z }, it.hash
    end
    _G.IsInteriorEntitySetActive = function(h, set)
        return w.interiors[h].sets[set] == true
    end
    _G.ActivateInteriorEntitySet = function(h, set)
        w.interiors[h].sets[set] = true
        w.interiors[h].ops = (w.interiors[h].ops or 0) + 1
    end
    _G.DeactivateInteriorEntitySet = function(h, set)
        w.interiors[h].sets[set] = nil
        w.interiors[h].ops = (w.interiors[h].ops or 0) + 1
    end
    _G.SetInteriorEntitySetColor = function(h, set, tint)
        w.interiors[h].tints[set] = tint
    end
    _G.GetInteriorRoomIndexByHash = function(h, hash)
        return w.interiors[h].rooms[hash] or -1
    end
    _G.GetInteriorRoomTimecycle = function(h, index)
        return w.interiors[h].timecycles[index] or 0
    end
    _G.SetInteriorRoomTimecycle = function(h, index, hash)
        w.interiors[h].timecycles[index] = hash
    end
    _G.CreateModelHide = function(x, y, z, r, model)
        w.hides = w.hides or {}
        w.hides[model] = { x = x, y = y, z = z, r = r }
    end
    _G.RemoveModelHide = function(_, _, _, _, model)
        if w.hides then
            w.hides[model] = nil
        end
    end
    _G.EnableExteriorCullModelThisFrame = function() end
    _G.DisableOcclusionThisFrame = function() end
    _G.IsModelValid = function()
        return true
    end
    _G.RequestModel = function() end
    _G.HasModelLoaded = function()
        return true
    end
    _G.SetModelAsNoLongerNeeded = function() end
    _G.CreateObjectNoOffset = function(model, x, y, z)
        w.objects = (w.objects or 0) + 1
        w.created = (w.created or 0) + 1
        local handle = 1000 + w.created
        w.live = w.live or {}
        w.live[handle] = { model = model, x = x, y = y, z = z }
        return handle
    end
    _G.FreezeEntityPosition = function() end
    _G.SetEntityRotation = function(e, pitch, roll, yaw)
        w.rotations = w.rotations or {}
        w.rotations[e] = yaw
        w.pitches = w.pitches or {}
        w.pitches[e] = pitch
    end
    _G.SetObjectTextureVariation = function(e, tint)
        w.tints = w.tints or {}
        w.tints[e] = tint
    end
    _G.ForceRoomForEntity = function(e, interior, room)
        w.forcedRooms = w.forcedRooms or {}
        w.forcedRooms[e] = { interior = interior, room = room }
    end
    _G.DoesEntityExist = function(e)
        return e ~= nil and e > 0
    end
    _G.DeleteEntity = function(e)
        w.objects = (w.objects or 0) - 1
        if w.live then
            w.live[e] = nil
        end
    end
    _G.RefreshInterior = function()
        w.refreshes = w.refreshes + 1
    end

    -- Load the real files in the manifest order
    local blocks = { 'shared_scripts', side == 'server' and 'server_scripts' or 'client_scripts' }
    for _, block in ipairs(blocks) do
        for _, file in ipairs(Stubs.manifestFiles(block)) do
            if file == 'config.lua' and opts.config then
                dofile(Stubs.resource .. '/' .. file)
                opts.config(_G.Config)
            else
                dofile(Stubs.resource .. '/' .. file)
            end
        end
    end
    return w
end

---Data files for LoadResourceFile from the sample fixture (tests/fixtures/sample.json as data/index.json + one file).
function Stubs.sampleFiles()
    return {
        ['data/index.json'] = '{ "files": ["sample.json"] }',
        ['data/sample.json'] = readFile(root .. '/tests/fixtures/sample.json'),
    }
end

---Adds a fake interior to the client world.
function Stubs.addInterior(handle, x, y, z, archetype, rooms)
    local r = {}
    for name, index in pairs(rooms or {}) do
        r[Stubs.joaat(name)] = index
    end
    Stubs.w.interiors[handle] = {
        x = x,
        y = y,
        z = z,
        hash = archetype and Stubs.joaat(archetype) or 0,
        ready = true,
        sets = {},
        tints = {},
        rooms = r,
        timecycles = {},
    }
    return Stubs.w.interiors[handle]
end

---Runs the threads created so far (each once, as the start does).
function Stubs.runThreads()
    local threads = Stubs.w.threads
    Stubs.w.threads = {}
    for _, fn in ipairs(threads) do
        fn()
    end
end

---Runs every planned SetTimeout, in time order, the fake clock moving forward (new timers included).
function Stubs.flushTimers()
    local w = Stubs.w
    for _ = 1, 1000 do
        if #w.timers == 0 then
            return
        end
        table.sort(w.timers, function(a, b)
            return a.at < b.at
        end)
        local t = table.remove(w.timers, 1)
        if t.at > w.time then
            w.time = t.at
        end
        t.fn()
    end
    error('timers never end')
end

---Fires a state bag change on the fake client, then runs what it planned (one grouped sync).
function Stubs.bagChange(key, value)
    for _, h in ipairs(Stubs.w.bagHandlers) do
        if h.key == key then
            h.fn('x', key, value, 0, true)
        end
    end
    Stubs.flushTimers()
end

---True when a console line contains `text`.
function Stubs.logged(text)
    for _, l in ipairs(Stubs.w.logs) do
        if l:find(text, 1, true) then
            return true
        end
    end
    return false
end

return Stubs
