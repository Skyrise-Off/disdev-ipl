-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- One place of the catalogue: checks a raw entry of a data file and returns the entry used by the code, every field
-- filled (docs/catalogue-format.md). A bad field raises a short message and refuses the whole entry. Pure, no native.

DisDevIpl = DisDevIpl or {}
local Entry = DisDevIpl.Entry or {}
DisDevIpl.Entry = Entry

-- Groups of Config.Groups and the families that fall in a group of their own (every other family = 'online').
Entry.GROUPS = { world = true, online = true, northyankton = true, cayoperico = true }
local FAMILY_GROUP = { world = 'world', northyankton = 'northyankton', cayoperico = 'cayoperico' }

Entry.RADIUS_MIN, Entry.RADIUS_MAX, Entry.RADIUS_DEFAULT = 10, 4000, 100

local function optional(v)
    return DisDevIpl.Parse.optional(v)
end

---Optional list of names.
local function names(v, what)
    return DisDevIpl.Parse.names(optional(v), what)
end

---Name of a variant, a variant value, an option or a tint group?
local function isKey(name)
    return type(name) == 'string' and #name <= DisDevIpl.Parse.MAX_KEY
end

local function readIdentity(e, raw)
    local id = raw.id
    if type(id) ~= 'string' or #id > 96 or not id:match('^[a-z0-9_]+%.[a-z0-9_.]+$') or id:find('%.%.') then
        error('id must look like family.type.place (lowercase)', 0)
    end
    e.id = id
    e.name = optional(raw.name) or id
    -- written in code comments by the menu (client/snippet.lua): one line, no control character
    if type(e.name) ~= 'string' or e.name == '' or #e.name > 128 or e.name:find('%c') then
        error('name must be one line of text', 0)
    end
    e.family = type(raw.family) == 'string' and raw.family or id:match('^[^.]+')
    e.dlc = type(raw.dlc) == 'string' and raw.dlc or 'basegame'
    e.group = optional(raw.group) or FAMILY_GROUP[e.family] or 'online'
    if not Entry.GROUPS[e.group] then
        error(('group "%s" unknown'):format(tostring(e.group)), 0)
    end
    e.minBuild = optional(raw.minBuild) or 1
    if math.type(e.minBuild) ~= 'integer' or e.minBuild < 1 then
        error('minBuild must be a whole number', 0)
    end
    e.enhancedOnly = raw.enhancedOnly == true
    e.default = raw.default == true
end

local function readPosition(e, raw)
    local Parse = DisDevIpl.Parse
    local c = Parse.numbers(raw.coords, 3, 'coords')
    e.coords = { x = c[1], y = c[2], z = c[3] }
    if optional(raw.entry) then
        local p = Parse.numbers(raw.entry, 3, 'entry')
        local heading = Parse.isNumber(p[4]) and p[4] or 0.0
        -- verified = false: a candidate point from a source, not measured in game yet (the teleport checks the floor)
        e.entry = { x = p[1], y = p[2], z = p[3], w = heading, verified = raw.entryVerified ~= false }
    end
    -- archetype: one name, a list (one of them, styles that change the MLO) or null (no conflict check)
    local archetype = optional(raw.archetype)
    e.archetypes = names(type(archetype) == 'string' and { archetype } or archetype, 'archetype')
    e.archetype = e.archetypes[1]
    local radius = optional(raw.radius) or Entry.RADIUS_DEFAULT
    if not Parse.isNumber(radius) then
        error('radius must be a number', 0)
    end
    e.radius = math.max(Entry.RADIUS_MIN, math.min(Entry.RADIUS_MAX, radius))
end

local function readIpls(e, raw)
    local ipls = optional(raw.ipls) or {}
    if type(ipls) ~= 'table' then
        error('ipls must be an object', 0)
    end
    e.ipls = {
        base = names(ipls.base, 'ipls.base'),
        byStyle = {},
        -- removed while the interior is active, given back when it is not (FIB fountain, Zancudo gates)
        remove = names(ipls.remove, 'ipls.remove'),
        -- file that places the room, loaded by the game itself: never requested, taken away when an admin switches off
        room = names(ipls.room, 'ipls.room'),
    }
    for style, list in pairs(optional(ipls.byStyle) or {}) do
        e.ipls.byStyle[style] = DisDevIpl.Parse.names(list, 'ipls.byStyle.' .. tostring(style))
    end
