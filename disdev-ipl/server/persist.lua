-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Persistence in the resource KVP: one key per changed interior, no SQL.
--   key   disdev-ipl:i:<interior id>
--   value JSON { c = compact choices | nil, e = true|false|nil (enabled set by the console or the API) }
-- Bounded by the catalogue: only known ids are written; unknown or invalid keys are ignored when read.

DisDevIpl = DisDevIpl or {}
local Persist = DisDevIpl.Persist or {}
DisDevIpl.Persist = Persist

Persist.PREFIX = 'disdev-ipl:i:'
Persist.MAX_VALUE = 4096

---Writes (or deletes when `record` is nil or empty) the saved state of one interior.
---@param id string
---@param record { c: table|nil, e: boolean|nil }|nil
function Persist.save(id, record)
    local key = Persist.PREFIX .. id
    if not record or (record.c == nil and record.e == nil) then
        DeleteResourceKvp(key)
        return
    end
    local text = json.encode({ c = record.c, e = record.e })
    if #text > Persist.MAX_VALUE then
        DisDevIpl.Util.log('KVP value of "%s" too large, not saved', id)
        return
    end
    SetResourceKvp(key, text)
end

---Reads every saved interior. Returns `{ [id] = { c, e } }`; bad values are listed in `bad` (to be deleted).
---@return table<string, { c: table|nil, e: boolean|nil }> records
---@return string[] bad keys that do not hold a valid record
function Persist.readAll()
    local records, bad = {}, {}
    local handle = StartFindKvp(Persist.PREFIX)
    if handle == -1 then
        return records, bad
    end
    local count = 0
    repeat
        local key = FindKvp(handle)
        if key then
            count = count + 1
            local id = key:sub(#Persist.PREFIX + 1)
            local text = GetResourceKvpString(key)
            local ok, data = pcall(json.decode, text or '')
            if ok and type(data) == 'table' and (data.c == nil or type(data.c) == 'table') then
                local e = nil
                if type(data.e) == 'boolean' then
                    e = data.e
                end
                records[id] = { c = data.c, e = e }
            else
                bad[#bad + 1] = key
            end
        end
    until not key or count > 10000
    EndFindKvp(handle)
    return records, bad
end

---Deletes one KVP key (a bad or obsolete record).
---@param key string
function Persist.deleteKey(key)
    DeleteResourceKvp(key)
end
