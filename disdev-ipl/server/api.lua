-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Server exports. Declared when the file loads; a call made before the state is ready is kept and run
-- as soon as it is (it then returns true, 'queued'). Every call is checked: an invalid one changes nothing.
--   exports['disdev-ipl']:SetStyle(id, choices, opts?)      -> true | false, reason, detail
--   exports['disdev-ipl']:GetStyle(id)                      -> effective choices | nil, reason
--   exports['disdev-ipl']:ResetStyle(id)                    -> true | false, reason
--   exports['disdev-ipl']:SetEnabled(id, state)             -> true | false, reason, detail
--   exports['disdev-ipl']:IsEnabled(id)                     -> boolean | nil, reason
--   exports['disdev-ipl']:SetPlayerView(src, id, choices?)  -> true | false, reason, detail (nil choices = clear)
--   exports['disdev-ipl']:ListInteriors(filter?)            -> { { id, name, family, dlc, minBuild, available, reason?, enabled } }
--   exports['disdev-ipl']:GetInterior(id)                   -> catalogue entry + state | nil, reason
--   exports['disdev-ipl']:SetPassage(open, opts?)           -> true | false, reason, detail
--     arcade: the fortune teller machine that hides the stairs to the basement, closed (false) or open (true), the
--     same for every player (shortcut of SetStyle(ARCADE, { variants = { passage = 'open' | 'closed' } })).
-- Reasons: unknown_interior, invalid_choice, needs_build (detail = build), enhanced_only, disabled, invalid_player,
-- too_many_views, not_switchable (SetEnabled on a place that is always part of the map; detail = id of the place it
-- follows, or nil). Local server event 'disdev-ipl:ready' when the state is ready (after each start of the resource).

DisDevIpl = DisDevIpl or {}
local Api = DisDevIpl.Api or {}
DisDevIpl.Api = Api

local function S()
    return DisDevIpl.State
end

-- whenReady(fn, ...) runs now or is kept until the state is ready; Api.flush is called by server/main.lua
local whenReady
whenReady, Api.flush = DisDevIpl.Queue.new(function()
    return S().ready
end)

local function readOpts(opts)
    if type(opts) == 'table' and opts.persist == false then
        return false
    end
    return true
end

---Console line for a refused call, once per call name, interior and reason.
---@return boolean ok, string|nil reason, any detail (unchanged)
local function report(name, id, ok, reason, detail)
    if not ok then
        local clip = DisDevIpl.Util.clip
        local text
        if reason == 'unknown_interior' then
            text = ('unknown interior "%s" (see ipl list)'):format(clip(id))
        elseif reason == 'invalid_choice' then
            text = clip(detail, 200)
        elseif reason == 'needs_build' then
            text = ('"%s" needs game build %s (sv_enforceGameBuild)'):format(clip(id), clip(detail))
        elseif reason == 'not_switchable' then
            text = DisDevIpl.Commands.reasonText(clip(id), reason, detail)
        else
            text = ('"%s": %s'):format(clip(id), clip(reason))
        end
        DisDevIpl.Util.logOnce(('%s|%s|%s|%s'):format(name, clip(id), clip(reason), text), '%s: %s', name, text)
    end
    return ok, reason, detail
end
Api.report = report

function Api.SetStyle(id, choices, opts)
    return report('SetStyle', id, whenReady(S().setStyle, id, choices, readOpts(opts)))
end

Api.ARCADE = 'casinoheist.arcade.main'

function Api.SetPassage(open, opts)
    if type(open) ~= 'boolean' then
        return report('SetPassage', Api.ARCADE, false, 'invalid_choice', 'open must be true or false')
    end
    local choices = { variants = { passage = open and 'open' or 'closed' } }
    return report('SetPassage', Api.ARCADE, whenReady(S().setStyle, Api.ARCADE, choices, readOpts(opts)))
end

function Api.ResetStyle(id)
    return report('ResetStyle', id, whenReady(S().resetStyle, id))
end

function Api.SetEnabled(id, state, opts)
    return report('SetEnabled', id, whenReady(S().setEnabled, id, state, readOpts(opts)))
end

function Api.SetPlayerView(src, id, choices)
    return report('SetPlayerView', id, whenReady(S().setPlayerView, src, id, choices))
end

function Api.GetStyle(id)
    local entry, reason = S().find(id)
    if not entry then
        return nil, reason
    end
    return S().effective(entry)
end

function Api.IsEnabled(id)
    local entry, reason = S().find(id)
    if not entry then
        return nil, reason
    end
    return S().isEnabled(entry) and S().usable(entry) == true
end

---Short description of an interior, with its state for everyone.
local function summary(entry)
    local ok, reason, build = S().usable(entry)
    return DisDevIpl.Describe.summary(entry, S().isEnabled(entry) and ok, ok, reason, build)
end

---@param filter? { family?: string, dlc?: string, available?: boolean }
function Api.ListInteriors(filter)
    return DisDevIpl.Describe.list(filter, summary)
end

function Api.GetInterior(id)
    local entry, reason = S().find(id)
    if not entry then
        return nil, reason
    end
    local copy = DisDevIpl.Util.copy
    local d = DisDevIpl.Describe.addDetails(summary(entry), entry)
    d.default = entry.default
    d.archetypes = copy(entry.archetypes)
    d.exclusiveWith = copy(entry.exclusiveWith)
    d.signage = entry.signage ~= nil
    d.verified = entry.verified
    d.keptBy = S().keptBy(entry)
    d.choices = S().effective(entry)
    return d
end

for _, name in ipairs({
    'SetStyle',
    'GetStyle',
    'ResetStyle',
    'SetEnabled',
    'IsEnabled',
    'SetPlayerView',
    'ListInteriors',
    'GetInterior',
    'SetPassage',
}) do
    exports(name, Api[name])
end
