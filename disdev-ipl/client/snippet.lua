-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Code to copy from the in-game menu: the decor of one place written in three formats.
--   config   a line for Config.Interiors of config.lua
--   script   calls of the server exports (SetStyle, SetEnabled, SetPlayerView in a comment)
--   natives  client code without disdev-ipl (RequestIpl, entity sets, tints, room timecycles)
-- Only what differs from the factory values of the catalogue is written. Pure, no native: tested offline.
-- Writing rules: strings in single quotes, fields in the order style, tint, tints, variants, options, sign, keys
-- sorted (numbered names in number order), one line up to 120 characters, else one field per line (StyLua style).

DisDevIpl = DisDevIpl or {}
local Snippet = DisDevIpl.Snippet or {}
DisDevIpl.Snippet = Snippet

Snippet.FORMATS = { config = true, script = true, natives = true }
Snippet.MAX_BYTES = 16384
Snippet.LINE = 120
Snippet.INDENT = '    '
Snippet.FACTORY = '-- factory settings: nothing to add'
Snippet.RESOURCE = 'disdev-ipl'

local FIELDS = { 'style', 'tint', 'tints', 'variants', 'options', 'sign' }

local KEYWORDS = {}
for word in
    ([[and break do else elseif end false for function goto if in local nil not or repeat return then true
until while]]):gmatch('%a+')
do
    KEYWORDS[word] = true
end

-- Values ---------------------------------------------------------------------------------------------------

---Lua string literal in single quotes (backslash, quote and control characters escaped).
---@param s string
---@return string
function Snippet.quote(s)
    s = tostring(s):gsub("[\\']", '\\%0'):gsub('%c', function(c)
        return ('\\%03d'):format(c:byte())
    end)
    return "'" .. s .. "'"
end

---Number without a useless decimal part.
---@param n number
---@return string
local function number(n)
    if math.type(n) == 'integer' then
        return ('%d'):format(n)
    end
    if n == math.floor(n) and n > -1e15 and n < 1e15 then
        return ('%d'):format(math.floor(n))
    end
    return (('%.3f'):format(n):gsub('0+$', ''))
end

---Coordinate with 3 decimals.
local function coord(n)
    return ('%.3f'):format(n)
end

---Natural order: "cash_2" before "cash_10".
---@param a string
---@param b string
---@return boolean
function Snippet.natural(a, b)
    local pa, na = a:match('^(.-)(%d+)$')
    local pb, nb = b:match('^(.-)(%d+)$')
    if pa and pb and pa == pb and tonumber(na) ~= tonumber(nb) then
        return tonumber(na) < tonumber(nb)
    end
    return a < b
end

