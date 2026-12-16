-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Game pictures of the interiors (data/previews.json): names of texture dictionaries and textures that the property
-- websites of the game show. Nothing of the game is shipped: the textures are read from the player's own game.
-- A picture is only loaded when it is shown and released right after: zero cost while nothing is open.
--
-- Debug check (needs the debug tool, client/debug.lua):
--   /ipldebug pictures [family]  loads every picture (or the ones of one family), lists the missing ones in F8,
--                                then shows them one by one: arrow keys = previous / next, Backspace = close.

DisDevIpl = DisDevIpl or {}
local Pictures = DisDevIpl.Pictures or {}
DisDevIpl.Pictures = Pictures

Pictures.FILE = 'data/previews.json'
Pictures.REF_PATTERN = '^([A-Za-z0-9_]+)/([A-Za-z0-9_]+)$'
Pictures.LOAD_TIMEOUT_MS = 2000
Pictures.EMPTY_SIZE = 4 -- size the game answers for a texture it does not have (measured by /ipldebug pictures)
Pictures.KEY_PREV, Pictures.KEY_NEXT, Pictures.KEY_CLOSE = 174, 175, 194 -- arrow left, arrow right, Backspace
Pictures.byId = nil -- id -> { main, styles, tints, options, variants, gallery, styleGallery }, read once on first use
Pictures.viewer = nil -- open debug viewer: { items, index, dict, generation }
Pictures.generation = 0

---Splits "dict/texture".
---@param ref any
---@return string|nil dict, string|nil texture
function Pictures.split(ref)
    if type(ref) ~= 'string' then
        return nil, nil
    end
    return ref:match(Pictures.REF_PATTERN)
end

local function validMap(where, map)
    if type(map) ~= 'table' then
        return nil
    end
    local out = {}
    for key, ref in pairs(map) do
        if Pictures.split(ref) then
            out[tostring(key)] = ref
        else
            DisDevIpl.Util.log('%s: picture %s.%s ignored (expected dict/texture)', Pictures.FILE, where, tostring(key))
        end
    end
    return out
end

