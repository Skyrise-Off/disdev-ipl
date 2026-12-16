-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Choices of an interior (7.5, docs/catalogue-format.md): validation, merge of the layers,
-- plan of what to load. Pure, no native.
--
-- A layer of choices (what the API, the console, the config or a preview sets), every field optional:
--   { style = 'rich', tint = 3, tints = { walls = 2 }, variants = { bed = 'messy' }, options = { cash_05 = true },
--     sign = 'My Company' }
--   variants: a value of the group, or false for none.
-- Effective choices (every field filled, after the merge of the layers over the catalogue default):
--   { style = s|nil, tint = n|nil, tints = { <group> = n }, variants = { <group> = value|false },
--     options = { <option> = bool }, sign = string|nil }
-- Priority, strongest first: preview > player view > global state > Config.Interiors > catalogue default.

DisDevIpl = DisDevIpl or {}
local Choices = DisDevIpl.Choices or {}
DisDevIpl.Choices = Choices

-- Bounds of one layer (bounded table of choices)
Choices.MAX_KEYS = 64
Choices.MAX_NAME = 64
Choices.MAX_SIGN = 32

local ALLOWED = { style = true, tint = true, tints = true, variants = true, options = true, sign = true }
local MAPS = { 'tints', 'variants', 'options' } -- fields merged key by key

-- What never changes for an entry (its IPLs, its entity sets...) is worked out once and kept. Weak keys: a reloaded
-- catalogue makes new entries, the facts of the old ones go with them.
local factsOf = setmetatable({}, { __mode = 'k' }) -- [entry] = { [name] = value }

---Fact `name` of an entry, computed on the first call only. Shared table: never change it, copy it first.
local function fact(entry, name, compute)
    local facts = factsOf[entry]
    if not facts then
        facts = {}
        factsOf[entry] = facts
    end
    if facts[name] == nil then
        facts[name] = compute(entry)
    end
    return facts[name]
end