end

---Every style named in `map` must be one of the styles of the place.
local function checkStyleKeys(map, known, what)
    for style in pairs(map) do
        if not known[style] then
            error(('%s has style "%s" missing from styles.values'):format(what, style), 0)
        end
    end
end

local function readStyles(e, raw)
    e.styleSets = {}
    for style, list in pairs(optional(raw.styleSets) or {}) do
        e.styleSets[style] = DisDevIpl.Parse.names(list, 'styleSets.' .. tostring(style))
    end
    local styles = optional(raw.styles)
    if not styles then
        if next(e.ipls.byStyle) or next(e.styleSets) then
            error('ipls.byStyle / styleSets need styles', 0)
        end
        return
    end
    local values = DisDevIpl.Parse.names(styles.values, 'styles.values')
    if #values == 0 then
        error('styles.values is empty', 0)
    end
    local set = DisDevIpl.Util.toSet(values)
    if not set[styles.default] then
        error(('styles.default "%s" is not in styles.values'):format(tostring(styles.default)), 0)
    end
    checkStyleKeys(e.ipls.byStyle, set, 'ipls.byStyle')
    checkStyleKeys(e.styleSets, set, 'styleSets')
    e.styles = { default = styles.default, values = values, set = set }
end

---Checks a tint group { sets, default, max, min? } (min: lowest value the game uses, 0 when absent).
local function readTint(t, label)
    if type(t) ~= 'table' then
        error(label .. ' must be an object { sets, default, max }', 0)
    end
    local sets = DisDevIpl.Parse.names(t.sets, label .. '.sets')
    if #sets == 0 or math.type(t.max) ~= 'integer' or t.max < 0 or t.max > 255 then
        error(label .. ' needs sets and a whole max (0-255)', 0)
    end
    local min = optional(t.min) or 0
    if math.type(min) ~= 'integer' or min < 0 or min > t.max then
        error(label .. '.min must be a whole number from 0 to max', 0)
    end
    if math.type(t.default) ~= 'integer' or t.default < min or t.default > t.max then
        error(label .. '.default must be a whole number from min to max', 0)
    end
    return { sets = sets, default = t.default, max = t.max, min = min }
end

local function readTints(e, raw)
    if optional(raw.tint) then
        e.tint = readTint(raw.tint, 'tint')
    end
    e.tints = {}
    for name, t in pairs(optional(raw.tints) or {}) do
        if not isKey(name) then
            error('tints must be an object { name = { sets, default, max } }', 0)
        end
        e.tints[name] = readTint(t, 'tints.' .. name)
    end
end

---Optional `styles` of a variant group or an option: the styles where it exists (am_mp_arcade: no ceiling or mural
---in the derelict arcade). nil = every style. Each name must be a style of the interior.
---@return string[]|nil
local function onlyStyles(v, styles, what)
    if not optional(v) then
        return nil
    end
    local list = DisDevIpl.Parse.names(v, what)
    if #list == 0 then
        error(what .. ' is empty (leave it out: every style)', 0)
    end
    if not styles then
        error(what .. ' needs styles on the interior', 0)
    end
    for _, style in ipairs(list) do
        if not styles.set[style] then
            error(('%s has style "%s" missing from styles.values'):format(what, style), 0)
        end
    end
    return list
end

---What an option or a variant value switches on: entity sets, IPLs, objects.
local function readContent(def, label)
    return {
        sets = names(def.sets, label .. '.sets'),
        ipls = names(def.ipls, label .. '.ipls'),
        objects = DisDevIpl.Parse.objects(def.objects, label .. '.objects'),
    }
end

