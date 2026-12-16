-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Client start: build, catalogue, grid, state bags, then the watcher. The client never sends anything to the server.

DisDevIpl = DisDevIpl or {}
local Client = DisDevIpl.Client or {}
DisDevIpl.Client = Client

Client.ready = false
Client.syncPlanned = false

---Brings the world in line with the state: IPLs of the whole catalogue, then the interiors the player is in.
function Client.sync()
    Client.syncPlanned = false
    if Client.ready then
        DisDevIpl.Apply.syncIpls()
        DisDevIpl.Watcher.invalidate()
    end
end

---Asks for one sync on the next tick: any number of changes in the same tick (state bags, previews) cost one.
function Client.requestSync()
    if not Client.syncPlanned then
        Client.syncPlanned = true
        SetTimeout(0, Client.sync)
    end
end

local function onChange()
    if Client.ready then
        Client.requestSync()
    end
end

Client.IPLS_PER_FRAME = 10 -- requests of the first sync between two frames

---First sync, spread over many frames. Done again when the server changed the state meanwhile (the second time, only
---the difference is requested).
local function firstSync()
    local Apply = DisDevIpl.Apply
    local requests = 0
    local function pace()
        requests = requests + 1
        if requests % Client.IPLS_PER_FRAME == 0 then
            Wait(0) -- slice: IPL requests of the start only
        end
    end
    local global, view
    repeat
        global, view = Apply.global, Apply.view
        Apply.syncIpls(pace)
    until global == Apply.global and view == Apply.view
end

function Client.start()
    DisDevIpl.Build.detect()
    DisDevIpl.Catalogue.load()
    DisDevIpl.Watcher.index(DisDevIpl.Catalogue.list)
    DisDevIpl.Apply.setGlobal(GlobalState[DisDevIpl.Apply.BAG_KEY])
    DisDevIpl.Apply.setView(LocalPlayer.state[DisDevIpl.Apply.VIEW_KEY])
    firstSync()
    Client.ready = true
    DisDevIpl.ClientApi.flush()
    DisDevIpl.Watcher.start()
end

-- Global state written by the server (every player, and players who join later)
AddStateBagChangeHandler(DisDevIpl.Apply.BAG_KEY, 'global', function(_, _, value)
    DisDevIpl.Apply.setGlobal(value)
    onChange()
end)

-- View of this player only (SetPlayerView)
AddStateBagChangeHandler(
    DisDevIpl.Apply.VIEW_KEY,
    ('player:%d'):format(GetPlayerServerId(PlayerId())),
    function(_, _, value)
        DisDevIpl.Apply.setView(value)
        onChange()
    end
)

-- Answer of the server command `ipl` run by this player (ACE command.ipl)
RegisterNetEvent('disdev-ipl:reply', function(text)
    if type(text) == 'string' then
        for line in text:gmatch('[^\n]+') do
            DisDevIpl.Util.log('%s', line)
        end
    end
end)

-- Stop: previews, threads, signs, objects, a running teleport and the panel end. The loaded IPLs stay (Apply.stop).
AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then
        return
    end
    DisDevIpl.Apply.stop()
    DisDevIpl.Watcher.stop()
    DisDevIpl.Signage.stopAll()
    DisDevIpl.Debug.stop()
    DisDevIpl.Specials.stopAll()
end)

CreateThread(Client.start)
