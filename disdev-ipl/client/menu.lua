-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- In-game menu `/ipl` (docs/NUI.md), client side: opening, closing, callbacks of the page relayed to the server.
-- The client decides nothing: it shows what the server sends and relays the requests (server/menu.lua checks them).
-- Two modes (docs/NUI.md 7): `menu` (catalogue + detail) and `panel` (the place where the player stands, cursor mode
-- or look mode). Switching modes never tells the server: the admin stays in its "menu open" list until the real close.
-- Texts: client/menu_texts.lua; pictures: client/menu_pictures.lua; focus and panel: client/menu_panel.lua.

DisDevIpl = DisDevIpl or {}
local Menu = DisDevIpl.ClientMenu or {}
DisDevIpl.ClientMenu = Menu

Menu.TIMEOUT_MS = 5000 -- a request the server does not answer in time answers `timeout`
Menu.MAX_RID = 2147483647
Menu.MAX_SNIPPET_CHOICES = 8192 -- JSON size of the choices the page may send to `snippet`

Menu.isOpen = false
Menu.rid = 0
Menu.pending = {} -- [rid] = callback of the NUI waiting for the answer

-- Open / close ---------------------------------------------------------------------------------------------

---Answers every waiting callback (menu closed): they will never get a server answer.
local function dropPending(reason)
    local pending = Menu.pending
    Menu.pending = {}
    for _, cb in pairs(pending) do
        cb({ ok = false, reason = reason })
    end
end

---Closes the menu on this side: focus, pictures, waiting callbacks. `tellPage` sends `close` to the page.
---@param reason string
---@param tellPage boolean
function Menu.closeLocal(reason, tellPage)
    local wasOpen = Menu.isOpen
    Menu.isOpen = false
    Menu.stopPanel()
    Menu.mode, Menu.cursor, Menu.teleportTarget, Menu.typing = nil, true, nil, false
    Menu.applyFocus()
    Menu.releaseAll()
    dropPending(reason)
    if tellPage and wasOpen then
        SendNUIMessage({ action = 'close', data = { reason = reason } })
    end
end

---Snapshot received from the server: adds the pictures and the texts, then opens the page.
---@param snapshot table
function Menu.open(snapshot)
    if type(snapshot) ~= 'table' or type(snapshot.interiors) ~= 'table' then
        return
    end
    Menu.addPictures(snapshot.interiors)
    snapshot.lang, snapshot.strings = Menu.texts()
    snapshot.here = { ids = (DisDevIpl.Place.here()) } -- read once at the opening (chip "You are here")
    snapshot.key = Menu.keyLabel()
    Menu.failed = {} -- a texture streamed since the last opening gets another chance
    Menu.isOpen = true
    Menu.teleportTarget, Menu.typing = nil, false
    SendNUIMessage({ action = 'open', data = snapshot })
    Menu.showMenu()
end

-- Requests -------------------------------------------------------------------------------------------------

---Sends one request to the server and calls `cb` with the answer (or `timeout` after 5 s).
---@param action string
---@param data table
---@param cb function(answer)
function Menu.request(action, data, cb)
    if not Menu.isOpen then
        cb({ ok = false, reason = 'not_open' })
        return
    end
    Menu.rid = Menu.rid % Menu.MAX_RID + 1
    local rid = Menu.rid
    Menu.pending[rid] = cb
    TriggerServerEvent('disdev-ipl:menu:request', { rid = rid, action = action, data = data })
    SetTimeout(Menu.TIMEOUT_MS, function()
        local waiting = Menu.pending[rid]
        if waiting then
            Menu.pending[rid] = nil
            waiting({ ok = false, reason = 'timeout' })
        end
    end)
end

