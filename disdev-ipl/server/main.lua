-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Server start: catalogue, build, state, then one summary line. No network event from the clients.

DisDevIpl = DisDevIpl or {}
local Server = DisDevIpl.Server or {}
DisDevIpl.Server = Server

---Summary line printed at start.
---@param summary table from State.init
---@param conflicts integer other IPL resources running
---@return string
function Server.summaryLine(summary, conflicts)
    local B = DisDevIpl.Build
    local skipped, needBuild = 0, 0
    for _, s in pairs(summary.skipped) do
        skipped = skipped + 1
        if s.reason == 'needs_build' then
            needBuild = needBuild + 1
        end
    end
    local available = summary.interiors - skipped
    if needBuild > 0 then
        return ('%s ready: %d interiors on build %d (%s), %d need a newer build (sv_enforceGameBuild %d+). Details: ipl info'):format(
            DisDevIpl.Util.VERSION,
            available,
            B.number,
            B.label(),
            needBuild,
            summary.needBuild
        )
    end
    return ('%s ready: %d interiors on build %d (%s), %d skipped, %d conflicts.'):format(
        DisDevIpl.Util.VERSION,
        available,
        B.number,
        B.label(),
        skipped,
        conflicts
    )
end

function Server.start()
    DisDevIpl.Build.detect()
    DisDevIpl.Catalogue.load()
    local summary = DisDevIpl.State.init()
    local conflicts = DisDevIpl.Conflicts.scan()
    DisDevIpl.Util.log('%s', Server.summaryLine(summary, conflicts))
    local errors = #DisDevIpl.Catalogue.errors
    if errors > 0 then
        DisDevIpl.Util.log('%d catalogue entries could not be read and are left out. Details: ipl info', errors)
    end
    DisDevIpl.ServerDebug.start()
    DisDevIpl.Api.flush()
    TriggerEvent('disdev-ipl:ready')
end

AddEventHandler('playerDropped', function()
    DisDevIpl.State.dropPlayer(source)
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then
        DisDevIpl.Conflicts.onResourceStart(name)
    end
end)

AddEventHandler('onResourceStop', function(name)
    DisDevIpl.Conflicts.onResourceStop(name)
end)

CreateThread(Server.start)
