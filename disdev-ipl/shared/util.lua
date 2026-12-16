-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Small helpers shared by every file. No native here except in `Util.log` (print is plain Lua).

DisDevIpl = DisDevIpl or {}
local Util = DisDevIpl.Util or {}
DisDevIpl.Util = Util

Util.PREFIX = '[disdev-ipl]'
Util.VERSION = '1.0.0'

---Prints one console line with the resource prefix.
---@param fmt string
function Util.log(fmt, ...)
    print(('%s ' .. fmt):format(Util.PREFIX, ...))
end

Util.CLIP = 64 -- longest piece of a received value written in a console line or a cache key
Util.MAX_ONCE = 512 -- distinct "once" messages kept; further ones are hidden

---Any value as a short string, safe to log (cut to Util.CLIP characters).
---@param v any
---@param max? integer
---@return string
function Util.clip(v, max)
    local s = tostring(v)
    max = max or Util.CLIP
    if #s > max then
        return s:sub(1, max) .. '...'
    end
    return s
end

-- Messages printed once per session (same key = printed once), bounded.
local once, onceCount = {}, 0
---@param key string
---@param fmt string
function Util.logOnce(key, fmt, ...)
    if once[key] then
        return
    end
    if onceCount >= Util.MAX_ONCE then
        if onceCount == Util.MAX_ONCE then
            onceCount = onceCount + 1
            Util.log('too many distinct errors, further ones are hidden')
        end
        return
    end
    onceCount = onceCount + 1
    once[key] = true
    Util.log(fmt, ...)
end

---Deep copy of plain data (tables of strings, numbers, booleans). Depth is bounded.
---@param v any
---@param depth? integer
---@return any
function Util.copy(v, depth)
    if type(v) ~= 'table' then
        return v
    end
    depth = depth or 0
    if depth > 8 then
        return nil
    end
    local out = {}
    for k, x in pairs(v) do
        out[k] = Util.copy(x, depth + 1)
    end
    return out
end

---Keys of a table, sorted (strings first, then by value).
---@param t table
---@return any[]
function Util.sortedKeys(t)
    local keys = {}
    for k in pairs(t) do
        keys[#keys + 1] = k
    end
    table.sort(keys, function(a, b)
        return tostring(a) < tostring(b)
    end)
    return keys
end

---Number of entries of a table keyed by anything.
---@param t table|nil
---@return integer
function Util.count(t)
    local n = 0
    for _ in pairs(t or {}) do
        n = n + 1
    end
    return n
end

---Turns a list into a set.
---@param list any[]|nil
---@return table<any, boolean>
function Util.toSet(list)
    local set = {}
    for _, v in ipairs(list or {}) do
        set[v] = true
    end
    return set
end
