-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Offline tests of disdev-ipl: data (tests/data.lua) and logic (tests/logic.lua). Run from the repository root with
-- Lua 5.4:
--   lua tests/run.lua
-- Exit code 0 when every test passes.

local root = (arg and arg[0] or ''):match('^(.*)[/\\]tests[/\\]') or '.'
local write = io.write
local Stubs = dofile(root .. '/tests/lib/stubs.lua')

local passed, failed = 0, 0
local t = { Stubs = Stubs }

function t.test(name, fn)
    local ok, err = pcall(fn)
    if ok then
        passed = passed + 1
    else
        failed = failed + 1
        write(('FAIL %s: %s\n'):format(name, tostring(err)))
    end
end

function t.check(cond, msg)
    if not cond then
        error(msg or 'check failed', 2)
    end
    return cond
end

function t.eq(a, b, msg)
    if a ~= b then
        error(('%sexpected %s, got %s'):format(msg and (msg .. ': ') or '', tostring(b), tostring(a)), 2)
    end
end

function t.note(text)
    write(text .. '\n')
end

dofile(root .. '/tests/data.lua')(t)
dofile(root .. '/tests/logic.lua')(t)
dofile(root .. '/tests/menu.lua')(t)
dofile(root .. '/tests/switch.lua')(t)

write(('%d passed, %d failed\n'):format(passed, failed))
os.exit(failed == 0 and 0 or 1)
