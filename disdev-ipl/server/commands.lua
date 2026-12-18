-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Server command `ipl`. Restricted: ACE `command.ipl` (the server console is always allowed).
--   ipl info | ipl list [family] | ipl style <id> <style> | ipl tint <id> [group] <n>
--   ipl variant <id> <group> <value|none> | ipl option <id> <option> on|off
--   ipl enable <id> | ipl disable <id> | ipl reset <id|all>
-- Each command checks its values and answers one line. A player allowed by ACE gets the answer in the F8 console.
-- `/ipl` with no argument typed by a player opens the in-game menu (server/menu.lua); in the console it prints the usage.

DisDevIpl = DisDevIpl or {}
local Commands = DisDevIpl.Commands or {}
DisDevIpl.Commands = Commands

local USAGE = 'usage: ipl info | list [family] | style <id> <style> | tint <id> [group] <n>'
    .. ' | variant <id> <group> <value|none> | option <id> <option> on|off'
    .. ' | enable <id> | disable <id> | reset <id|all>'

local REASONS = {
    unknown_interior = 'unknown interior "%s" (see ipl list)',
    needs_build = '"%s" needs a newer game build',
    enhanced_only = '"%s" exists only on GTA V Enhanced',
    disabled = '"%s" is in Config.Disabled',
    not_switchable = '"%s" is always part of the map: there is nothing to switch on or off',
}

---Text of a refusal.
---@return string
function Commands.reasonText(id, reason, detail)
    if reason == 'invalid_choice' then
        return tostring(detail)
    end
    if reason == 'needs_build' then
        return ('"%s" needs game build %s (sv_enforceGameBuild %s+)'):format(id, tostring(detail), tostring(detail))
    end
    if reason == 'not_switchable' and detail then
        return ('"%s" comes with "%s": switch that one on or off'):format(tostring(id), tostring(detail))
    end
    return (REASONS[reason] or ('"%s": ' .. tostring(reason))):format(tostring(id))
end

local function result(id, ok, reason, detail, success)
    if ok then
        return success
    end
    return Commands.reasonText(id, reason, detail)
end

Commands.MAX_SKIPPED, Commands.MAX_ERRORS = 50, 20 -- lines of `ipl info`

