-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Catalogue of the interiors: reads data/*.json, checks every entry (shared/entry.lua), builds the indexes.
-- The same JSON files are read by the resource, the offline tests and the site generator.
--
-- Files: data/index.json lists the files to read ({ "files": ["basegame.json", ...] } or a plain list). Without it,
-- one file per DLC pack is looked for (data/<pack>.json, see Catalogue.PACK_FILES), missing files are skipped.
-- A file holds a list of interiors, or { "interiors": [...], "signage": { id = definition }, "ipls": { name = build } }.

DisDevIpl = DisDevIpl or {}
local Catalogue = DisDevIpl.Catalogue or {}
DisDevIpl.Catalogue = Catalogue

Catalogue.PACK_FILES = {
    'basegame',
    'world',
    'patchday',
    'patchday1ng',
    'patchday2ng',
    'patchday3ng',
    'patchday27ng',
    'mpbusiness',
    'mpbusiness2',
    'mphipster',
    'mpheist',
    'mplowrider',
    'mplowrider2',
    'mpapartment',
    'mpexecutive',
    'mpstunt',
    'mpbiker',
    'mpimportexport',
    'mpgunrunning',
    'mpsmuggler',
    'mpchristmas2017',
    'mpbattle',
    'mpchristmas2018',
    'mpvinewood',
    'mpheist3',
    'mpsum',
    'mpheist4',
    'mptuner',
    'mpsecurity',
    'mpsum2',
    'mpchristmas3',
    'mp2023_01',
    'mp2023_02',
    'mp2024_01',
    'mp2024_02',
    'mp2025_01',
    'mp2025_02',
    'mp2026_01',
    'mpg9ec',
    'mp2023_01_g9ec',
    'mp2023_02_g9ec',
    'mp2024_01_g9ec',
    'northyankton',
    'cayoperico',
}

-- Signs known by the code; a data file may add or replace definitions in its "signage" block.
-- Format: client/signage.lua and docs/catalogue-format.md. Values read in the game script am_mp_property_int
-- (functions that set and draw ORGANISATION_NAME and CLUBHOUSE_NAME); colour and font are player stats in GTA
-- Online, 0 here.
Catalogue.SIGNAGE = {
    -- CEO offices (all four): text, style that follows the office decor (01a..03c), colour, font
    organisation_name = {
        renderTarget = 'prop_ex_office_text',
        model = 'ex_prop_ex_office_text',
        scaleform = 'ORGANISATION_NAME',
        method = 'SET_ORGANISATION_NAME',
        params = { '$text', '$style', 0, 0 },
        styleParam = {
            warm = 3,
            classical = 4,
            vintage = 5,
            contrast = 2,
            rich = 0,
            cool = 1,
            ice = 6,
            conservative = 7,
            polished = 8,
        },
        rect = { 0.196, 0.245, 0.46, 0.66 },
        gfxAlign = { 73, 73 },
        largeRt = true,
    },
    -- MC clubhouses (both): blackboard; text, colour, font
    biker_club_name = {
        renderTarget = 'clubname_blackboard_01a',
        model = 'bkr_prop_clubhouse_blackboard_01a',
        scaleform = 'CLUBHOUSE_NAME',
        method = 'SET_CLUBHOUSE_NAME',
        params = { '$text', 0, 0 },
        rect = { 0.0975, 0.105, 0.235, 0.35 },
        largeRt = true,
    },
}

Catalogue.list = Catalogue.list or {}
Catalogue.byId = Catalogue.byId or {}
Catalogue.signage = Catalogue.signage or {}
Catalogue.gameArchetypes = Catalogue.gameArchetypes or {}
Catalogue.iplBuild = Catalogue.iplBuild or {}
Catalogue.errors = Catalogue.errors or {}
Catalogue.shared = Catalogue.shared or {} -- [id] = { id, ... }: places that use an IPL of this one too
Catalogue.parts = Catalogue.parts or {} -- [id] = { id, ... }: places that come with this one (partOf)

-- Loading at start is cut in slices with a Wait(0) between them, so that no server tick and no client frame carries
-- it all (it took 150-210 ms in one server tick with 270 places). One unit = one place (about 0.1 ms).
-- Server: about 3 ms per tick (no frame to keep); client: about 0.5 ms per frame.
Catalogue.SLICE_UNITS = IsDuplicityVersion() and 30 or 5 -- units of work between two Wait(0)
Catalogue.YACHT_UNITS = 5 -- a yacht builds about 140 objects (about 0.5 ms)
Catalogue.FILE_UNITS = 10 -- reading and decoding one data file (1 ms on average, 3 ms for the largest)

---Counter of the work done; `step(n)` waits one tick once a slice is full. Without `sliced`, never waits (tests,
---a call outside a thread).
---@param sliced boolean|nil
---@return fun(n: number)
local function slicer(sliced)
    local units = 0
    return function(n)
        if not sliced then
            return
        end
        units = units + n
        if units >= Catalogue.SLICE_UNITS then
            units = 0
            Wait(0) -- slice: catalogue loading at start only (about 30 ticks on the server, 120 frames on a client)
        end
    end
end

---Signs, IPL builds and list of places of one decoded data file.
---@param data any
---@return any interiors list of raw entries (anything else = bad file)
---@return table signage
---@return table ipls
local function partsOf(data)
    if type(data) ~= 'table' or data.interiors == nil then
        return data, {}, {}
    end
    local signage = type(data.signage) == 'table' and data.signage or {}
    local ipls = type(data.ipls) == 'table' and data.ipls or {}
    return data.interiors, signage, ipls
end

---Adds the places of one data file to the catalogue being built. A bad entry is left out with an error line.
---@param new table { list, byId, signage, iplBuild, errors, gameArchetypes }
---@param file { name: string, data: any }
---@param step fun(n: number)
local function addFile(new, file, step)
    local interiors, signage, ipls = partsOf(file.data)
    for name, def in pairs(signage) do
        new.signage[name] = def
    end
    for name, build in pairs(ipls) do
        if type(name) == 'string' and math.type(build) == 'integer' then
            new.iplBuild[name] = build
        end
    end
    if type(interiors) ~= 'table' then
        new.errors[#new.errors + 1] = ('%s: not a list of interiors'):format(file.name)
        return
    end
    for i, raw in ipairs(interiors) do
        local ok, res = pcall(DisDevIpl.Entry.read, raw)
        if not ok then
            local label = type(raw) == 'table' and type(raw.id) == 'string' and raw.id or ('#' .. i)
            new.errors[#new.errors + 1] = ('%s: %s: %s'):format(file.name, label, tostring(res))
        elseif new.byId[res.id] then
            new.errors[#new.errors + 1] = ('%s: %s: duplicate id'):format(file.name, res.id)
        else
            res.file = file.name
            new.byId[res.id] = res
            new.list[#new.list + 1] = res
        end
        local isYacht = type(raw) == 'table' and DisDevIpl.Parse.optional(raw.yacht)
        step(isYacht and Catalogue.YACHT_UNITS or 1)
    end
end

---Fills what an entry takes from the rest of the catalogue: the exclusive places that exist, its archetype hashes,
---the build of its IPLs.
local function link(new, entry)
    local kept = {}
    for _, other in ipairs(entry.exclusiveWith) do
        if new.byId[other] and other ~= entry.id then
            kept[#kept + 1] = other
        else
            new.errors[#new.errors + 1] = ('%s: exclusiveWith "%s" unknown'):format(entry.id, other)
        end
    end
    entry.exclusiveWith = kept
    if entry.partOf and (not new.byId[entry.partOf] or entry.partOf == entry.id) then
        new.errors[#new.errors + 1] = ('%s: partOf "%s" unknown'):format(entry.id, entry.partOf)
        entry.partOf = nil
    end
    entry.archetypeHashes = {}
    for _, name in ipairs(entry.archetypes) do
        local hash = Catalogue.hash(name)
        entry.archetypeHashes[hash] = true
        new.gameArchetypes[hash] = true
    end
    for name in pairs(DisDevIpl.Choices.ownIpls(entry)) do
        if not new.iplBuild[name] or new.iplBuild[name] < entry.minBuild then
            new.iplBuild[name] = entry.minBuild
        end
    end
end

---Adds `value` once to the list `map[key]`.
local function addTo(map, key, value)
    local list = map[key] or {}
    map[key] = list
    for _, known in ipairs(list) do
        if known == value then
            return
        end
    end
    list[#list + 1] = value
end

---Fills `shared` and `parts`: the places that depend on each other. Reads the places in the order of their ids.
local function relate(new)
    local users = {} -- [ipl] = ids
    for _, entry in ipairs(new.list) do
        if entry.partOf then
            addTo(new.parts, entry.partOf, entry.id)
        end
        for name in pairs(DisDevIpl.Choices.ownIpls(entry)) do
            for _, other in ipairs(users[name] or {}) do
                addTo(new.shared, entry.id, other)
                addTo(new.shared, other, entry.id)
            end
            addTo(users, name, entry.id)
        end
    end
    for _, ids in pairs(new.shared) do
        table.sort(ids)
    end
end

---Places whose state, as shown by the menu, also depends on this one.
---@param id string
---@return string[]
function Catalogue.related(id)
    local out = {}
    for _, map in ipairs({ Catalogue.shared, Catalogue.parts }) do
        for _, other in ipairs(map[id] or {}) do
            out[#out + 1] = other
        end
    end
    return out
end

---Puts raw file contents into the catalogue. Bad entries are left out and listed in `Catalogue.errors`.
---The catalogue is swapped in at the end only: until then the previous one (empty at start) stays readable.
---@param files { name: string, data: any }[] decoded JSON of each file
---@param sliced? boolean wait one tick between slices of work (must run in a thread)
function Catalogue.build(files, sliced)
    local step = slicer(sliced)
    local new = {
        list = {},
        byId = {},
        signage = DisDevIpl.Util.copy(Catalogue.SIGNAGE),
        iplBuild = {}, -- [ipl] = game build it needs
        errors = {},
        gameArchetypes = {}, -- [hash] = true: every MLO of the game the catalogue knows
        shared = {},
        parts = {},
    }
    for _, file in ipairs(files) do
        addFile(new, file, step)
    end
    for _, entry in ipairs(new.list) do
        link(new, entry)
        step(0.1)
    end
    table.sort(new.list, function(a, b)
        return a.id < b.id
    end)
    relate(new)
    for field, value in pairs(new) do
        Catalogue[field] = value
    end
    return new.list
end

---Hash of a game name, as the game computes it (joaat), unsigned. Uses the native when it exists.
---@param name string
---@return integer
function Catalogue.hash(name)
    return GetHashKey(name) & 0xFFFFFFFF
end

---Data files to read: the ones of data/index.json, else one per DLC pack.
---@return string[] names
---@return boolean listed true when they come from the index (a missing file is then an error)
local function fileNames(read, decode)
    local names = {}
    local index = read('data/index.json')
    if not index then
        for i, pack in ipairs(Catalogue.PACK_FILES) do
            names[i] = pack .. '.json'
        end
        return names, false
    end
    local ok, data = pcall(decode, index)
    local files = ok and type(data) == 'table' and (data.files or data) or nil
    for _, name in ipairs(type(files) == 'table' and files or {}) do
        if type(name) == 'string' and name:match('^[%w_%-]+%.json$') then
            names[#names + 1] = name
        end
    end
    return names, true
end

---Reads the data files with `read(path) -> string|nil` and `decode(text) -> table` and builds the catalogue.
---@param read fun(path: string): string|nil
---@param decode fun(text: string): any
---@param sliced? boolean wait one tick between files and slices of work (must run in a thread)
function Catalogue.loadFrom(read, decode, sliced)
    local step = slicer(sliced)
    local names, listed = fileNames(read, decode)
    local files, errors = {}, {}
    for _, name in ipairs(names) do
        local text = read('data/' .. name)
        if text then
            local ok, data = pcall(decode, text)
            if ok and type(data) == 'table' then
                files[#files + 1] = { name = name, data = data }
            else
                errors[#errors + 1] = name .. ': invalid JSON'
            end
        elseif listed then
            errors[#errors + 1] = name .. ': listed in data/index.json but missing'
        end
        step(Catalogue.FILE_UNITS)
    end
    Catalogue.build(files, sliced)
    for _, err in ipairs(errors) do
        table.insert(Catalogue.errors, 1, err)
    end
    return Catalogue.list
end

---Reads the data files of this resource (client and server), in slices: call it from a thread.
function Catalogue.load()
    local res = GetCurrentResourceName()
    return Catalogue.loadFrom(function(path)
        return LoadResourceFile(res, path)
    end, json.decode, true)
end

---Definition of the sign of an interior (inline object or a name from a "signage" block), or nil.
---@param entry table
---@return table|nil
function Catalogue.signageOf(entry)
    local s = entry.signage
    if type(s) == 'table' then
        return s
    end
    return s and Catalogue.signage[s] or nil
end
