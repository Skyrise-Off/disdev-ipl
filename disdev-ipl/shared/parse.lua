-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Checked reading of the values of a data file. Each function returns a clean value or raises a short message
-- (`error(message, 0)`), caught once per place by shared/catalogue.lua. Pure, no native.

DisDevIpl = DisDevIpl or {}
local Parse = DisDevIpl.Parse or {}
DisDevIpl.Parse = Parse

Parse.MAX_GAME_NAME = 128 -- longest name of an IPL, an entity set or a special tag
Parse.MAX_KEY = 64 -- longest name of a variant, an option or a tint group

---Finite number?
---@param v any
---@return boolean
function Parse.isNumber(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge
end

---Value of an optional field, or nil when it is absent. JSON null arrives as nil with FiveM's json.decode; other
---decoders use a sentinel value.
---@param v any
---@return any
function Parse.optional(v)
    if not v or type(v) == 'userdata' or (json ~= nil and v == json.null) then
        return nil
    end
    return v
end

---Copy of a list of names (nil = empty list).
---@param v any
---@param what string field named in the error
---@return string[]
function Parse.names(v, what)
    if v == nil then
        return {}
    end
    if type(v) ~= 'table' then
        error(what .. ' must be a list of names', 0)
    end
    local out = {}
    for i, s in ipairs(v) do
        if type(s) ~= 'string' or s == '' or #s > Parse.MAX_GAME_NAME then
            error(('%s[%d] must be a name'):format(what, i), 0)
        end
        out[i] = s
    end
    return out
end

---List of at least `n` numbers.
---@param v any
---@param n integer
---@param what string field named in the error
---@return number[]
function Parse.numbers(v, n, what)
    local valid = type(v) == 'table' and #v >= n
    for i = 1, valid and n or 0 do
        valid = valid and Parse.isNumber(v[i])
    end
    if not valid then
        error(('%s must be a list of %d numbers'):format(what, n), 0)
    end
    return v
end

---Reads an object placed by the game script (docs/catalogue-format.md):
---`model@x,y,z,heading[,pitch,roll][~tint][#room]`.
---@param text string
---@return table|nil { key, model, x, y, z, heading, pitch, roll, tint?, room? } (key = the text itself)
function Parse.object(text)
    if type(text) ~= 'string' then
        return nil
    end
    local body, room = text:match('^([^#]+)#([%w_]+)$')
    body = body or text
    local rest, tint = body:match('^(.-)~(%d+)$')
    body = rest or body
    local model, nums = body:match('^([%w_]+)@([%d.,%-]+)$')
    if not model then
        return nil
    end
    local n = {}
    for v in (nums .. ','):gmatch('([^,]*),') do
        n[#n + 1] = tonumber(v)
        if not Parse.isNumber(n[#n]) then
            return nil
        end
    end
    if #n ~= 4 and #n ~= 6 then
        return nil
    end
    return {
        key = text,
        model = model,
        x = n[1],
        y = n[2],
        z = n[3],
        heading = n[4],
        pitch = n[5] or 0.0,
        roll = n[6] or 0.0,
        tint = tint and tonumber(tint) or nil,
        room = room,
    }
end

-- Object lists already parsed, built by shared/yacht.lua, never read from a data file (weak keys).
local parsed = setmetatable({}, { __mode = 'k' })

---Marks a list of parsed objects: Parse.objects returns it as it is (parsing the ~5900 objects of the yachts again
---was most of the start time).
---@param list table[]
---@return table[] list
function Parse.markParsed(list)
    parsed[list] = true
    return list
end

---Objects of an option or a variant value.
---@param v any list of texts, or a list marked by Parse.markParsed
---@param what string field named in the error
---@return table[]
function Parse.objects(v, what)
    if type(v) == 'table' and parsed[v] then
        return v
    end
    local out = {}
    for i, text in ipairs(Parse.names(Parse.optional(v), what)) do
        local o = Parse.object(text)
        if not o then
            error(('%s[%d] must be model@x,y,z,heading[,pitch,roll][~tint][#room]'):format(what, i), 0)
        end
        out[i] = o
    end
    return out
end
