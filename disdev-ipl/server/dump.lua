-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Receives /ipldebug dump (client/dump.lua) and writes it in the server console. Debug tool only: the access
-- (convar AND ACE) is read again for each dump, one dump per player every COOLDOWN_MS, and every line is checked
-- (type, count, length, printable characters only) so the event can never flood or forge the console.

DisDevIpl = DisDevIpl or {}
local ServerDump = DisDevIpl.ServerDump or {}
DisDevIpl.ServerDump = ServerDump

ServerDump.EVENT = 'disdev-ipl:dump'
ServerDump.MAX_LINES = 300
ServerDump.MAX_LEN = 300
ServerDump.COOLDOWN_MS = 5000
ServerDump.last = ServerDump.last or {} -- [src] = game timer of the last dump

---Cleans one received line: string only, cut, control characters and colour codes removed. nil when unusable.
---Pure (tested offline).
---@param v any
---@return string|nil
function ServerDump.clean(v)
    if type(v) ~= 'string' then
        return nil
    end
    local s = v:sub(1, ServerDump.MAX_LEN):gsub('[%c]', ' '):gsub('%^', '')
    return s
end

---Checks a received dump. Returns the clean lines, or nil when the value is not a list of strings.
---Pure (tested offline).
---@param lines any
---@return string[]|nil
function ServerDump.check(lines)
    if type(lines) ~= 'table' then
        return nil
    end
    local out = {}
    for i = 1, math.min(#lines, ServerDump.MAX_LINES) do
        local s = ServerDump.clean(lines[i])
        if s then
            out[#out + 1] = s
        end
    end
    return out
end

RegisterNetEvent(ServerDump.EVENT, function(lines)
    local src = source
    if not DisDevIpl.ServerDebug.grant(src) then
        return
    end
    local now = GetGameTimer()
    if ServerDump.last[src] and now - ServerDump.last[src] < ServerDump.COOLDOWN_MS then
        return
    end
    ServerDump.last[src] = now
    local clean = ServerDump.check(lines)
    if not clean then
        return
    end
    local who = DisDevIpl.Util.clip(GetPlayerName(src) or src, 32)
    DisDevIpl.Util.log('---- /ipldebug dump from %s (%d lines) ----', who, #clean)
    for _, line in ipairs(clean) do
        print('[disdev-ipl dump] ' .. line)
    end
    DisDevIpl.Util.log('---- end of the dump ----')
end)

---Server console only: `ipldump <player id> [place id]` asks that player's game for a dump (same as him typing
---/ipldebug dump [place id]), when he has the debug access. Lets the team read the state without asking him to type.
RegisterCommand('ipldump', function(src, args)
    if src ~= 0 then
        return
    end
    local n = tonumber(args[1])
    if not n or not GetPlayerName(n) then
        DisDevIpl.Util.log('usage: ipldump <player id> [place id]')
        return
    end
    if not DisDevIpl.ServerDebug.grant(n) then
        DisDevIpl.Util.log('player %d has no debug access (convar and ACE command.ipldebug)', n)
        return
    end
    local id = type(args[2]) == 'string' and args[2]:sub(1, DisDevIpl.ServerDebug.MAX_ARG_LEN) or nil
    TriggerClientEvent('disdev-ipl:debug', n, true, { 'dump', id })
end, true)

AddEventHandler('playerDropped', function()
    ServerDump.last[source] = nil
end)
