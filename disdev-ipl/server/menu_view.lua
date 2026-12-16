-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- What the in-game menu shows, server side (docs/NUI.md 4): row of the list, families, snapshot of the catalogue and
-- detail of one place. Reads the state, never changes it. Requests: server/menu.lua.

DisDevIpl = DisDevIpl or {}
local Menu = DisDevIpl.Menu or {}
DisDevIpl.Menu = Menu

local function S()
    return DisDevIpl.State
end
local function U()
    return DisDevIpl.Util
end

-- Families of the base game shown first; the others follow the order of the updates (Catalogue.PACK_FILES).
Menu.BASE_FAMILIES = { 'world', 'story', 'northyankton', 'gtao' }

---Can the player teleport from the menu (debug convar AND ACE command.ipldebug, same rule as /ipldebug)?
---@param src integer
---@return boolean
function Menu.canTeleport(src)
    local D = DisDevIpl.ServerDebug
    return D.enabled() and IsPlayerAceAllowed(tostring(src), D.ACE) and true or false
end

---Id and English name of places, as the page expects them.
local function named(ids)
    local out = {}
    for i, id in ipairs(ids) do
        out[i] = { id = id, name = DisDevIpl.Catalogue.byId[id].name }
    end
    return out
end

---Row of the list for one interior (docs/NUI.md 4.1). `picture` is added by the client.
---@param entry table
---@return table
function Menu.summary(entry)
    local ok, reason, build = S().usable(entry)
    local keptBy = S().keptBy(entry)
    return {
        id = entry.id,
        name = entry.name,
        family = entry.family,
        dlc = entry.dlc,
        available = ok,
        reason = reason,
        needBuild = build,
        enabled = ok and S().isEnabled(entry) or false,
        modified = S().modified(entry.id),
        style = S().style(entry),
        keptBy = keptBy and named(keptBy) or nil,
    }
end

