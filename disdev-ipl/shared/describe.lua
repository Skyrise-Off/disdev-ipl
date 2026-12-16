-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Public description of a place, the same fields on both sides: answers of the exports ListInteriors and GetInterior.
-- Copies only: a script that changes the answer never changes the catalogue.

DisDevIpl = DisDevIpl or {}
local Describe = DisDevIpl.Describe or {}
DisDevIpl.Describe = Describe

---Short description (one row of ListInteriors).
---@param entry table
---@param enabled boolean
---@param ok boolean usable here
---@param reason string|nil why not
---@param build integer|nil game build needed
---@return table
function Describe.summary(entry, enabled, ok, reason, build)
    return {
        id = entry.id,
        name = entry.name,
        family = entry.family,
        dlc = entry.dlc,
        group = entry.group,
        minBuild = entry.minBuild,
        enhancedOnly = entry.enhancedOnly,
        available = ok,
        reason = reason,
        needBuild = build,
        enabled = enabled,
        switchable = DisDevIpl.Choices.switchable(entry),
    }
end

---Adds the details of the catalogue to a short description (GetInterior).
---@param d table from Describe.summary
---@param entry table
---@return table d
function Describe.addDetails(d, entry)
    local copy = DisDevIpl.Util.copy
    local point = entry.entry
    d.coords = vector3(entry.coords.x, entry.coords.y, entry.coords.z)
    d.entry = point and vector4(point.x, point.y, point.z, point.w) or nil
    d.archetype = entry.archetype
    d.radius = entry.radius
    d.ipls = copy(entry.ipls)
    d.styles = entry.styles and { default = entry.styles.default, values = copy(entry.styles.values) } or nil
    d.styleSets = copy(entry.styleSets)
    d.tint = copy(entry.tint)
    d.tints = copy(entry.tints)
    d.variants = copy(entry.variants)
    d.options = copy(entry.options)
    d.partOf = entry.partOf
    return d
end

---Descriptions of the places that match a filter, in catalogue order.
---@param filter any { family?: string, dlc?: string, available?: boolean }
---@param summary fun(entry: table): table
---@return table[]
function Describe.list(filter, summary)
    filter = type(filter) == 'table' and filter or {}
    local out = {}
    for _, entry in ipairs(DisDevIpl.Catalogue.list) do
        if
            (filter.family == nil or filter.family == entry.family) and (filter.dlc == nil or filter.dlc == entry.dlc)
        then
            local d = summary(entry)
            if filter.available == nil or filter.available == d.available then
                out[#out + 1] = d
            end
        end
    end
    return out
end