local function readVariant(e, label, group)
    local values = {}
    for value, def in pairs(group.values) do
        if not isKey(value) or type(def) ~= 'table' then
            error(label .. '.values must be an object { value = { sets, ipls } }', 0)
        end
        values[value] = readContent(def, label .. '.' .. value)
    end
    local default = optional(group.default)
    if default ~= nil and not values[default] then
        error(('%s.default "%s" is not one of its values'):format(label, tostring(default)), 0)
    end
    return { default = default, values = values, styles = onlyStyles(group.styles, e.styles, label .. '.styles') }
end

local function readVariants(e, raw)
    e.variants = {}
    for name, group in pairs(optional(raw.variants) or {}) do
        if not isKey(name) or type(group) ~= 'table' or type(group.values) ~= 'table' then
            error('variants must be an object { group = { default, values = { value = { sets, ipls } } } }', 0)
        end
        e.variants[name] = readVariant(e, 'variants.' .. name, group)
    end
end

local function readOptions(e, raw)
    e.options = {}
    for name, opt in pairs(optional(raw.options) or {}) do
        if not isKey(name) or type(opt) ~= 'table' then
            error('options must be an object { name = { sets, ipls, objects, default } }', 0)
        end
        local label = 'options.' .. name
        local o = readContent(opt, label)
        o.default = opt.default == true
        o.styles = onlyStyles(opt.styles, e.styles, label .. '.styles')
        if #o.sets == 0 and #o.ipls == 0 and #o.objects == 0 then
            error(('option "%s" has no sets, ipls or objects'):format(name), 0)
        end
        e.options[name] = o
    end
end

local function readTimecycles(e, raw)
    e.timecycles = {}
    for i, tc in ipairs(optional(raw.timecycles) or {}) do
        if type(tc) ~= 'table' or type(tc.timecycle) ~= 'string' then
            error(('timecycles[%d] needs a timecycle name'):format(i), 0)
        end
        if type(tc.room) ~= 'string' and math.type(tc.room) ~= 'integer' then
            error(('timecycles[%d] needs a room (name or index)'):format(i), 0)
        end
        if tc.style ~= nil and (not e.styles or not e.styles.set[tc.style]) then
            error(('timecycles[%d] has an unknown style'):format(i), 0)
        end
        e.timecycles[i] = { room = tc.room, timecycle = tc.timecycle, style = tc.style }
    end
end

---What was measured in game about switching the place off (docs/catalogue-format.md, "Switch").
local function readSwitch(e, raw)
    if type(raw.roomStays) == 'boolean' then
        e.roomStays = raw.roomStays
    elseif optional(raw.roomStays) then
        error('roomStays must be true or false', 0)
    end
    e.partOf = optional(raw.partOf)
    if e.partOf ~= nil and type(e.partOf) ~= 'string' then
        error('partOf must be the id of another interior', 0)
    end
end

local function readExtras(e, raw)
    e.exclusiveWith = names(raw.exclusiveWith, 'exclusiveWith')
    e.signage = optional(raw.signage)
    if e.signage and type(e.signage) ~= 'string' and type(e.signage) ~= 'table' then
        error('signage must be a definition name or object', 0)
    end
    -- special behaviours that need code (client/specials.lua); unknown tags are ignored
    e.special = names(raw.special, 'special')
    for i, tag in ipairs(e.special) do
        if tag:find('%c') then
            error(('special[%d] must be one line of text'):format(i), 0)
        end
    end
    readSwitch(e, raw)
    e.verified = type(raw.verified) == 'string' and raw.verified or nil
    e.sources = type(raw.sources) == 'table' and raw.sources or {}
end

---Checks one raw entry of a JSON file and returns the entry used by the code.
---@param raw any
---@return table entry
function Entry.read(raw)
    if type(raw) ~= 'table' then
        error('an interior must be an object', 0)
    end
    if optional(raw.yacht) then
        raw = DisDevIpl.Yacht.expand(raw)
    end
    local e = {}
    readIdentity(e, raw)
    readPosition(e, raw)
    readIpls(e, raw)
    readStyles(e, raw) -- before the variants, options and timecycles, which name its styles
    readTints(e, raw)
    readVariants(e, raw)
    readOptions(e, raw)
    readTimecycles(e, raw)
    readExtras(e, raw)
    return e
end
