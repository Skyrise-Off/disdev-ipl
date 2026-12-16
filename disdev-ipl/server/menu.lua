-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- In-game menu `/ipl` (docs/NUI.md), server side: opening, checks of each request, changes pushed to the other admins.
-- What it shows: server/menu_view.lua; what it does: server/menu_actions.lua. One more client of the state, like the console:
-- every change goes through DisDevIpl.Api (same checks, same refusals, same console lines).
--   server -> client  disdev-ipl:menu:open    (latent) snapshot of the catalogue, after the restricted command
--   client -> server  disdev-ipl:menu:request { rid, action, data }
--   server -> client  disdev-ipl:menu:reply   { rid, ok, reason, detail, data }
--   server -> clients disdev-ipl:menu:changed { by, items } to the other admins with the menu open
--   server -> client  disdev-ipl:menu:close   { reason }
-- Each request is checked again: ACE command.ipl, menu open for this player, 8 actions per 2 s, 8 KB at most,
-- values checked against the catalogue (DisDevIpl.Choices). Nothing sent by the client is trusted.

DisDevIpl = DisDevIpl or {}
local Menu = DisDevIpl.Menu or {}
DisDevIpl.Menu = Menu

local function S()
    return DisDevIpl.State
end
local function U()
    return DisDevIpl.Util
end

Menu.ACE = 'command.ipl'
Menu.MAX_ACTIONS, Menu.WINDOW_MS = 8, 2000 -- actions per player per window
Menu.MAX_BYTES = 8192 -- largest request (JSON size of its data)
Menu.MAX_RID = 2147483647
Menu.CHANGED_MS = 250 -- changes of the same quarter of a second go to the other admins in one message
Menu.OPEN_BPS = 200000 -- speed of the latent snapshot (~30 KB: opens in well under a second)
Menu.LATENT_ITEMS = 20 -- a `changed` with more items than this goes latent (reset all)
Menu.REOPEN_MS = 1000 -- /ipl again while the menu is open and the last snapshot is younger: ignored

Menu.open = Menu.open or {} -- [src] = true: menu open
Menu.rate = Menu.rate or {} -- [src] = { times }
Menu.openedAt = Menu.openedAt or {} -- [src] = GetGameTimer() of the last snapshot sent
Menu.queued = Menu.queued or {} -- [id] = actor src (0 = console or a resource), waiting for the next `changed`
Menu.flushPlanned = false
Menu.actor = 0 -- player whose request is running (changes made meanwhile are his)

---Player still connected (numeric source with a name).
---@param src any
---@return integer|nil
local function player(src)
    local n = tonumber(src)
    if not n or n <= 0 or math.type(n) ~= 'integer' or not GetPlayerName(n) then
        return nil
    end
    return n
end

---Has the player the ACE of the menu (read again at each call)?
---@param src integer
---@return boolean
function Menu.allowed(src)
    return IsPlayerAceAllowed(tostring(src), Menu.ACE) and true or false -- the native returns 1, not true
end

