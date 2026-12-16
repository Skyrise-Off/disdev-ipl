-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- "The place where I stand" for the in-game menu (docs/NUI.md 7): the catalogue places at the player's position.
-- Comfort only: it gives no right (the server checks every request of the menu). Called once when the menu opens and
-- by the panel thread of client/menu.lua (500 ms, only while the panel is shown). Never runs while the menu is closed.
-- The public export GetInteriorAt is not changed (its 25 m fallback is for scripts, not for a panel).

DisDevIpl = DisDevIpl or {}
local Place = DisDevIpl.Place or {}
DisDevIpl.Place = Place

---Rank of a place in the list: active first, then available, then by name. Pure.
---@param a table { entry, active, available }
---@param b table
---@param outside boolean outside: the smallest radius first, after the state
---@return boolean
local function before(a, b, outside)
    if a.active ~= b.active then
        return a.active
    end
    if a.available ~= b.available then
        return a.available
    end
    if outside and a.entry.radius ~= b.entry.radius then
        return a.entry.radius < b.entry.radius
    end
    if a.entry.name ~= b.entry.name then
        return a.entry.name < b.entry.name
    end
    return a.entry.id < b.entry.id
end

---Orders candidate places and returns their ids. Pure (tested offline).
---@param candidates table[] { entry, active, available }
---@param outside boolean
---@return string[]
function Place.order(candidates, outside)
    table.sort(candidates, function(a, b)
        return before(a, b, outside)
    end)
    local ids = {}
    for i, c in ipairs(candidates) do
        ids[i] = c.entry.id
    end
    return ids
end

---Is the place usable on this client: known by the build and not left untouched by Config.Disabled?
---@param entry table
---@return boolean
local function available(entry)
    return DisDevIpl.Build.check(entry) and not DisDevIpl.Apply.global.x[entry.id]
end

---Catalogue ids at a position, ordered (first = the one the panel shows).
---Inside an interior: the places whose interior handle is the player's one. Outside: only places without an
---interior (map states, exteriors), never an interior seen from the street.
---@param pos table { x, y, z }
---@param handle integer interior of the player (GetInteriorFromEntity), 0 outside
---@return string[]
function Place.at(pos, handle)
    local Apply, Choices = DisDevIpl.Apply, DisDevIpl.Choices
    local candidates = {}
    for _, entry in pairs(DisDevIpl.Watcher.inside(pos.x, pos.y, pos.z)) do
        local keep
        if handle ~= 0 then
            keep = Apply.handleOf(entry) == handle
        else
            keep = not Choices.needsInterior(entry)
        end
        if keep then
            candidates[#candidates + 1] = {
                entry = entry,
                active = Apply.isPresent(entry),
                available = available(entry),
            }
        end
    end
    return Place.order(candidates, handle == 0)
end

---Catalogue ids where the player stands now.
---@return string[] ids
---@return integer handle interior of the player, 0 outside
function Place.here()
    local ped = PlayerPedId()
    local handle = GetInteriorFromEntity(ped)
    return Place.at(GetEntityCoords(ped), handle), handle
end

---Same list (same ids in the same order)? Pure.
---@param a string[]|nil
---@param b string[]|nil
---@return boolean
function Place.same(a, b)
    if a == nil or b == nil then
        return a == b
    end
    if #a ~= #b then
        return false
    end
    for i = 1, #a do
        if a[i] ~= b[i] then
            return false
        end
    end
    return true
end
