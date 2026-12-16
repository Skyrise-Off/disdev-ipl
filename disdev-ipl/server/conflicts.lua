-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Other IPL resources that load and style the same interiors. They are not stopped: a warning says to
-- keep only one of them. Custom MLOs are detected by each client (client/watcher.lua), never by the server.

DisDevIpl = DisDevIpl or {}
local Conflicts = DisDevIpl.Conflicts or {}
DisDevIpl.Conflicts = Conflicts

-- Known resources that manage the same interiors, by exact resource name (docs/catalogue-format.md). Only a warning:
-- a server may rename its folders, and custom MLOs are caught by the archetype check.
Conflicts.KNOWN = { 'bob74_ipl', 'fivem-ipl', 'ipl-loader', 'srp_ipl', 'online-interiors', 'ChopShopIPLs' }

Conflicts.running = Conflicts.running or {}

-- Names of the known IPL resources running now, for the debug panel of the clients (written by the server only).
Conflicts.BAG_KEY = 'disdev-ipl:others'

-- DisDev IPL replaces bob74_ipl: the two never run together.
Conflicts.REPLACED = 'bob74_ipl'

local function isRunning(name)
    local state = GetResourceState(name)
    return state == 'started' or state == 'starting'
end

local function warn(name)
    if name == Conflicts.REPLACED then
        DisDevIpl.Util.log('^1================================================================^7')
        DisDevIpl.Util.log('^1DisDev IPL replaces bob74_ipl: remove "ensure bob74_ipl" from your server.cfg.^7')
        DisDevIpl.Util.log('^1Both change the same interiors: never run them together.^7')
        DisDevIpl.Util.log('^1================================================================^7')
        return
    end
    DisDevIpl.Util.log('%s is also running: both will fight over the same interiors. Stop one of them.', name)
end

local function publish()
    GlobalState[Conflicts.BAG_KEY] = Conflicts.list()
end

---Looks for the known resources now. Returns how many run.
---@return integer
function Conflicts.scan()
    local n = 0
    for _, name in ipairs(Conflicts.KNOWN) do
        if isRunning(name) then
            Conflicts.running[name] = true
            n = n + 1
            warn(name)
        else
            Conflicts.running[name] = nil
        end
    end
    publish()
    return n
end

---Called when any resource starts: warns when it is a known IPL resource.
---@param name string
function Conflicts.onResourceStart(name)
    for _, known in ipairs(Conflicts.KNOWN) do
        if known == name and not Conflicts.running[name] then
            Conflicts.running[name] = true
            warn(name)
            publish()
        end
    end
end

---Called when any resource stops.
---@param name string
function Conflicts.onResourceStop(name)
    if Conflicts.running[name] then
        Conflicts.running[name] = nil
        publish()
    end
end

---Names of the known IPL resources running now, sorted.
---@return string[]
function Conflicts.list()
    return DisDevIpl.Util.sortedKeys(Conflicts.running)
end