---Rate limit: true when the action is allowed (8 per 2 s per player).
---@param src integer
---@return boolean
function Menu.hit(src)
    local now = GetGameTimer()
    local times = Menu.rate[src]
    if not times then
        times = {}
        Menu.rate[src] = times
    end
    local kept = {}
    for _, t in ipairs(times) do
        if now - t < Menu.WINDOW_MS then
            kept[#kept + 1] = t
        end
    end
    if #kept >= Menu.MAX_ACTIONS then
        Menu.rate[src] = kept
        return false
    end
    kept[#kept + 1] = now
    Menu.rate[src] = kept
    return true
end

---Forgets everything about a player (menu closed, access lost, player left).
---@param src integer
function Menu.forget(src)
    Menu.open[src] = nil
    Menu.undos[src] = nil
    Menu.openedAt[src] = nil
end

---Opens the menu for a player. Called by the restricted command `ipl` (FiveM checked command.ipl).
---@param src integer
---@return boolean opened
function Menu.openFor(src)
    local n = player(src)
    if not n then
        return false
    end
    if not S().ready then
        TriggerClientEvent('disdev-ipl:reply', n, 'the interiors are still loading, try again in a second')
        return false
    end
    local now = GetGameTimer()
    if Menu.open[n] and Menu.openedAt[n] and now - Menu.openedAt[n] < Menu.REOPEN_MS then
        return true -- the snapshot just sent is still on its way: no second one (spammed /ipl)
    end
    Menu.open[n] = true
    Menu.undos[n] = nil
    Menu.openedAt[n] = now
    TriggerLatentClientEvent('disdev-ipl:menu:open', n, Menu.OPEN_BPS, Menu.snapshot(n))
    return true
end

-- Changes pushed to the other admins -----------------------------------------------------------------------

---Sends to an admin the changes made by the others.
---@param src integer
---@param items table[] from Menu.itemOf
---@param actors integer[] who made each change (0 = console or a resource)
local function pushTo(src, items, actors)
    local others, by = {}, nil
    for i, item in ipairs(items) do
        if actors[i] ~= src then
            others[#others + 1] = item
            if actors[i] ~= 0 then
                by = U().clip(GetPlayerName(actors[i]) or '?', 32)
            end
        end
    end
    if #others == 0 then
        return
    end
    local msg = { by = by, items = others, revision = S().changes or 0 }
    if #others > Menu.LATENT_ITEMS then
        -- big message (reset all): latent, so it never blocks the reliable channel of the player
        TriggerLatentClientEvent('disdev-ipl:menu:changed', src, Menu.OPEN_BPS, msg)
    else
        TriggerClientEvent('disdev-ipl:menu:changed', src, msg)
    end
end

---Access lost while the menu was open: forgets the player and closes his menu.
local function shut(src)
    Menu.forget(src)
    TriggerClientEvent('disdev-ipl:menu:close', src, { reason = 'no_access' })
end

---Sends the queued changes to the admins with the menu open, but not to the admin who made them.
function Menu.flushChanged()
    Menu.flushPlanned = false
    local queued = Menu.queued
    Menu.queued = {}
    local items, actors = {}, {}
    for _, id in ipairs(U().sortedKeys(queued)) do
        local item = Menu.itemOf(id)
        if item then
            items[#items + 1] = item
            actors[#items] = queued[id]
        end
    end
    if #items == 0 then
        return
    end
    for src in pairs(Menu.open) do
        if not player(src) then
            Menu.forget(src)
        elseif not Menu.allowed(src) then
            shut(src)
        else
            pushTo(src, items, actors)
        end
    end
end

---Listener of the state (State.notify): any change, from the menu, the console or the API.
---@param ids string[]
function Menu.onChanged(ids)
    if not next(Menu.open) then
        return -- nobody to tell: nothing kept
    end
    for _, id in ipairs(ids) do
        Menu.queued[id] = Menu.actor
        -- the places whose row depends on this one: told to everyone, its author included
        for _, other in ipairs(DisDevIpl.Catalogue.related(id)) do
            Menu.queued[other] = Menu.queued[other] or 0
        end
    end
    if not Menu.flushPlanned then
        Menu.flushPlanned = true
        SetTimeout(Menu.CHANGED_MS, Menu.flushChanged)
    end
end

-- Request channel ------------------------------------------------------------------------------------------

local function reply(src, rid, ok, reason, detail, data)
    TriggerClientEvent('disdev-ipl:menu:reply', src, {
        rid = rid,
        ok = ok == true,
        reason = reason,
        detail = type(detail) == 'string' and U().clip(detail, 300) or (type(detail) == 'number' and detail or nil),
        data = data or {},
        revision = S().changes or 0,
    })
end

---JSON size of a value, or nil when it cannot be measured (too deep, not plain data).
---@param v any
---@return integer|nil
local function sizeOf(v)
    local ok, text = pcall(json.encode, v)
    if not ok or type(text) ~= 'string' then
        return nil
    end
    return #text
end

---Checks made on an allowed player's request before it runs, in this order.
---@return table|nil data nil when refused
---@return string|nil reason
local function check(n, payload)
    if not Menu.hit(n) then
        return nil, 'too_fast'
    end
    local data = payload.data == nil and {} or payload.data
    local size = type(data) == 'table' and sizeOf(data) or nil
    if not size or size > Menu.MAX_BYTES then
        return nil, 'too_large'
    end
    if not Menu.open[n] then
        return nil, 'not_open'
    end
    if not S().ready then
        return nil, 'not_ready'
    end
    return data
end

---Runs a checked action and answers.
local function run(n, rid, action, data)
    Menu.actor = n
    local okCall, ok, reason, detail, out = pcall(Menu.Actions[action], n, data)
    Menu.actor = 0
    if not okCall then
        U().logOnce('menu|error|' .. action, 'menu: %s failed: %s', action, tostring(ok))
        return reply(n, rid, false, 'error')
    end
    reply(n, rid, ok, reason, detail, out)
end

---One request of the menu. Every check is made here, before anything changes.
---@param src any
---@param payload any
function Menu.request(src, payload)
    local n = player(src)
    if not n then
        return
    end
    local isTable = type(payload) == 'table'
    local rid = isTable and payload.rid or nil
    local validRid = math.type(rid) == 'integer' and rid >= 1 and rid <= Menu.MAX_RID
    -- close first: it only forgets, so it needs no access and is never rate limited (closing always works)
    if isTable and payload.action == 'close' then
        Menu.forget(n)
        if validRid then
            reply(n, rid, true)
        end
        return
    end
    -- access before anything else: a player without the ACE gets no console line and no work (no json.encode)
    if not Menu.allowed(n) then
        if Menu.open[n] then
            shut(n)
        end
        if validRid then
            reply(n, rid, false, 'no_access')
        end
        return
    end
    local action = isTable and payload.action or nil
    if not validRid or type(action) ~= 'string' or not Menu.Actions[action] then
        -- fixed text: the value comes from the client and never reaches the console
        U().logOnce('menu|unknown', 'menu: unknown request ignored')
        return
    end
    local data, reason = check(n, payload)
    if not data then
        return reply(n, rid, false, reason)
    end
    run(n, rid, action, data)
end

RegisterNetEvent('disdev-ipl:menu:request', function(payload)
    Menu.request(source, payload)
end)

AddEventHandler('playerDropped', function()
    local n = tonumber(source)
    if n then
        Menu.forget(n)
        Menu.rate[n] = nil
    end
end)

-- the state calls this listener after each change (get-or-create: the load order of the files does not matter)
DisDevIpl.State = DisDevIpl.State or {}
DisDevIpl.State.onChanged = Menu.onChanged