local function names(t)
    local list = {}
    for name in pairs(t) do
        list[#list + 1] = tostring(name)
    end
    table.sort(list)
    return #list > 0 and table.concat(list, ', ') or 'none'
end

local function fail(message)
    return false, 'invalid_choice', message
end

local function checkTint(entry, label, tint, n)
    if math.type(n) ~= 'integer' or n < tint.min or n > tint.max then
        return fail(('"%s" %s must be a whole number from %d to %d'):format(entry.id, label, tint.min, tint.max))
    end
    return true
end

---Checks a map field (tints, variants, options): a table with known keys, at most MAX_KEYS of them.
local function checkMap(entry, field, value, known, checkOne)
    if type(value) ~= 'table' then
        return fail(('%s must be a table'):format(field))
    end
    local n = 0
    for k, v in pairs(value) do
        n = n + 1
        if n > Choices.MAX_KEYS then
            return fail(('too many %s'):format(field))
        end
        if type(k) ~= 'string' or #k > Choices.MAX_NAME or not known[k] then
            return fail(
                ('"%s" has no %s "%s" (%s: %s)'):format(
                    entry.id,
                    field:sub(1, -2),
                    DisDevIpl.Util.clip(k),
                    field,
                    names(known)
                )
            )
        end
        local ok, reason, message = checkOne(k, v)
        if not ok then
            return ok, reason, message
        end
    end
    return true
end

local function checkStyle(entry, style)
    local styles = entry.styles
    if not styles then
        return fail(('"%s" has no style'):format(entry.id))
    end
    if type(style) ~= 'string' or not styles.set[style] then
        return fail(
            ('"%s" has no style "%s" (styles: %s)'):format(
                entry.id,
                DisDevIpl.Util.clip(style),
                table.concat(styles.values, ', ')
            )
        )
    end
    return true
end

local function checkMainTint(entry, tint)
    if not entry.tint then
        return fail(('"%s" has no tint'):format(entry.id))
    end
    return checkTint(entry, 'tint', entry.tint, tint)
end

local function checkTints(entry, tints)
    return checkMap(entry, 'tints', tints, entry.tints, function(k, v)
        return checkTint(entry, 'tint ' .. k, entry.tints[k], v)
    end)
end

local function checkVariants(entry, variants)
    return checkMap(entry, 'variants', variants, entry.variants, function(k, v)
        local group = entry.variants[k]
        if v == false or (type(v) == 'string' and group.values[v]) then
            return true
        end
        return fail(
            ('"%s" variant %s has no value "%s" (values: %s)'):format(
                entry.id,
                k,
                DisDevIpl.Util.clip(v),
                names(group.values)
            )
        )
    end)
end

local function checkOptions(entry, options)
    return checkMap(entry, 'options', options, entry.options, function(k, v)
        if type(v) ~= 'boolean' then
            return fail(('option "%s" must be true or false'):format(k))
        end
        return true
    end)
end

local function checkSign(entry, sign)
    if not entry.signage then
        return fail(('"%s" has no sign'):format(entry.id))
    end
    local len = type(sign) == 'string' and utf8.len(sign) or nil
    -- ~ < > are formatting codes of the game (colours, line breaks, fonts): refused so a name stays plain text
    if not len or len > Choices.MAX_SIGN or sign:find('[%c~<>]') then
        return fail(
            ('sign must be a text of at most %d characters, without line break, ~, < or >'):format(Choices.MAX_SIGN)
        )
    end
    return true
end

-- Checks of one layer, in this order
local CHECKS = {
    { 'style', checkStyle },
    { 'tint', checkMainTint },
    { 'tints', checkTints },
    { 'variants', checkVariants },
    { 'options', checkOptions },
    { 'sign', checkSign },
}

---Checks a layer of choices against an interior. Nothing is partly valid: one bad field refuses the whole layer.
---@param entry table normalized catalogue entry
---@param choices any
---@return boolean ok
---@return string|nil reason 'invalid_choice'
---@return string|nil message human readable, lists the possible values
function Choices.validate(entry, choices)
    if type(choices) ~= 'table' then
        return fail('choices must be a table')
    end
    for k in pairs(choices) do
        if not ALLOWED[k] then
            return fail(
                ('unknown field "%s" (fields: options, sign, style, tint, tints, variants)'):format(
                    DisDevIpl.Util.clip(k)
                )
            )
        end
    end
    for _, check in ipairs(CHECKS) do
        local value = choices[check[1]]
        if value ~= nil then
            local ok, reason, message = check[2](entry, value)
            if not ok then
                return ok, reason, message
            end
        end
    end
    return true
end

---Catalogue default of an interior, every field filled.
---@param entry table
---@return table effective
function Choices.defaults(entry)
    local options, tints, variants = {}, {}, {}
    for name, opt in pairs(entry.options) do
        options[name] = opt.default == true
    end
    for name, tint in pairs(entry.tints) do
        tints[name] = tint.default
    end
    for name, group in pairs(entry.variants) do
        variants[name] = group.default or false
    end
    return {
        style = entry.styles and entry.styles.default or nil,
        tint = entry.tint and entry.tint.default or nil,
        tints = tints,
        variants = variants,
        options = options,
    }
end

---Puts `update` over `base` (two layers): style, tint and sign replaced when given, maps merged key by key.
---Neither table is changed. Empty maps are left out.
---@param base table|nil
---@param update table|nil
---@return table layer
function Choices.overlay(base, update)
    local out = {}
    for _, layer in ipairs({ base or {}, update or {} }) do
        if layer.style ~= nil then
            out.style = layer.style
        end
        if layer.tint ~= nil then
            out.tint = layer.tint
        end
        if layer.sign ~= nil then
            out.sign = layer.sign
        end
        for _, field in ipairs(MAPS) do
            for k, v in pairs(layer[field] or {}) do
                out[field] = out[field] or {}
                out[field][k] = v
            end
        end
    end
    return out
end

---Effective choices: the catalogue default, then every given layer from the weakest to the strongest.
---Layers may be nil (skipped). A layer is trusted: validate it before it is stored.
---@param entry table
---@param ... table|nil layers, weakest first
---@return table effective
function Choices.merge(entry, ...)
    local out = Choices.defaults(entry)
    for i = 1, select('#', ...) do
        local layer = select(i, ...)
        if type(layer) == 'table' then
            if layer.style ~= nil then
                out.style = layer.style
            end
            if layer.tint ~= nil then
                out.tint = layer.tint
            end
            if layer.sign ~= nil then
                out.sign = layer.sign
            end
            for _, field in ipairs(MAPS) do
                for k, v in pairs(type(layer[field]) == 'table' and layer[field] or {}) do
                    if out[field][k] ~= nil then
                        out[field][k] = v
                    end
                end
            end
        end
    end
    return out
end

---Only what differs from the catalogue default (what goes into the state bag).
---@param entry table
---@param layer table|nil
---@return table|nil compact nil when nothing differs
function Choices.compact(entry, layer)
    if not layer then
        return nil
    end
    local def = Choices.defaults(entry)
    local out, any = {}, false
    if layer.style ~= nil and layer.style ~= def.style then
        out.style, any = layer.style, true
    end
    if layer.tint ~= nil and layer.tint ~= def.tint then
        out.tint, any = layer.tint, true
    end
    if layer.sign ~= nil and layer.sign ~= '' then
        out.sign, any = layer.sign, true
    end
    for _, field in ipairs(MAPS) do
        for k, v in pairs(layer[field] or {}) do
            if def[field][k] ~= nil and def[field][k] ~= v then
                out[field] = out[field] or {}
                out[field][k], any = v, true
            end
        end
    end
    return any and out or nil
end

local function sameMap(a, b)
    a, b = a or {}, b or {}
    for k, v in pairs(a) do
        if b[k] ~= v then
            return false
        end
    end
    for k, v in pairs(b) do
        if a[k] ~= v then
            return false
        end
    end
    return true
end

---Two choices (effective choices or layers, nil = empty layer) are the same.
---@param a table|nil
---@param b table|nil
---@return boolean
function Choices.same(a, b)
    a, b = a or {}, b or {}
    if a.style ~= b.style or a.tint ~= b.tint or a.sign ~= b.sign then
        return false
    end
    for _, field in ipairs(MAPS) do
        if not sameMap(a[field], b[field]) then
            return false
        end
    end
    return true
end

local function addAll(set, list)
    for _, v in ipairs(list or {}) do
        set[v] = true
    end
end

---Adds the IPLs of every style and variant value of an entry to a set.
local function addDecorIpls(set, entry)
    for _, list in pairs(entry.ipls.byStyle) do
        addAll(set, list)
    end
    for _, group in pairs(entry.variants) do
        for _, value in pairs(group.values) do
            addAll(set, value.ipls)
        end
    end
    return set
end

---IPLs of the styles and variant values: only the chosen ones may stay loaded. Shared table: read only.
---@param entry table
---@return table<string, boolean>
function Choices.decorIpls(entry)
    return fact(entry, 'decorIpls', function()
        return addDecorIpls({}, entry)
    end)
end

---Every IPL the interior may load, whatever the choices (to unload the ones of another style). Shared table: read
---only.
---@param entry table
---@return table<string, boolean>
function Choices.allIpls(entry)
    return fact(entry, 'allIpls', function()
        local set = addDecorIpls({}, entry)
        addAll(set, entry.ipls.base)
        for _, opt in pairs(entry.options) do
            addAll(set, opt.ipls)
        end
        return set
    end)
end

---Every IPL that goes away with the place: the ones it loads and the one of its room, loaded by the game
---(`ipls.room`). Shared table: read only.
---@param entry table
---@return table<string, boolean>
function Choices.ownIpls(entry)
    return fact(entry, 'ownIpls', function()
        local set = {}
        addAll(set, entry.ipls.room)
        for name in pairs(Choices.allIpls(entry)) do
            set[name] = true
        end
        return set
    end)
end

-- Entity sets switched by a style, an option or a variant (a tint set outside of them is always on)
local function managedSets(entry)
    return fact(entry, 'managedSets', function()
        local set = {}
        for _, list in pairs(entry.styleSets) do
            addAll(set, list)
        end
        for _, opt in pairs(entry.options) do
            addAll(set, opt.sets)
        end
        for _, group in pairs(entry.variants) do
            for _, value in pairs(group.values) do
                addAll(set, value.sets)
            end
        end
        return set
    end)
end

---Every entity set the interior knows (to switch off the ones not wanted). Shared table: read only.
---@param entry table
---@return table<string, boolean>
function Choices.allSets(entry)
    return fact(entry, 'allSets', function()
        local set = {}
        for name in pairs(managedSets(entry)) do
            set[name] = true
        end
        if entry.tint then
            addAll(set, entry.tint.sets)
        end
        for _, tint in pairs(entry.tints) do
            addAll(set, tint.sets)
        end
        return set
    end)
end

---Does a variant group or an option exist in this style? `def.styles` = list of the styles where it exists
---(catalogue field, nil = every style). No style chosen (interior without styles) = it exists.
---@param def table variant group or option of a normalized entry
---@param style string|nil
---@return boolean
function Choices.inStyle(def, style)
    if def.styles == nil or style == nil then
        return true
    end
    for _, s in ipairs(def.styles) do
        if s == style then
            return true
        end
    end
    return false
end

---A layer without the variants and options that do not exist in `style` (code to copy: they would do nothing).
---Neither table is changed. nil when nothing is left.
---@param entry table
---@param layer table|nil
---@param style string|nil
---@return table|nil
function Choices.withinStyle(entry, layer, style)
    if not layer then
        return nil
    end
    local out, any = {}, false
    for k, v in pairs(layer) do
        if k ~= 'variants' and k ~= 'options' then
            out[k], any = v, true
        end
    end
    for _, field in ipairs({ 'variants', 'options' }) do
        for k, v in pairs(layer[field] or {}) do
            local def = entry[field][k]
            if def and Choices.inStyle(def, style) then
                out[field] = out[field] or {}
                out[field][k], any = v, true
            end
        end
    end
    return any and out or nil
end

---Calls `fn(def)` for each option switched on and each variant value chosen that exists in the style.
local function eachChosen(entry, effective, fn)
    for name, opt in pairs(entry.options) do
        if effective.options[name] and Choices.inStyle(opt, effective.style) then
            fn(opt)
        end
    end
    for name, group in pairs(entry.variants) do
        local value = group.values[effective.variants[name] or '']
        if value and Choices.inStyle(group, effective.style) then
            fn(value)
        end
    end
end

---IPLs needed by effective choices.
---@param entry table
---@param effective table
---@return table<string, boolean>
function Choices.planIpls(entry, effective)
    local ipls = {}
    addAll(ipls, entry.ipls.base)
    addAll(ipls, effective.style and entry.ipls.byStyle[effective.style])
    eachChosen(entry, effective, function(def)
        addAll(ipls, def.ipls)
    end)
    return ipls
end

---What effective choices need: IPLs, entity sets, tints and room timecycles.
---Variants and options that do not exist in the style are left out (their sets are switched off).
---@param entry table
---@param effective table
---@return table plan { ipls = set, sets = set, tints = { set = n }, timecycles = { { room, timecycle } } }
function Choices.plan(entry, effective)
    local sets, tints, timecycles = {}, {}, {}
    addAll(sets, effective.style and entry.styleSets[effective.style])
    eachChosen(entry, effective, function(def)
        addAll(sets, def.sets)
    end)
    local managed = managedSets(entry)
    local function tintGroup(tint, n)
        if not tint or n == nil then
            return
        end
        for _, s in ipairs(tint.sets) do
            if not managed[s] then
                sets[s] = true
            end
            if sets[s] then
                tints[s] = n
            end
        end
    end
    tintGroup(entry.tint, effective.tint)
    for name, tint in pairs(entry.tints) do
        tintGroup(tint, effective.tints[name])
    end
    for _, tc in ipairs(entry.timecycles) do
        if tc.style == nil or tc.style == effective.style then
            timecycles[#timecycles + 1] = { room = tc.room, timecycle = tc.timecycle }
        end
    end
    return { ipls = Choices.planIpls(entry, effective), sets = sets, tints = tints, timecycles = timecycles }
end

---Objects the game script places for these choices (arcade cabinets, hidden door...): the `objects` of the options
---switched on and of the variant values chosen, in this style. Sorted by option or group name, so the same choices
---give the same list.
---@param entry table
---@param effective table
---@return table[] objects parsed objects (Parse.object)
function Choices.objects(entry, effective)
    local out = {}
    local function add(list)
        for _, o in ipairs(list or {}) do
            out[#out + 1] = o
        end
    end
    for _, name in ipairs(DisDevIpl.Util.sortedKeys(entry.options)) do
        local opt = entry.options[name]
        if effective.options[name] and Choices.inStyle(opt, effective.style) then
            add(opt.objects)
        end
    end
    for _, name in ipairs(DisDevIpl.Util.sortedKeys(entry.variants)) do
        local group = entry.variants[name]
        local value = group.values[effective.variants[name] or '']
        if value and Choices.inStyle(group, effective.style) then
            add(value.objects)
        end
    end
    return out
end

---Entity sets to switch on and off so that only the planned ones stay active.
---`isActive(set)` tells what the game has now (read once, on entering the interior).
---@param entry table
---@param plan table
---@param isActive fun(set: string): boolean
---@return string[] activate sorted
---@return string[] deactivate sorted
function Choices.setDelta(entry, plan, isActive)
    local activate, deactivate = {}, {}
    for set in pairs(Choices.allSets(entry)) do
        local want, has = plan.sets[set] == true, isActive(set) == true
        if want and not has then
            activate[#activate + 1] = set
        elseif has and not want then
            deactivate[#deactivate + 1] = set
        end
    end
    table.sort(activate)
    table.sort(deactivate)
    return activate, deactivate
end

---Sets of the style kept when a place is switched off: some interiors (the arcade) have their walls in them.
---@param entry table
---@param style string|nil
---@return table<string, boolean>
function Choices.keptSets(entry, style)
    local keep = {}
    addAll(keep, style and entry.styleSets[style])
    return keep
end

---Does the factory decor hold something that goes away once the place is switched off?
local function hasFactoryDecor(entry)
    local effective = Choices.defaults(entry)
    local keep = Choices.keptSets(entry, effective.style)
    for set in pairs(Choices.plan(entry, effective).sets) do
        if not keep[set] then
            return true
        end
    end
    return #Choices.objects(entry, effective) > 0
end

---Does switching the place off change anything for a player? False for the rooms of the base map with no IPL and no
---decor of their own: nothing known takes them away. One source for the menu, the exports and the console: never a list of exceptions.
---@param entry table
---@return boolean
function Choices.switchable(entry)
    return fact(entry, 'switchable', function()
        return next(Choices.ownIpls(entry)) ~= nil
            or #entry.ipls.remove > 0
            or #entry.special > 0
            or hasFactoryDecor(entry)
    end)
end

---Does the room itself stay on the map once the place is switched off (only its decor or its outside goes away)?
---Measured in game for the places with IPLs (`roomStays` in the catalogue), certain for those without any.
---@param entry table
---@return boolean
function Choices.roomStays(entry)
    return fact(entry, 'roomStays', function()
        if entry.roomStays ~= nil then
            return entry.roomStays
        end
        return Choices.needsInterior(entry) and next(Choices.ownIpls(entry)) == nil
    end)
end

---Does the interior need the interior search (entity set, tint, timecycle, sign or special behaviour)?
---Without it, only its IPLs are loaded (docs/catalogue-format.md).
---@param entry table
---@return boolean
function Choices.needsInterior(entry)
    return fact(entry, 'needsInterior', function()
        return next(Choices.allSets(entry)) ~= nil or #entry.timecycles > 0 or entry.signage ~= nil
    end)
end
