-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Client exports, local to the player. Declared when the file loads; calls made before the resource is
-- ready are kept and run as soon as it is.
--   Preview(id, choices) / EndPreview(id)  local preview, removed when the player leaves the interior
--   GetActive(id)                          effective choices on this client | nil, reason
--   IsReady(id) / OnReady(id, cb)          interior loaded and set; cb(interiorHandle), called once
--   GetInteriorAt(coords)                  catalogue id | nil
--   LoadIpl(name) / UnloadIpl(name)        any IPL of the game, with the build check when its build is known
--   ListInteriors(filter?) / GetInterior(id)  as on the server
-- Local event 'disdev-ipl:applied' (id, choices) after each application, to place your own objects.

DisDevIpl = DisDevIpl or {}
local ClientApi = DisDevIpl.ClientApi or {}
DisDevIpl.ClientApi = ClientApi

ClientApi.MAX_PREVIEWS = 32
ClientApi.extraIpls = ClientApi.extraIpls or {} -- [name] = true, loaded by LoadIpl

-- whenReady(fn, ...) runs now or is kept until the client is ready; ClientApi.flush is called by client/main.lua
local whenReady
whenReady, ClientApi.flush = DisDevIpl.Queue.new(function()
    return DisDevIpl.Client and DisDevIpl.Client.ready
end)

local function find(id)
    local entry = type(id) == 'string' and DisDevIpl.Catalogue.byId[id] or nil
    if not entry then
        return nil, 'unknown_interior'
    end
    return entry
end

local function isCallable(f)
    if type(f) == 'function' then
        return true
    end
    local mt = type(f) == 'table' and getmetatable(f) or nil
    return mt ~= nil and mt.__call ~= nil
end

local function refresh()
    DisDevIpl.Client.requestSync()
end

local function preview(id, choices)
    local entry, reason = find(id)
    if not entry then
        return false, reason
    end
    local okBuild, why, build = DisDevIpl.Build.check(entry)
    if not okBuild then
        return false, why, build
    end
    local ok, err, message = DisDevIpl.Choices.validate(entry, choices)
    if not ok then
        return false, err, message
    end
    local previews = DisDevIpl.Apply.previews
    if not previews[id] and DisDevIpl.Util.count(previews) >= ClientApi.MAX_PREVIEWS then
        return false, 'too_many_previews'
    end
    if previews[id] and DisDevIpl.Choices.same(previews[id], choices) then
        return true -- same preview: nothing to apply again
    end
    previews[id] = DisDevIpl.Util.copy(choices)
    refresh()
    return true
end

local function endPreview(id)
    if DisDevIpl.Apply.previews[id] == nil then
        return false, 'no_preview'
    end
    DisDevIpl.Apply.previews[id] = nil
    refresh()
    return true
end

local function onReady(id, cb)
    local entry, reason = find(id)
    if not entry then
        return false, reason
    end
    if not isCallable(cb) then
        return false, 'invalid_callback'
    end
    local W = DisDevIpl.Watcher
    local interior = W.ready[id]
    if interior and not W.dirty[id] then
        CreateThread(function()
            local ok, err = pcall(cb, interior)
            if not ok then
                DisDevIpl.Util.log('OnReady callback of "%s" failed: %s', id, tostring(err))
            end
        end)
        return true
    end
    W.callbacks[id] = W.callbacks[id] or {}
    if #W.callbacks[id] >= 64 then
        return false, 'too_many_callbacks'
    end
    table.insert(W.callbacks[id], cb)
    return true
end

function ClientApi.Preview(id, choices)
    return whenReady(preview, id, choices)
end

function ClientApi.EndPreview(id)
    return whenReady(endPreview, id)
end

function ClientApi.OnReady(id, cb)
    return whenReady(onReady, id, cb)
end

function ClientApi.GetActive(id)
    local entry, reason = find(id)
    if not entry then
        return nil, reason
    end
    if not DisDevIpl.Apply.isActive(entry) then
        return nil, 'not_active'
    end
    return DisDevIpl.Apply.effective(entry)
end

function ClientApi.IsReady(id)
    local W = DisDevIpl.Watcher
    return W.ready[id] ~= nil and not W.dirty[id]
end

---Catalogue id of the managed interior at these coordinates, or nil.
---@param coords vector3|table
function ClientApi.GetInteriorAt(coords)
    if type(coords) ~= 'vector3' and type(coords) ~= 'table' then
        return nil
    end
    local x, y, z = tonumber(coords.x), tonumber(coords.y), tonumber(coords.z)
    if not x or not y or not z then
        return nil
    end
    local interior = GetInteriorAtCoords(x, y, z)
    local best, bestDist
    for id, entry in pairs(DisDevIpl.Watcher.inside(x, y, z)) do
        if interior ~= 0 and DisDevIpl.Apply.handleOf(entry) == interior then
            return id
        end
        local c = entry.coords
        local d = (x - c.x) ^ 2 + (y - c.y) ^ 2 + (z - c.z) ^ 2
        if interior == 0 and (not bestDist or d < bestDist) and d <= 25.0 * 25.0 then
            best, bestDist = id, d
        end
    end
    return best
end

local function checkIplName(name)
    if type(name) ~= 'string' or name == '' or #name > 128 or name:find('[%c%s]') then
        return false, 'invalid_name'
    end
    local build = DisDevIpl.Catalogue.iplBuild[name]
    if build and build > DisDevIpl.Build.number then
        return false, 'needs_build', build
    end
    return true
end

function ClientApi.LoadIpl(name)
    local ok, reason, build = checkIplName(name)
    if not ok then
        return false, reason, build
    end
    RequestIpl(name)
    ClientApi.extraIpls[name] = true
    return true
end

function ClientApi.UnloadIpl(name)
    local ok, reason = checkIplName(name)
    if not ok and reason == 'invalid_name' then
        return false, reason
    end
    RemoveIpl(name)
    ClientApi.extraIpls[name] = nil
    return true
end

---Short description (same fields as the server, availability checked against this client's game).
local function summary(entry)
    local d = DisDevIpl.Describe.summary(entry, DisDevIpl.Apply.isPresent(entry), DisDevIpl.Build.check(entry))
    d.conflict = DisDevIpl.Apply.conflicts[entry.id] == true
    return d
end

function ClientApi.ListInteriors(filter)
    return DisDevIpl.Describe.list(filter, summary)
end

function ClientApi.GetInterior(id)
    local entry, reason = find(id)
    if not entry then
        return nil, reason
    end
    local d = DisDevIpl.Describe.addDetails(summary(entry), entry)
    d.choices = DisDevIpl.Apply.effective(entry)
    d.ready = ClientApi.IsReady(entry.id)
    return d
end

for _, name in ipairs({
    'Preview',
    'EndPreview',
    'GetActive',
    'IsReady',
    'OnReady',
    'GetInteriorAt',
    'LoadIpl',
    'UnloadIpl',
    'ListInteriors',
    'GetInterior',
}) do
    exports(name, ClientApi[name])
end