---Answer of the server: `data` fields go to the top of the NUI answer (docs/NUI.md 3).
---@param msg table
function Menu.onReply(msg)
    if type(msg) ~= 'table' or math.type(msg.rid) ~= 'integer' then
        return
    end
    local cb = Menu.pending[msg.rid]
    if not cb then
        return -- late answer (timeout already given) or menu closed
    end
    Menu.pending[msg.rid] = nil
    local out = type(msg.data) == 'table' and msg.data or {}
    out.ok = msg.ok == true
    out.revision = math.type(msg.revision) == 'integer' and msg.revision or nil
    if not out.ok then
        out.reason = type(msg.reason) == 'string' and msg.reason or 'error'
        out.detail = msg.detail
    end
    cb(out)
end

-- NUI callbacks --------------------------------------------------------------------------------------------

---Relays a callback of the page to the server. `shape` builds the request data from the body.
local function relay(name, action, shape, after)
    RegisterNUICallback(name, function(body, cb)
        local data = shape(type(body) == 'table' and body or {})
        Menu.request(action, data, function(answer)
            if answer.ok and after then
                after(answer)
            end
            cb(answer)
        end)
    end)
end

relay('getInterior', 'get', function(b)
    return { id = b.id }
end, function(answer)
    Menu.decorate(answer.interior)
end)

relay('apply', 'apply', function(b)
    return { id = b.id, patch = b.patch }
end, function(answer)
    Menu.addPictures({ answer.summary })
end)

relay('setEnabled', 'enable', function(b)
    return { id = b.id, on = b.on }
end, function(answer)
    Menu.addPictures({ answer.summary })
    Menu.addPictures(answer.turnedOff)
end)

relay('reset', 'reset', function(b)
    return { id = b.id }
end, function(answer)
    Menu.addPictures({ answer.summary })
end)

relay('resetAll', 'resetAll', function()
    return {}
end, function(answer)
    Menu.addPictures(answer.interiors)
end)

relay('undo', 'undo', function()
    return {}
end, function(answer)
    Menu.addPictures(answer.items)
end)

-- Teleport, checked by the server (debug convar + ACE, position of the catalogue). Accepted: no close any more, the
-- panel opens on the place once the screen fades in (docs/NUI.md 7.2).
RegisterNUICallback('teleport', function(body, cb)
    local id = type(body) == 'table' and body.id or nil
    Menu.request('teleport', { id = id }, function(answer)
        if answer.ok and type(id) == 'string' then
            Menu.expectTeleport(id)
        end
        cb(answer)
    end)
end)

-- Mode of the page: `panel` (with `id` = "Edit on the spot", refused when the player is not there) or `menu`.
-- Comfort only, no server call: the panel gives no right that the big menu does not have.
RegisterNUICallback('setMode', function(body, cb)
    if not Menu.isOpen then
        cb({ ok = false, reason = 'not_open' })
        return
    end
    body = type(body) == 'table' and body or {}
    local ids, handle = DisDevIpl.Place.here()
    if body.mode == 'panel' then
        if body.id ~= nil and not DisDevIpl.Util.toSet(ids)[body.id] then
            cb({ ok = false, reason = 'not_here' })
            return
        end
        Menu.teleportTarget = nil
        Menu.startPanel(ids, handle, nil)
        cb({ ok = true, here = { ids = ids } })
    elseif body.mode == 'menu' then
        Menu.teleportTarget = nil
        Menu.showMenu()
        cb({ ok = true, here = { ids = ids } })
    else
        cb({ ok = false, reason = 'error' })
    end
end)

---`body.on` when the page sent a boolean (false included), else nil.
---@param body any
---@return boolean|nil
function Menu.flag(body)
    if type(body) == 'table' and type(body.on) == 'boolean' then
        return body.on
    end
    return nil
end

-- Look mode (on = true): the game gets the keyboard and the mouse back (camera), the panel stays shown
RegisterNUICallback('look', function(body, cb)
    local on = Menu.flag(body)
    if not Menu.isOpen or Menu.mode ~= 'panel' or type(on) ~= 'boolean' then
        cb({ ok = false, reason = Menu.isOpen and 'error' or 'not_open' })
        return
    end
    cb({ ok = true })
    Menu.setCursor(not on, true)
end)