local function addSkipped(lines)
    local skipped = DisDevIpl.State.skipped or {}
    for i, id in ipairs(DisDevIpl.Util.sortedKeys(skipped)) do
        if i > Commands.MAX_SKIPPED then
            lines[#lines + 1] = ('  ... and %d more skipped'):format(
                DisDevIpl.Util.count(skipped) - Commands.MAX_SKIPPED
            )
            break
        end
        local s = skipped[id]
        lines[#lines + 1] = ('  skipped %s: %s'):format(id, Commands.reasonText(id, s.reason, s.build))
    end
end

local function addOthers(lines)
    local others = DisDevIpl.Conflicts.list()
    lines[#lines + 1] = ('other IPL resources running: %s'):format(#others > 0 and table.concat(others, ', ') or 'none')
    for _, name in ipairs(others) do
        if name == DisDevIpl.Conflicts.REPLACED then
            lines[#lines + 1] = 'DisDev IPL replaces bob74_ipl: remove "ensure bob74_ipl" from your server.cfg'
        end
    end
end

local function addErrors(lines)
    local errors = DisDevIpl.Catalogue.errors
    for i, err in ipairs(errors) do
        if i > Commands.MAX_ERRORS then
            lines[#lines + 1] = ('  ... and %d more catalogue errors'):format(#errors - Commands.MAX_ERRORS)
            break
        end
        lines[#lines + 1] = ('  catalogue error: %s'):format(err)
    end
end

---Lines of `ipl info`.
---@return string[]
function Commands.info()
    local S, B, C = DisDevIpl.State, DisDevIpl.Build, DisDevIpl.Catalogue
    local active = 0
    for _, entry in ipairs(C.list) do
        if S.usable(entry) and S.isEnabled(entry) then
            active = active + 1
        end
    end
    local lines = {
        ('version %s, build %d (%s), %d interiors in the catalogue, %d active'):format(
            DisDevIpl.Util.VERSION,
            B.number,
            B.label(),
            #C.list,
            active
        ),
    }
    addSkipped(lines)
    for _, id in ipairs(DisDevIpl.Util.sortedKeys(S.untouched)) do
        lines[#lines + 1] = ('  untouched %s (Config.Disabled)'):format(id)
    end
    addOthers(lines)
    lines[#lines + 1] =
        'custom MLOs over a managed interior are detected by each client: it leaves that interior untouched'
    addErrors(lines)
    return lines
end

---Lines of `ipl list [family]`.
---@return string[]
function Commands.list(family)
    local S = DisDevIpl.State
    local lines = {}
    for _, entry in ipairs(DisDevIpl.Catalogue.list) do
        if not family or entry.family == family then
            local ok, reason = S.usable(entry)
            local state = not ok and reason or (S.isEnabled(entry) and 'on' or 'off')
            local style = S.style(entry)
            lines[#lines + 1] = ('%s [%s]%s'):format(entry.id, state, style and (' style ' .. style) or '')
        end
    end
    if #lines == 0 then
        lines[1] = family and ('no interior in family "%s"'):format(family) or 'the catalogue is empty'
    end
    return lines
end

---Changes the choices of one interior and answers one line.
local function setStyle(id, choices, success)
    local ok, reason, detail = DisDevIpl.State.setStyle(id, choices)
    local entry = ok and DisDevIpl.Catalogue.byId[id]
    if entry and not DisDevIpl.State.isEnabled(entry) then
        success = success .. (' (the place is off: ipl enable %s shows it)'):format(id)
    end
    return { result(id, ok, reason, detail, ('%s: %s'):format(id, success)) }
end

local function setEnabled(id, on)
    local ok, reason, detail = DisDevIpl.State.setEnabled(id, on)
    return { result(id, ok, reason, detail, ('%s: %s'):format(id, on and 'enabled' or 'disabled')) }
end

-- Sub-commands: each one returns the lines to print, or nil when an argument is missing (the usage is shown)
local SUBS = {}

function SUBS.info()
    return Commands.info()
end

function SUBS.list(family)
    return Commands.list(family)
end

function SUBS.style(id, style)
    return id and style and setStyle(id, { style = style }, 'style ' .. style)
end

-- ipl tint <id> <n> (main tint) or ipl tint <id> <group> <n>
function SUBS.tint(id, first, second)
    if not id or not first then
        return nil
    end
    local group = second and first or nil
    local value = second or first
    local n = math.tointeger(tonumber(value)) or value
    if group then
        return setStyle(id, { tints = { [group] = n } }, ('tint %s %s'):format(group, value))
    end
    return setStyle(id, { tint = n }, 'tint ' .. value)
end

function SUBS.variant(id, group, value)
    if not id or not group or not value then
        return nil
    end
    local choice = value ~= 'none' and value or false
    return setStyle(id, { variants = { [group] = choice } }, ('variant %s %s'):format(group, value))
end

function SUBS.option(id, option, value)
    if not id or not option or (value ~= 'on' and value ~= 'off') then
        return nil
    end
    return setStyle(id, { options = { [option] = value == 'on' } }, ('option %s %s'):format(option, value))
end

function SUBS.enable(id)
    return id and setEnabled(id, true)
end

function SUBS.disable(id)
    return id and setEnabled(id, false)
end

function SUBS.reset(id)
    if id == 'all' then
        DisDevIpl.State.resetAll()
        return { 'every console and API change removed' }
    elseif id then
        local ok, reason = DisDevIpl.State.resetStyle(id)
        return { result(id, ok, reason, nil, ('%s: back to its default'):format(id)) }
    end
end

---Runs one command. Returns the lines to print.
---@param args string[]
---@return string[]
function Commands.run(args)
    local run = SUBS[args[1] or '']
    return run and run(args[2], args[3], args[4]) or { USAGE }
end

Commands.REPLY_LINES = 50 -- lines per network event when a player runs the command (ipl list = one line per place)
Commands.NOT_READY = 'still loading the catalogue (a second or two after a start): try again'

RegisterCommand('ipl', function(source, args)
    if source ~= 0 and (type(args) ~= 'table' or #args == 0) then
        DisDevIpl.Menu.openFor(source)
        return
    end
    -- the catalogue loads in slices for a second or two after a start (shared/catalogue.lua)
    local lines = DisDevIpl.State.ready and Commands.run(args) or { Commands.NOT_READY }
    if source == 0 then
        for _, line in ipairs(lines) do
            DisDevIpl.Util.log('%s', line)
        end
        return
    end
    for i = 1, #lines, Commands.REPLY_LINES do
        local last = math.min(i + Commands.REPLY_LINES - 1, #lines)
        TriggerClientEvent('disdev-ipl:reply', source, table.concat(lines, '\n', i, last))
    end
end, true)
