-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Pictures of the in-game menu: textures of the game, loaded when the page asks for one and shown by the page through
-- https://nui-img/<dictionary>/<texture>. A few dictionaries stay loaded while the menu is open, none once it is closed.

DisDevIpl = DisDevIpl or {}
local Menu = DisDevIpl.ClientMenu or {}
DisDevIpl.ClientMenu = Menu

Menu.MAX_DICTS = 6 -- texture dictionaries kept loaded while the menu is open (more for a moment when all are pinned)
Menu.PIN_MS = 1500 -- a dictionary handed to the page stays loaded at least this long (the page decodes the image)
Menu.MAX_LOADING = 2 -- dictionaries loading at the same time
Menu.LOAD_SLOT_MS = 50 -- wait between two looks for a free loading slot

Menu.dicts = {} -- loaded dictionaries, least recently used first: { { name, used } }
Menu.failed = {} -- [ref] = true: the texture is missing in the game (cleared at each opening)
Menu.loading = 0 -- dictionaries being loaded now
Menu.trimPlanned = false

---Calls `fn(ref)` for every picture of one place of data/previews.json.
---@param p table
---@param fn fun(ref: string)
local function eachRef(p, fn)
    fn(p.main)
    for _, field in ipairs({ 'styles', 'tints', 'options' }) do
        for _, ref in pairs(p[field]) do
            fn(ref)
        end
    end
    for _, values in pairs(p.variants) do
        for _, ref in pairs(values) do
            fn(ref)
        end
    end
    for _, ref in ipairs(p.gallery) do
        fn(ref)
    end
    for _, list in pairs(p.styleGallery) do
        for _, ref in ipairs(list) do
            fn(ref)
        end
    end
end

---Set of every picture reference of data/previews.json (the only ones the page may ask for).
---@return table<string, boolean>
function Menu.knownRefs()
    if Menu.refs then
        return Menu.refs
    end
    local refs = {}
    for _, p in pairs(DisDevIpl.Pictures.load()) do
        eachRef(p, function(ref)
            refs[ref] = true
        end)
    end
    Menu.refs = refs
    return refs
end

local function findDict(name)
    for i, d in ipairs(Menu.dicts) do
        if d.name == name then
            return i
        end
    end
    return nil
end

---Releases the least recently used dictionaries beyond MAX_DICTS, but never one handed to the page less than
---PIN_MS ago: when all the extra ones are pinned, it looks again once the oldest pin is over (while open).
function Menu.trim()
    local now = GetGameTimer()
    while #Menu.dicts > Menu.MAX_DICTS do
        local oldest = Menu.dicts[1] -- least recently used first
        if now - oldest.used < Menu.PIN_MS then
            if not Menu.trimPlanned then
                Menu.trimPlanned = true
                SetTimeout(Menu.PIN_MS - (now - oldest.used), function()
                    Menu.trimPlanned = false
                    if Menu.isOpen then
                        Menu.trim()
                    end
                end)
            end
            return
        end
        DisDevIpl.Pictures.release(table.remove(Menu.dicts, 1).name)
    end
end

---Marks a dictionary as used now (handed to the page), then trims the list.
---@param name string
function Menu.useDict(name)
    local i = findDict(name)
    local d = i and table.remove(Menu.dicts, i) or { name = name }
    d.used = GetGameTimer()
    Menu.dicts[#Menu.dicts + 1] = d
    Menu.trim()
end

---Waits for a free loading slot (MAX_LOADING at once). False when the menu closed meanwhile.
---@return boolean
local function takeLoadingSlot()
    while Menu.loading >= Menu.MAX_LOADING do
        if not Menu.isOpen then
            return false
        end
        Wait(Menu.LOAD_SLOT_MS)
    end
    if not Menu.isOpen then
        return false
    end
    Menu.loading = Menu.loading + 1
    return true
end

---The panel shows other places: the dictionaries they do not use become the first ones released (pins still hold).
---@param ids string[] places shown now
function Menu.demote(ids)
    local pictures, keep = DisDevIpl.Pictures.load(), {}
    for _, id in ipairs(ids) do
        if pictures[id] then
            eachRef(pictures[id], function(ref)
                keep[DisDevIpl.Pictures.split(ref) or ''] = true
            end)
        end
    end
    local first, last = {}, {}
    for _, d in ipairs(Menu.dicts) do
        local list = keep[d.name] and last or first
        list[#list + 1] = d
    end
    for _, d in ipairs(last) do
        first[#first + 1] = d
    end
    Menu.dicts = first
end

---Releases every dictionary loaded for the menu.
function Menu.releaseAll()
    for _, d in ipairs(Menu.dicts) do
        DisDevIpl.Pictures.release(d.name)
    end
    Menu.dicts = {}
end

---Loads one picture for the page. Call from a thread (waits 2 s at most for the dictionary).
---@param ref any
---@return table answer { ok, url? }
function Menu.picture(ref)
    if type(ref) ~= 'string' or Menu.failed[ref] or not Menu.knownRefs()[ref] then
        return { ok = false }
    end
    local dict, texture = DisDevIpl.Pictures.split(ref)
    if not dict or not texture then
        return { ok = false }
    end
    local loaded = findDict(dict) ~= nil and HasStreamedTextureDictLoaded(dict)
    if not loaded then
        if not takeLoadingSlot() then
            return { ok = false }
        end
        loaded = DisDevIpl.Pictures.request(dict)
        Menu.loading = math.max(0, Menu.loading - 1)
    end
    if not Menu.isOpen then
        if not findDict(dict) then
            DisDevIpl.Pictures.release(dict) -- closed while loading
        end
        return { ok = false }
    end
    if not loaded then
        DisDevIpl.Pictures.release(dict) -- 2 s timeout: maybe a slow disk, the next opening tries again
        return { ok = false }
    end
    Menu.useDict(dict)
    if not DisDevIpl.Pictures.exists(DisDevIpl.Pictures.size(dict, texture)) then
        Menu.failed[ref] = true
        return { ok = false }
    end
    return { ok = true, url = ('https://nui-img/%s/%s'):format(dict, texture) }
end

---Adds what only this client knows to the detail of an interior: game pictures, custom MLO.
---@param interior table
function Menu.decorate(interior)
    if type(interior) ~= 'table' or type(interior.id) ~= 'string' then
        return
    end
    local p = DisDevIpl.Pictures.load()[interior.id]
    interior.picture = p and p.main or nil
    interior.pictures = p
            and {
                main = p.main,
                styles = p.styles,
                tints = p.tints,
                options = p.options,
                variants = p.variants,
                gallery = p.gallery,
                styleGallery = p.styleGallery,
            }
        or nil
    interior.mlo = DisDevIpl.Apply.conflicts[interior.id] == true
end

---Adds its picture to each row: summaries, or items holding a `summary`.
---@param rows any
function Menu.addPictures(rows)
    if type(rows) ~= 'table' then
        return
    end
    local pictures = DisDevIpl.Pictures.load()
    for _, row in ipairs(rows) do
        local summary = type(row) == 'table' and (row.summary or row) or nil
        if type(summary) == 'table' and type(summary.id) == 'string' then
            local p = pictures[summary.id]
            summary.picture = p and p.main or nil
        end
    end
end