-- A text field of the page took (on = true) or lost the focus: in cursor mode of the panel the game stops or starts
-- again getting the keys (typing "z" must not walk). Big menu: kept, changes nothing (no game input there).
RegisterNUICallback('typing', function(body, cb)
    local on = Menu.flag(body)
    if not Menu.isOpen or type(on) ~= 'boolean' then
        cb({ ok = false, reason = Menu.isOpen and 'error' or 'not_open' })
        return
    end
    Menu.typing = on
    Menu.applyFocus()
    cb({ ok = true })
end)

---Code of a place for the page (client only, no server call). The choices sent by the page are checked first.
---@param body any { id, format, choices, enabled? }
---@return table answer { ok, text, empty } | { ok = false, reason }
function Menu.snippet(body)
    if not Menu.isOpen then
        return { ok = false, reason = 'not_open' }
    end
    if type(body) ~= 'table' then
        return { ok = false, reason = 'error' }
    end
    local entry = type(body.id) == 'string' and DisDevIpl.Catalogue.byId[body.id] or nil
    local choices = body.choices
    if not entry or not DisDevIpl.Snippet.FORMATS[body.format] or type(choices) ~= 'table' then
        return { ok = false, reason = 'error' }
    end
    local okSize, encoded = pcall(json.encode, choices)
    if not okSize or type(encoded) ~= 'string' or #encoded > Menu.MAX_SNIPPET_CHOICES then
        return { ok = false, reason = 'too_large' }
    end
    if not DisDevIpl.Choices.validate(entry, choices) then
        return { ok = false, reason = 'error' } -- text only: no detail to show
    end
    -- on/off state: the one the page shows (fresh after its own setEnabled), else the state bag (up to 250 ms late)
    local enabled = body.enabled
    if type(enabled) ~= 'boolean' then
        enabled = DisDevIpl.Apply.global.e[entry.id]
    end
    local okBuild, text, empty = pcall(DisDevIpl.Snippet.build, entry, body.format, choices, {
        enabled = enabled,
        byId = DisDevIpl.Catalogue.byId,
        name = Menu.englishName(entry.id),
    })
    if not okBuild or type(text) ~= 'string' then
        return { ok = false, reason = okBuild and type(empty) == 'string' and empty or 'error' }
    end
    return { ok = true, text = text, empty = empty == true }
end

RegisterNUICallback('snippet', function(body, cb)
    cb(Menu.snippet(body))
end)

RegisterNUICallback('close', function(_, cb)
    if Menu.isOpen then
        Menu.request('close', {}, function() end)
    end
    Menu.closeLocal('closed', false)
    cb({ ok = true })
end)

RegisterNUICallback('picture', function(body, cb)
    local ref = type(body) == 'table' and body.ref or nil
    CreateThread(function()
        cb(Menu.picture(ref))
    end)
end)

-- Server events --------------------------------------------------------------------------------------------

RegisterNetEvent('disdev-ipl:menu:open', function(snapshot)
    Menu.open(snapshot)
end)

RegisterNetEvent('disdev-ipl:menu:reply', function(msg)
    Menu.onReply(msg)
end)

RegisterNetEvent('disdev-ipl:menu:changed', function(msg)
    if not Menu.isOpen or type(msg) ~= 'table' then
        return
    end
    Menu.addPictures(msg.items)
    SendNUIMessage({ action = 'changed', data = msg })
end)

RegisterNetEvent('disdev-ipl:menu:close', function(msg)
    local reason = type(msg) == 'table' and type(msg.reason) == 'string' and msg.reason or 'no_access'
    Menu.closeLocal(reason, true)
end)

AddEventHandler('onResourceStop', function(name)
    if name == GetCurrentResourceName() and Menu.isOpen then
        Menu.closeLocal('stopped', true)
    end
end)
