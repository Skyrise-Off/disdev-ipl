-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Small JSON reader and writer for the offline tests (FiveM gives `json` in game). null reads as nil.

local Json = {}

local function skip(s, i)
    local _, e = s:find('^[ \t\r\n]*', i)
    return e + 1
end

local decodeValue

local escapes = { ['"'] = '"', ['\\'] = '\\', ['/'] = '/', b = '\b', f = '\f', n = '\n', r = '\r', t = '\t' }

local function decodeString(s, i)
    local out, j = {}, i + 1
    while true do
        local c = s:sub(j, j)
        if c == '' then
            error('unterminated string at ' .. i)
        elseif c == '"' then
            return table.concat(out), j + 1
        elseif c == '\\' then
            local n = s:sub(j + 1, j + 1)
            if n == 'u' then
                local code = tonumber(s:sub(j + 2, j + 5), 16)
                if not code then
                    error('bad \\u escape at ' .. j)
                end
                out[#out + 1] = utf8.char(code)
                j = j + 6
            elseif escapes[n] then
                out[#out + 1] = escapes[n]
                j = j + 2
            else
                error('bad escape at ' .. j)
            end
        else
            out[#out + 1] = c
            j = j + 1
        end
    end
end

function decodeValue(s, i)
    i = skip(s, i)
    local c = s:sub(i, i)
    if c == '{' then
        local obj = {}
        i = skip(s, i + 1)
        if s:sub(i, i) == '}' then
            return obj, i + 1
        end
        while true do
            if s:sub(i, i) ~= '"' then
                error('expected key at ' .. i)
            end
            local k
            k, i = decodeString(s, i)
            i = skip(s, i)
            if s:sub(i, i) ~= ':' then
                error('expected : at ' .. i)
            end
            local v
            v, i = decodeValue(s, i + 1)
            obj[k] = v
            i = skip(s, i)
            local d = s:sub(i, i)
            if d == '}' then
                return obj, i + 1
            elseif d ~= ',' then
                error('expected , or } at ' .. i)
            end
            i = skip(s, i + 1)
        end
    elseif c == '[' then
        local arr, n = {}, 0
        i = skip(s, i + 1)
        if s:sub(i, i) == ']' then
            return arr, i + 1
        end
        while true do
            local v
            v, i = decodeValue(s, i)
            n = n + 1
            arr[n] = v
            i = skip(s, i)
            local d = s:sub(i, i)
            if d == ']' then
                return arr, i + 1
            elseif d ~= ',' then
                error('expected , or ] at ' .. i)
            end
            i = i + 1
        end
    elseif c == '"' then
        return decodeString(s, i)
    elseif s:sub(i, i + 3) == 'true' then
        return true, i + 4
    elseif s:sub(i, i + 4) == 'false' then
        return false, i + 5
    elseif s:sub(i, i + 3) == 'null' then
        return nil, i + 4
    else
        local num = s:match('^-?%d+%.?%d*[eE]?[-+]?%d*', i)
        if not num or num == '' then
            error('unexpected character at ' .. i)
        end
        return math.tointeger(tonumber(num)) or tonumber(num), i + #num
    end
end

---@param s string
---@return any
function Json.decode(s)
    local v, i = decodeValue(s, 1)
    i = skip(s, i)
    if i <= #s then
        error('trailing characters at ' .. i)
    end
    return v
end

local function encode(v, out)
    local t = type(v)
    if t == 'nil' then
        out[#out + 1] = 'null'
    elseif t == 'boolean' then
        out[#out + 1] = tostring(v)
    elseif t == 'number' then
        out[#out + 1] = math.type(v) == 'integer' and tostring(v) or ('%.17g'):format(v)
    elseif t == 'string' then
        out[#out + 1] = '"'
            .. v:gsub('[%c"\\]', function(c)
                return ('\\u%04x'):format(c:byte())
            end)
            .. '"'
    elseif t == 'table' then
        if #v > 0 or next(v) == nil then
            out[#out + 1] = '['
            for i, x in ipairs(v) do
                if i > 1 then
                    out[#out + 1] = ','
                end
                encode(x, out)
            end
            out[#out + 1] = ']'
        else
            out[#out + 1] = '{'
            local first = true
            for k, x in pairs(v) do
                if not first then
                    out[#out + 1] = ','
                end
                first = false
                encode(tostring(k), out)
                out[#out + 1] = ':'
                encode(x, out)
            end
            out[#out + 1] = '}'
        end
    else
        error('cannot encode ' .. t)
    end
end

---@param v any
---@return string
function Json.encode(v)
    local out = {}
    encode(v, out)
    return table.concat(out)
end

return Json