local function sortedKeys(map)
    local keys = {}
    for k in pairs(map) do
        keys[#keys + 1] = tostring(k)
    end
    table.sort(keys, Snippet.natural)
    return keys
end

local function keyText(k)
    if k:match('^[%a_][%w_]*$') and not KEYWORDS[k] then
        return k
    end
    return '[' .. Snippet.quote(k) .. ']'
end

-- Nodes: { raw = 'text' } | { fields = { { key, node } } } (map) | { items = { node } } (list)
local function raw(text)
    return { raw = text }
end

local function valueNode(v)
    if type(v) == 'string' then
        return raw(Snippet.quote(v))
    elseif type(v) == 'number' then
        return raw(number(v))
    end
    return raw(tostring(v == true))
end

local function mapNode(map)
    local fields = {}
    for _, k in ipairs(sortedKeys(map)) do
        fields[#fields + 1] = { k, valueNode(map[k]) }
    end
    return { fields = fields }
end

local function listNode(list)
    local items = {}
    for i, v in ipairs(list) do
        items[i] = valueNode(v)
    end
    return { items = items }
end

---Table of choices in the order of the fields.
---@param layer table compact choices
---@return table node
function Snippet.choicesNode(layer)
    local fields = {}
    for _, f in ipairs(FIELDS) do
        local v = layer[f]
        if type(v) == 'table' then
            if next(v) then
                fields[#fields + 1] = { f, mapNode(v) }
            end
        elseif v ~= nil then
            fields[#fields + 1] = { f, valueNode(v) }
        end
    end
    return { fields = fields }
end

local function inline(node)
    if node.raw then
        return node.raw
    end
    local parts = {}
    if node.fields then
        for i, f in ipairs(node.fields) do
            parts[i] = keyText(f[1]) .. ' = ' .. inline(f[2])
        end
    else
        for i, item in ipairs(node.items) do
            parts[i] = inline(item)
        end
    end
    if #parts == 0 then
        return '{}'
    end
    return '{ ' .. table.concat(parts, ', ') .. ' }'
end

---Writes a node that starts at column `col` (after its prefix) and is followed by `suffix` on its last line.
---On one line when it fits in Snippet.LINE, else one field per line.
---@param node table
---@param indent string indentation of the line that holds the node
---@param col integer length of the line before the node
---@param suffix string text after the node (",", ")", "")
---@return string
local function render(node, indent, col, suffix)
    local one = inline(node)
    if node.raw or col + #one + #suffix <= Snippet.LINE then
        return one
    end
    local inner = indent .. Snippet.INDENT
    local lines = { '{' }
    local list = node.fields or node.items
    for _, f in ipairs(list) do
        local prefix = node.fields and (keyText(f[1]) .. ' = ') or ''
        local value = node.fields and f[2] or f
        lines[#lines + 1] = inner .. prefix .. render(value, inner, #inner + #prefix, ',') .. ','
    end
    lines[#lines + 1] = indent .. '}'
    return table.concat(lines, '\n')
end
Snippet.render = render

---One statement: `before .. node .. after`, on one line when it fits.
local function statement(indent, before, node, after)
    return indent .. before .. render(node, indent, #indent + #before, after) .. after
end

-- Formats --------------------------------------------------------------------------------------------------

---Text put in a code comment: one line (a control character would end the comment and start code).
---@param text any
---@return string
function Snippet.commentText(text)
    return (tostring(text):gsub('%c', ' '))
end

---Name of the place in the first comment: the English name of the menu (opts.name) when given, "A (B)" written
---"A, B" so that the build in parentheses never follows another pair of parentheses.
---@param entry table
---@param name string|nil
---@return string
function Snippet.title(entry, name)
    local text = type(name) == 'string' and name ~= '' and name or entry.name
    text = Snippet.commentText(text):gsub('^(.-) %((.+)%)$', '%1, %2')
    if math.type(entry.minBuild) == 'integer' and entry.minBuild > 1 then
        return ('%s (game build %d+)'):format(text, entry.minBuild)
    end
    return text
end

local function commented(text)
    return (text:gsub('[^\n]+', '-- %0'))
end

local function buildConfig(entry, diff, enabled, name)
    local out = { '-- ' .. Snippet.title(entry, name) }
    if enabled ~= nil then
        out[#out + 1] = ("-- switched %s: Config.Interiors has no on/off, use exports['%s']:SetEnabled(%s, %s)"):format(
            enabled and 'on' or 'off',
            Snippet.RESOURCE,
            Snippet.quote(entry.id),
            tostring(enabled)
        )
    end
    if diff then
        out[#out + 1] = statement('', '[' .. Snippet.quote(entry.id) .. '] = ', Snippet.choicesNode(diff), ',')
    end
    return out
end

local function buildScript(entry, diff, enabled, name)
    local exp = ("exports['%s']:"):format(Snippet.RESOURCE)
    local id = Snippet.quote(entry.id)
    local out = {
        ('-- %s: same decor for every player, kept after a restart (server script)'):format(Snippet.title(entry, name)),
    }
    if diff then
        out[#out + 1] = statement('', exp .. 'SetStyle(' .. id .. ', ', Snippet.choicesNode(diff), ')')
    end
    if enabled ~= nil then
        out[#out + 1] = ('%sSetEnabled(%s, %s)'):format(exp, id, tostring(enabled))
    end
    if diff then
        out[#out + 1] = '-- One player only (not saved, cleared when the player leaves):'
        local view = statement('', exp .. 'SetPlayerView(source, ' .. id .. ', ', Snippet.choicesNode(diff), ')')
        out[#out + 1] = commented(view)
    end
    return out
end

local function setOf(list, into)
    into = into or {}
    for _, v in ipairs(list or {}) do
        into[v] = true
    end
    return into
end

local function sortedSet(set)
    local list = {}
    for k in pairs(set) do
        list[#list + 1] = k
    end
    table.sort(list, Snippet.natural)
    return list
end

---One call per name, or a loop over the list when there are several.
local function calls(out, indent, fn, first, names)
    if #names == 1 then
        out[#out + 1] = ('%s%s(%s%s)'):format(indent, fn, first, Snippet.quote(names[1]))
    elseif #names > 1 then
        local var = first == '' and 'name' or 'set'
        out[#out + 1] = statement(indent, ('for _, %s in ipairs('):format(var), listNode(names), ') do')
        out[#out + 1] = ('%s%s%s(%s%s)'):format(indent, Snippet.INDENT, fn, first, var)
        out[#out + 1] = indent .. 'end'
    end
end

---IPLs to remove: the other styles and values of this place, the IPLs it removes while active and the IPLs of its
---exclusive states; minus the ones it needs.
local function iplsToRemove(entry, plan, byId)
    local set = DisDevIpl.Util.copy(DisDevIpl.Choices.allIpls(entry))
    setOf(entry.ipls.remove, set)
    for _, otherId in ipairs(entry.exclusiveWith or {}) do
        local other = byId and byId[otherId]
        if other then
            for name in pairs(DisDevIpl.Choices.allIpls(other)) do
                set[name] = true
            end
        end
    end
    for name in pairs(plan.ipls) do
        set[name] = nil
    end
    return sortedSet(set)
end

---RemoveIpl of the other styles and states, under a comment on its own line (never at the end of a code line).
local function removeOthers(out, indent, names)
    if #names > 0 then
        out[#out + 1] = indent .. '-- other styles and states of this place'
        calls(out, indent, 'RemoveIpl', '', names)
    end
end

local function findInterior(out, ind, entry)
    local c = entry.coords
    local at = ('%s, %s, %s'):format(coord(c.x), coord(c.y), coord(c.z))
    local names = entry.archetypes or {}
    if #names == 1 then
        out[#out + 1] = ('%slocal interior = GetInteriorAtCoordsWithType(%s, %s)'):format(
            ind,
            at,
            Snippet.quote(names[1])
        )
    elseif #names > 1 then
        out[#out + 1] = ind .. 'local interior = 0'
        out[#out + 1] = statement(ind, 'for _, archetype in ipairs(', listNode(names), ') do')
        out[#out + 1] = ('%s%sinterior = GetInteriorAtCoordsWithType(%s, archetype)'):format(ind, Snippet.INDENT, at)
        out[#out + 1] = ind .. Snippet.INDENT .. 'if interior ~= 0 then'
        out[#out + 1] = ind .. Snippet.INDENT .. Snippet.INDENT .. 'break'
        out[#out + 1] = ind .. Snippet.INDENT .. 'end'
        out[#out + 1] = ind .. 'end'
    else
        out[#out + 1] = ('%slocal interior = GetInteriorAtCoords(%s)'):format(ind, at)
    end
end

---Comment about what the code cannot do alone (sign, special behaviours), if anything.
local function addMissing(out, entry, effective)
    local missing = {}
    if entry.signage and type(effective.sign) == 'string' and effective.sign ~= '' then
        missing[#missing + 1] = 'the sign text (needs disdev-ipl or your own render target)'
    end
    if entry.special and #entry.special > 0 then
        local tags = Snippet.commentText(table.concat(entry.special, ', '))
        missing[#missing + 1] = ('the special behaviour of disdev-ipl (%s)'):format(tags)
    end
    if #missing > 0 then
        out[#out + 1] = '-- Not included: ' .. table.concat(missing, '; ') .. '.'
    end
end

-- Waits for the interior before its entity sets are changed
local WAIT_READY = [[
    if interior == 0 then
        return
    end
    PinInteriorInMemory(interior)
    local tries = 0
    while not IsInteriorReady(interior) and tries < 50 do
        Wait(100)
        tries = tries + 1
    end]]

---Entity sets off and on, then their tints.
local function addSets(out, ind, entry, plan)
    local off = {}
    for set in pairs(DisDevIpl.Choices.allSets(entry)) do
        if not plan.sets[set] then
            off[set] = true
        end
    end
    calls(out, ind, 'DeactivateInteriorEntitySet', 'interior, ', sortedSet(off))
    calls(out, ind, 'ActivateInteriorEntitySet', 'interior, ', sortedSet(plan.sets))
    for _, set in ipairs(sortedSet(plan.tints)) do
        local name = Snippet.quote(set)
        out[#out + 1] = ('%sSetInteriorEntitySetColor(interior, %s, %d)'):format(ind, name, plan.tints[set])
    end
end

local function addTimecycles(out, ind, plan)
    for i, tc in ipairs(plan.timecycles) do
        local room = math.type(tc.room) == 'integer' and ('%d'):format(tc.room)
            or ('GetInteriorRoomIndexByHash(interior, GetHashKey(%s))'):format(Snippet.quote(tc.room))
        local timecycle = Snippet.quote(tc.timecycle)
        out[#out + 1] = ('%s%sroom = %s'):format(ind, i == 1 and 'local ' or '', room)
        out[#out + 1] = ind .. 'if room >= 0 then'
        out[#out + 1] = ('%s%sSetInteriorRoomTimecycle(interior, room, GetHashKey(%s))'):format(ind, ind, timecycle)
        out[#out + 1] = ind .. 'end'
    end
end

local function buildNatives(entry, effective, enabled, byId, name)
    local Choices = DisDevIpl.Choices
    local out = { ('-- %s: client code without disdev-ipl'):format(Snippet.title(entry, name)) }
    out[#out + 1] = '-- Stop any other IPL loader first.'
    if enabled == false then
        out[#out + 1] = '-- This place is switched off: its IPLs are removed.'
        calls(out, '', 'RemoveIpl', '', sortedSet(Choices.ownIpls(entry)))
        return out
    end
    addMissing(out, entry, effective)
    local plan = Choices.plan(entry, effective)
    local remove, request = iplsToRemove(entry, plan, byId), sortedSet(plan.ipls)
    if not Choices.needsInterior(entry) then
        removeOthers(out, '', remove)
        calls(out, '', 'RequestIpl', '', request)
        return out
    end
    local ind = Snippet.INDENT
    out[#out + 1] = 'CreateThread(function()'
    removeOthers(out, ind, remove)
    calls(out, ind, 'RequestIpl', '', request)
    findInterior(out, ind, entry)
    out[#out + 1] = WAIT_READY
    addSets(out, ind, entry, plan)
    addTimecycles(out, ind, plan)
    out[#out + 1] = ind .. 'RefreshInterior(interior)'
    out[#out + 1] = 'end)'
    return out
end

---Code of one place in one format. `choices` must be valid for the entry (DisDevIpl.Choices.validate).
---@param entry table normalized catalogue entry
---@param format string 'config' | 'script' | 'natives'
---@param choices table effective choices shown by the menu (missing fields = factory value)
---@param opts? table { enabled = boolean|nil (state set by the server, nil = factory), byId = catalogue index,
---  name = English name of the place shown by the menu (else the catalogue name) }
---@return string|nil text
---@return boolean|string empty true when the place is at factory settings; on failure the reason
function Snippet.build(entry, format, choices, opts)
    if type(entry) ~= 'table' or not Snippet.FORMATS[format] or type(choices) ~= 'table' then
        return nil, 'error'
    end
    opts = opts or {}
    local Choices = DisDevIpl.Choices
    local effective = Choices.merge(entry, choices)
    -- a variant or an option that does not exist in the chosen style does nothing: never written
    local diff = Choices.withinStyle(entry, Choices.compact(entry, effective), effective.style)
    local enabled = opts.enabled
    if enabled ~= nil and enabled == (entry.default == true) then
        enabled = nil -- same as the factory value
    end
    if not Choices.switchable(entry) then
        enabled = nil -- no switch: nothing to write about it
    end
    if not diff and enabled == nil then
        return Snippet.FACTORY, true
    end
    local lines
    if format == 'config' then
        lines = buildConfig(entry, diff, enabled, opts.name)
    elseif format == 'script' then
        lines = buildScript(entry, diff, enabled, opts.name)
    else
        lines = buildNatives(entry, effective, enabled, opts.byId, opts.name)
    end
    local text = table.concat(lines, '\n')
    if #text > Snippet.MAX_BYTES then
        return nil, 'too_large'
    end
    return text, false
end
