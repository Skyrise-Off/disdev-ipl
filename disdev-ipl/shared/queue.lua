-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Calls of the exports made before the resource is ready (the catalogue loads for a second or two): kept, then run
-- in order. Used by server/api.lua and client/api.lua.

DisDevIpl = DisDevIpl or {}
local Queue = DisDevIpl.Queue or {}
DisDevIpl.Queue = Queue

Queue.MAX_CALLS = 256

---@param isReady fun(): any
---@return fun(fn: function, ...: any): any ... run runs `fn(...)` now, or keeps it and answers `true, 'queued'`
---@return fun() flush runs the calls kept
function Queue.new(isReady)
    local calls = {}
    local function run(fn, ...)
        if isReady() then
            return fn(...)
        end
        if #calls >= Queue.MAX_CALLS then
            return false, 'not_ready'
        end
        calls[#calls + 1] = table.pack(fn, ...)
        return true, 'queued'
    end
    local function flush()
        local kept = calls
        calls = {}
        for _, call in ipairs(kept) do
            local ok, err = pcall(call[1], table.unpack(call, 2, call.n))
            if not ok then
                DisDevIpl.Util.log('queued call failed: %s', tostring(err))
            end
        end
    end
    return run, flush
end
