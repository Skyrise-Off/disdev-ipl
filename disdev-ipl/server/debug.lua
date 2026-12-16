-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Access to the debug tool (/ipldebug, client/debug.lua). The convar alone is not enough: the tool can teleport
-- into any interior, so the server also checks an ACE for each player and writes the answer in a player state bag
-- (server only, sv_stateBagStrictMode safe). /ipldebug is a server command: the ACE is read again at each use and
-- the answer goes back with the sub-command (client/debug.lua). The client also needs the convar.
--   setr disdev_ipl_debug true
--   add_ace group.admin command.ipldebug allow

DisDevIpl = DisDevIpl or {}
local ServerDebug = DisDevIpl.ServerDebug or {}
DisDevIpl.ServerDebug = ServerDebug

ServerDebug.CONVAR = 'disdev_ipl_debug'
ServerDebug.ACE = 'command.ipldebug'
ServerDebug.BAG_KEY = 'disdev-ipl:debug'

---Is the debug tool switched on by the server owner?
---@return boolean
function ServerDebug.enabled()
    return GetConvar(ServerDebug.CONVAR, 'false') == 'true'
end

---Writes the access of one player (true only with the convar and the ACE).
---@param src integer|string
---@return boolean allowed
function ServerDebug.grant(src)
    local n = tonumber(src)
    if not n or not GetPlayerName(n) then
        return false
    end
    local allowed = ServerDebug.enabled() and IsPlayerAceAllowed(tostring(n), ServerDebug.ACE) and true or false -- the native returns 1, not true
    Player(n).state:set(ServerDebug.BAG_KEY, allowed, true)
    return allowed
end

---At start: one console warning when the tool is on, then the access of the players already connected.
function ServerDebug.start()
    if not ServerDebug.enabled() then
        return
    end
    DisDevIpl.Util.log(
        'debug tool is on (%s): players with the ACE %s can teleport into any interior. Never leave it on a live server.',
        ServerDebug.CONVAR,
        ServerDebug.ACE
    )
    for _, src in ipairs(GetPlayers()) do
        ServerDebug.grant(src)
    end
end

AddEventHandler('playerJoining', function()
    ServerDebug.grant(source)
end)

ServerDebug.MAX_ARGS, ServerDebug.MAX_ARG_LEN = 3, 64 -- find <model> [radius]

---/ipldebug typed by a player. The access is read again at each use: the framework adds the admin group to the
---player (add_principal) after he joined, so the answer written at join time can be outdated. The checked answer
---and the sub-command go back to this player only.
---@param src integer
---@param args string[]
function ServerDebug.command(src, args)
    local n = tonumber(src)
    if not n or n <= 0 then
        DisDevIpl.Util.log('/ipldebug is a player command (in game)')
        return
    end
    local allowed = ServerDebug.grant(n)
    local clean = {}
    for i = 1, ServerDebug.MAX_ARGS do
        if type(args) == 'table' and type(args[i]) == 'string' then
            clean[i] = args[i]:sub(1, ServerDebug.MAX_ARG_LEN)
        end
    end
    TriggerClientEvent('disdev-ipl:debug', n, allowed, clean)
end

RegisterCommand('ipldebug', function(source, args)
    ServerDebug.command(source, args)
end, false)