---Valid pictures of a gallery list, in order, without duplicates nor the main picture.
---@param where string
---@param list any
---@param main string
---@return string[]
local function validList(where, list, main)
    local out, seen = {}, { [main] = true }
    if type(list) ~= 'table' then
        return out
    end
    for i, ref in ipairs(list) do
        if not Pictures.split(ref) then
            DisDevIpl.Util.log('%s: picture %s[%d] ignored (expected dict/texture)', Pictures.FILE, where, i)
        elseif not seen[ref] then
            seen[ref] = true
            out[#out + 1] = ref
        end
    end
    return out
end

---Reads data/previews.json once. Unknown ids and malformed names are ignored with one console line each.
---@return table<string, table>
function Pictures.load()
    if Pictures.byId then
        return Pictures.byId
    end
    Pictures.byId = {}
    local raw = LoadResourceFile(GetCurrentResourceName(), Pictures.FILE)
    local ok, data = pcall(json.decode, raw or '')
    if not ok or type(data) ~= 'table' then
        DisDevIpl.Util.log('%s missing or invalid: no game picture', Pictures.FILE)
        return Pictures.byId
    end
    for id, p in pairs(data) do
        if not DisDevIpl.Catalogue.byId[id] then
            DisDevIpl.Util.log('%s: unknown interior "%s" ignored', Pictures.FILE, tostring(id))
        elseif type(p) == 'table' and Pictures.split(p.main) then
            local variants = {}
            for group, values in pairs(type(p.variants) == 'table' and p.variants or {}) do
                variants[group] = validMap(id .. '.variants.' .. group, values)
            end
            local styleGallery = {}
            for style, list in pairs(type(p.styleGallery) == 'table' and p.styleGallery or {}) do
                local refs = validList(id .. '.styleGallery.' .. tostring(style), list, p.main)
                if #refs > 0 then
                    styleGallery[tostring(style)] = refs
                end
            end
            Pictures.byId[id] = {
                main = p.main,
                styles = validMap(id .. '.styles', p.styles) or {},
                tints = validMap(id .. '.tints', p.tints) or {},
                options = validMap(id .. '.options', p.options) or {},
                variants = variants,
                gallery = validList(id .. '.gallery', p.gallery, p.main),
                styleGallery = styleGallery,
            }
        else
            DisDevIpl.Util.log('%s: "%s" ignored (no valid main picture)', Pictures.FILE, tostring(id))
        end
    end
    return Pictures.byId
end

---Every picture of one interior, main first: { { key = 'main' | 'style rich' | ..., ref = 'dict/texture' } }.
---@param id string
---@return table[]
function Pictures.listOf(id)
    local p = Pictures.load()[id]
    if not p then
        return {}
    end
    local out = { { key = 'main', ref = p.main } }
    local function add(kind, map)
        for _, key in ipairs(DisDevIpl.Util.sortedKeys(map)) do
            out[#out + 1] = { key = kind .. ' ' .. key, ref = map[key] }
        end
    end
    add('style', p.styles)
    add('tint', p.tints)
    add('option', p.options)
    for _, group in ipairs(DisDevIpl.Util.sortedKeys(p.variants)) do
        add(group, p.variants[group])
    end
    for i, ref in ipairs(p.gallery) do
        out[#out + 1] = { key = 'gallery ' .. i, ref = ref }
    end
    for _, style in ipairs(DisDevIpl.Util.sortedKeys(p.styleGallery)) do
        for i, ref in ipairs(p.styleGallery[style]) do
            out[#out + 1] = { key = 'gallery ' .. style .. ' ' .. i, ref = ref }
        end
    end
    return out
end

---Requests a dictionary and waits until it is loaded (2 s at most). Call from a thread.
---@param dict string
---@return boolean loaded
function Pictures.request(dict)
    RequestStreamedTextureDict(dict, false)
    local deadline = GetGameTimer() + Pictures.LOAD_TIMEOUT_MS
    while not HasStreamedTextureDictLoaded(dict) do
        if GetGameTimer() >= deadline then
            return false
        end
        Wait(10) -- short wait for one dictionary, 2 s at most
    end
    return true
end

---Releases a dictionary requested by Pictures.request.
---@param dict string|nil
function Pictures.release(dict)
    if dict then
        SetStreamedTextureDictAsNoLongerNeeded(dict)
    end
end

---Size of a texture of a loaded dictionary (0, 0 when the game does not answer).
---@param dict string
---@param texture string
---@return number width, number height
function Pictures.size(dict, texture)
    local res = GetTextureResolution(dict, texture)
    if type(res) ~= 'vector3' then
        return 0, 0
    end
    return res.x, res.y
end

---Does the texture exist (bigger than the empty texture the game answers for a missing one)?
---@param w number
---@param h number
---@return boolean
function Pictures.exists(w, h)
    return w > Pictures.EMPTY_SIZE and h > Pictures.EMPTY_SIZE
end

---Pictures of the catalogue, in catalogue order, for one family (or all).
---@param family string|nil
---@return table[] items { id, key, ref, dict, texture }
function Pictures.collect(family)
    local items = {}
    for _, entry in ipairs(DisDevIpl.Catalogue.list) do
        if family == nil or entry.family == family then
            for _, pic in ipairs(Pictures.listOf(entry.id)) do
                local dict, texture = Pictures.split(pic.ref)
                if dict and texture then
                    items[#items + 1] = { id = entry.id, key = pic.key, ref = pic.ref, dict = dict, texture = texture }
                end
            end
        end
    end
    return items
end

---Loads every dictionary once, measures every texture, releases the dictionary, prints the failures and the total.
---Also measures a texture that cannot exist, to show what the game answers for a missing texture.
---@param items table[]
function Pictures.check(items)
    local byDict, order = {}, {}
    for _, item in ipairs(items) do
        local dict = item.dict
        if not byDict[dict] then
            byDict[dict] = {}
            order[#order + 1] = dict
        end
        local list = byDict[dict]
        list[#list + 1] = item
    end
    local okCount, badDicts, probed = 0, 0, false
    for _, dict in ipairs(order) do
        local loaded = Pictures.request(dict)
        if not loaded then
            badDicts = badDicts + 1
            DisDevIpl.Util.log('pictures: dictionary %s not streamed in time (%d pictures)', dict, #byDict[dict])
        end
        for _, item in ipairs(byDict[dict]) do
            item.w, item.h = 0, 0
            if loaded then
                item.w, item.h = Pictures.size(dict, item.texture)
            end
            item.ok = Pictures.exists(item.w, item.h)
            if item.ok then
                okCount = okCount + 1
            elseif loaded then
                DisDevIpl.Util.log(
                    'pictures: missing %s (%s %s) - size %dx%d',
                    item.ref,
                    item.id,
                    item.key,
                    item.w,
                    item.h
                )
            end
        end
        if loaded and not probed then
            probed = true
            local w, h = Pictures.size(dict, 'disdev_no_such_texture')
            DisDevIpl.Util.log(
                'pictures: a missing texture measures %dx%d (empty size used: %d)',
                w,
                h,
                Pictures.EMPTY_SIZE
            )
        end
        Pictures.release(dict)
    end
    DisDevIpl.Util.log('pictures: %d/%d found, %d/%d dictionaries not streamed', okCount, #items, badDicts, #order)
end

local function drawText(text, x, y, scale, centre)
    SetTextFont(0)
    SetTextScale(scale, scale)
    SetTextColour(255, 255, 255, 235)
    SetTextOutline()
    SetTextCentre(centre == true)
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(x, y)
end

---Shows the picture `index` of the open viewer: requests its dictionary, releases the previous one.
---@param v table
---@param index integer
local function showPicture(v, index)
    v.index = ((index - 1) % #v.items) + 1
    local dict = v.items[v.index].dict
    if dict ~= v.dict then
        Pictures.release(v.dict)
        v.dict = dict
        v.loaded = Pictures.request(dict)
    end
end

local function drawViewer(v)
    local item = v.items[v.index]
    DrawRect(0.5, 0.5, 1.0, 1.0, 0, 0, 0, 200)
    if v.loaded and item.ok then
        local sw, sh = GetActiveScreenResolution()
        local height = 0.62
        local width = height * (item.w / item.h) * (sh / sw)
        if width > 0.9 then
            height = height * 0.9 / width
            width = 0.9
        end
        DrawSprite(item.dict, item.texture, 0.5, 0.45, width, height, 0.0, 255, 255, 255, 255)
    else
        drawText('MISSING', 0.5, 0.42, 0.9, true)
    end
    drawText(('%d/%d  %s  (%s)'):format(v.index, #v.items, item.id, item.key), 0.5, 0.80, 0.42, true)
    drawText(
        ('%s  %dx%d  %s'):format(item.ref, item.w or 0, item.h or 0, item.ok and 'OK' or 'MISSING'),
        0.5,
        0.84,
        0.36,
        true
    )
    drawText('Arrows: previous / next    Backspace: close', 0.5, 0.89, 0.32, true)
end

local function viewerThread(v)
    showPicture(v, 1)
    while Pictures.viewer == v and v.generation == Pictures.generation do
        DisableControlAction(0, Pictures.KEY_PREV, true)
        DisableControlAction(0, Pictures.KEY_NEXT, true)
        DisableControlAction(0, Pictures.KEY_CLOSE, true)
        DisableControlAction(0, 200, true) -- Esc would open the pause menu over the viewer
        if IsDisabledControlJustPressed(0, Pictures.KEY_CLOSE) then
            Pictures.close()
            break
        elseif IsDisabledControlJustPressed(0, Pictures.KEY_NEXT) then
            showPicture(v, v.index + 1)
        elseif IsDisabledControlJustPressed(0, Pictures.KEY_PREV) then
            showPicture(v, v.index - 1)
        end
        drawViewer(v)
        Wait(0) -- frame: the viewer is drawn only while it is open (debug tool)
    end
end

---Closes the debug viewer and releases its dictionary.
function Pictures.close()
    local v = Pictures.viewer
    Pictures.viewer = nil
    Pictures.generation = Pictures.generation + 1
    if v then
        Pictures.release(v.dict)
        v.dict = nil
    end
end

---/ipldebug pictures [family]: checks every picture, then opens the viewer. Typed again: closes it.
---@param family string|nil
function Pictures.debug(family)
    if Pictures.viewer then
        Pictures.close()
        return
    end
    local items = Pictures.collect(family)
    if #items == 0 then
        DisDevIpl.Util.log('pictures: none for %s', family and ('family "' .. family .. '"') or 'the catalogue')
        return
    end
    Pictures.generation = Pictures.generation + 1
    local v = { items = items, index = 1, generation = Pictures.generation }
    Pictures.viewer = v
    CreateThread(function()
        DisDevIpl.Util.log('pictures: checking %d pictures...', #items)
        Pictures.check(items)
        if Pictures.viewer == v then
            viewerThread(v)
        end
    end)
end

AddEventHandler('onResourceStop', function(name)
    if name == GetCurrentResourceName() then
        Pictures.close()
    end
end)