---Families in display order: base game first, then by the latest update of their interiors.
---@return table[] { id, count, usable }
function Menu.families()
    local rankOfPack = {}
    for i, pack in ipairs(DisDevIpl.Catalogue.PACK_FILES) do
        rankOfPack[pack] = i
    end
    local base = {}
    for i, f in ipairs(Menu.BASE_FAMILIES) do
        base[f] = i - 100
    end
    local byId, order = {}, {}
    for _, entry in ipairs(DisDevIpl.Catalogue.list) do
        local f = byId[entry.family]
        if not f then
            f = { id = entry.family, count = 0, usable = 0, rank = base[entry.family] or 0 }
            byId[entry.family] = f
            order[#order + 1] = f
        end
        f.count = f.count + 1
        if S().usable(entry) then
            f.usable = f.usable + 1
        end
        if not base[entry.family] then
            f.rank = math.max(f.rank, rankOfPack[entry.dlc] or 999)
        end
    end
    table.sort(order, function(a, b)
        if (a.usable > 0) ~= (b.usable > 0) then
            return a.usable > 0 -- families with nothing usable on this build go last
        end
        if a.rank ~= b.rank then
            return a.rank < b.rank
        end
        return a.id < b.id
    end)
    for _, f in ipairs(order) do
        f.rank = nil
    end
    return order
end

---Snapshot sent when the menu opens (docs/NUI.md 2.1, without lang/strings/picture added by the client).
---@param src integer
---@return table
function Menu.snapshot(src)
    local B = DisDevIpl.Build
    local interiors = {}
    for _, entry in ipairs(DisDevIpl.Catalogue.list) do
        interiors[#interiors + 1] = Menu.summary(entry)
    end
    return {
        build = { number = B.number, label = B.label() },
        persist = Config.Persist ~= false,
        canTeleport = Menu.canTeleport(src),
        families = Menu.families(),
        interiors = interiors,
        revision = S().changes or 0,
    }
end

---Numbered options (`cash_01`, `station1`...) grouped by name when at least 3 share it.
---@param names string[] sorted option names
---@return table[] series { name, items }
---@return table<string, boolean> inSeries
function Menu.series(names)
    local groups, order = {}, {}
    for _, name in ipairs(names) do
        local prefix, num = name:match('^(.-)_?(%d+)$')
        if prefix and prefix ~= '' then
            local g = groups[prefix]
            if not g then
                g = { name = prefix, list = {} }
                groups[prefix] = g
                order[#order + 1] = g
            end
            g.list[#g.list + 1] = { name = name, n = tonumber(num) }
        end
    end
    local out, inSeries = {}, {}
    for _, g in ipairs(order) do
        if #g.list >= 3 then
            table.sort(g.list, function(a, b)
                if a.n ~= b.n then
                    return a.n < b.n
                end
                return a.name < b.name
            end)
            local items = {}
            for i, item in ipairs(g.list) do
                items[i] = item.name
                inSeries[item.name] = true
            end
            out[#out + 1] = { name = g.name, items = items }
        end
    end
    return out, inSeries
end

local function tintsOf(entry)
    local out = {}
    for _, name in ipairs(U().sortedKeys(entry.tints)) do
        local t = entry.tints[name]
        out[#out + 1] = { name = name, min = t.min, max = t.max, default = t.default }
    end
    return out
end

local function variantsOf(entry)
    local out = {}
    for _, name in ipairs(U().sortedKeys(entry.variants)) do
        local group = entry.variants[name]
        out[#out + 1] = {
            name = name,
            default = group.default or false,
            values = U().sortedKeys(group.values),
            allowNone = group.default == nil,
            styles = U().copy(group.styles),
        }
    end
    return out
end

---@return table[] series numbered options shown in one row
---@return table[] options the other ones
local function optionsOf(entry)
    local names = U().sortedKeys(entry.options)
    local series, inSeries = Menu.series(names)
    -- a series exists in the styles of its first item (the catalogue gives the same list to every item)
    for _, s in ipairs(series) do
        s.styles = U().copy(entry.options[s.items[1]].styles)
    end
    local options = {}
    for _, name in ipairs(names) do
        if not inSeries[name] then
            local o = entry.options[name]
            options[#options + 1] = { name = name, default = o.default == true, styles = U().copy(o.styles) }
        end
    end
    return series, options
end

local function exclusiveOf(entry)
    local out = {}
    for _, id in ipairs(entry.exclusiveWith) do
        local other = DisDevIpl.Catalogue.byId[id]
        out[#out + 1] = { id = id, name = other.name, enabled = S().isEnabled(other) }
    end
    return out
end

---Detail of an interior for the menu (docs/NUI.md 4.2). Never the names of the IPLs or entity sets.
---@param entry table
---@param src integer
---@return table
function Menu.detail(entry, src)
    local d = Menu.summary(entry)
    local styles, tint = entry.styles, entry.tint
    d.default = S().defaultEnabled(entry) == true
    d.switchable = S().switchable(entry)
    d.roomStays = DisDevIpl.Choices.roomStays(entry)
    d.partOf = entry.partOf and named({ entry.partOf })[1] or nil
    d.styles = styles and { default = styles.default, values = U().copy(styles.values) } or nil
    d.tint = tint and { min = tint.min, max = tint.max, default = tint.default } or nil
    d.tints = tintsOf(entry)
    d.variants = variantsOf(entry)
    d.series, d.options = optionsOf(entry)
    d.signage = entry.signage ~= nil
    d.signMax = DisDevIpl.Choices.MAX_SIGN
    d.exclusiveWith = exclusiveOf(entry)
    d.choices = S().effective(entry)
    d.canTeleport = Menu.canTeleport(src)
    return d
end

---State of one interior after a change: { id, summary, choices }.
---@param id string
---@return table|nil
function Menu.itemOf(id)
    local entry = DisDevIpl.Catalogue.byId[id]
    if not entry then
        return nil
    end
    return { id = id, summary = Menu.summary(entry), choices = S().effective(entry) }
end
