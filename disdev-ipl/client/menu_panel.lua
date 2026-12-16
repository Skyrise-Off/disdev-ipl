-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Panel mode of the in-game menu (docs/NUI.md 7): the place where the player stands, while he is in it. NUI focus, key
-- of the panel, position check, end of a teleport.
-- Cursor mode of the panel keeps the game input (the player walks while the mouse works the page), except while a text
-- field of the page has the focus. Closed = zero cost: no thread, the key command of the panel does nothing.
-- Panel shown = one thread, 500 ms; panel in cursor mode = one more thread each frame (mouse controls disabled).

DisDevIpl = DisDevIpl or {}
local Menu = DisDevIpl.ClientMenu or {}
DisDevIpl.ClientMenu = Menu

Menu.PANEL_MS = 500 -- position check while the panel is shown
Menu.OUTSIDE_MS = 2000 -- outside an interior the places are looked for again this often (else on a new interior)
Menu.SAME_READS = 2 -- a new place is sent to the page after this many equal reads in a row (no blinking at a door)
Menu.PIN_MS_AFTER_TELEPORT = 3000 -- the place of a teleport is kept this long (the interior is still loading)
Menu.TELEPORT_WAIT_MS = 10000 -- the panel opens anyway if the end of the teleport is never heard
Menu.KEY_COMMAND = '+ipl_panel' -- key of the panel (RegisterKeyMapping, changed by each player in the FiveM keys)
Menu.KEY_RELEASE = '-ipl_panel'
Menu.KEY_DEFAULT = 'F3'
Menu.KEY_REPEAT_MS = 300 -- the key command ignores a switch the page made just before (both may hear one press)
-- Disabled each frame while the panel has the cursor and keeps the game input (docs/fivem/game-references/controls.md):
-- the mouse works the page, so it must not turn the camera, aim, shoot or pick a weapon; Esc and P must not open the
-- pause menu (Esc closes the page), T must not open the chat. Walking, sprint, jump and crouch stay with the player.
Menu.BLOCKED_CONTROLS = {
    1, -- INPUT_LOOK_LR
    2, -- INPUT_LOOK_UD
    5, -- INPUT_LOOK_LEFT_ONLY
    6, -- INPUT_LOOK_RIGHT_ONLY
    12, -- INPUT_WEAPON_WHEEL_UD
    13, -- INPUT_WEAPON_WHEEL_LR
    14, -- INPUT_WEAPON_WHEEL_NEXT
    15, -- INPUT_WEAPON_WHEEL_PREV
    16, -- INPUT_SELECT_NEXT_WEAPON
    17, -- INPUT_SELECT_PREV_WEAPON
    24, -- INPUT_ATTACK
    25, -- INPUT_AIM
    37, -- INPUT_SELECT_WEAPON (Tab, weapon wheel)
    66, -- INPUT_VEH_GUN_LR
    67, -- INPUT_VEH_GUN_UD
    68, -- INPUT_VEH_AIM
    69, -- INPUT_VEH_ATTACK
    70, -- INPUT_VEH_ATTACK2
    91, -- INPUT_VEH_PASSENGER_AIM
    92, -- INPUT_VEH_PASSENGER_ATTACK
    99, -- INPUT_VEH_SELECT_NEXT_WEAPON
    106, -- INPUT_VEH_MOUSE_CONTROL_OVERRIDE
    114, -- INPUT_VEH_FLY_ATTACK
    115, -- INPUT_VEH_FLY_SELECT_NEXT_WEAPON
    140, -- INPUT_MELEE_ATTACK_LIGHT
    141, -- INPUT_MELEE_ATTACK_HEAVY
    142, -- INPUT_MELEE_ATTACK_ALTERNATE
    199, -- INPUT_FRONTEND_PAUSE (P)
    200, -- INPUT_FRONTEND_PAUSE_ALTERNATE (Esc)
    245, -- INPUT_MP_TEXT_CHAT_ALL (T)
    257, -- INPUT_ATTACK2
    261, -- INPUT_PREV_WEAPON
    262, -- INPUT_NEXT_WEAPON
    263, -- INPUT_MELEE_ATTACK1
    264, -- INPUT_MELEE_ATTACK2
    322, -- INPUT_REPLAY_TOGGLE_TIMELINE (Esc)
}

Menu.mode = nil -- 'menu' | 'panel' while open
Menu.cursor = true -- panel: cursor mode (true) or look mode (false)
Menu.focused = false -- SetNuiFocus as last set
Menu.keep = false -- SetNuiFocusKeepInput as last set
Menu.typing = false -- a text field of the page has the focus (`typing` callback): the game gets no key then
Menu.guardAlive = false -- the thread that disables the mouse controls runs (panel in cursor mode only)
Menu.switchedAt = 0 -- game timer of the last cursor <-> look switch
Menu.panel = nil -- position check of the panel: { sent, read, count, handle, readAt, pinUntil }
Menu.panelAlive = false -- the panel thread runs: one at most, a panel started again reuses it
Menu.hidden = false -- panel hidden while the pause menu of the game is open
Menu.teleportTarget = nil -- id of an accepted teleport, until the player arrived
Menu.teleportGen = 0
Menu.lastTeleport = nil -- { id, at }: end of the last teleport heard

---Sets the NUI focus, each native called only when its value changes (docs/natives-cfx/SetNuiFocus.md,
---SetNuiFocusKeepInput.md). `keep` = the game still gets the keyboard and the mouse while the page has the cursor.
---@param on boolean
---@param keep boolean
local function setFocus(on, keep)
    keep = on and keep
    if Menu.focused ~= on then
        Menu.focused = on
        SetNuiFocus(on, on)
    end
    if Menu.keep ~= keep then
        Menu.keep = keep
        SetNuiFocusKeepInput(keep)
    end
end

---Label of the panel key for the page ("F3"), "" when the player has no key bound to it.
---The game answers "t_<key>" for a keyboard key.
---@return string
function Menu.keyLabel()
    local label = GetControlInstructionalButton(0, GetHashKey(Menu.KEY_COMMAND) | 0x80000000, true)
    return type(label) == 'string' and label:match('^t_(.+)$') or ''
end

---The panel has the cursor and the game input: the mouse controls of the game are disabled each frame.
---@return boolean
function Menu.guarding()
    return Menu.isOpen and Menu.mode == 'panel' and Menu.cursor
end

---Starts the thread that disables BLOCKED_CONTROLS each frame (DisableControlAction must run every frame,
---docs/natives-gta/PAD/DisableControlAction.md). It ends by itself when the panel loses the cursor or closes.
function Menu.startGuard()
    if Menu.guardAlive then
        return
    end
    Menu.guardAlive = true
    CreateThread(function()
        local controls = Menu.BLOCKED_CONTROLS
        while Menu.guarding() do
            for i = 1, #controls do
                DisableControlAction(0, controls[i], true)
            end
            Wait(0) -- frame: only while the panel has the cursor (Menu.guarding), DisableControlAction is per frame
        end
        Menu.guardAlive = false
    end)
end

---Focus for the current state: big menu = cursor only; panel in cursor mode = cursor + game input (none while
---typing); look mode or closed = no focus.
function Menu.applyFocus()
    local on = Menu.isOpen and Menu.cursor
    local panel = on and Menu.mode == 'panel'
    setFocus(on, panel and not Menu.typing)
    if panel then
        Menu.startGuard()
    end
end

---Cursor mode (the mouse works the page, the player still walks) or look mode (the game gets the keyboard and the
---mouse to turn the camera, the page stays).
---@param on boolean
---@param tellPage boolean send `focus` to the page
function Menu.setCursor(on, tellPage)
    Menu.cursor = on
    Menu.switchedAt = GetGameTimer()
    Menu.applyFocus()
    if tellPage then
        SendNUIMessage({ action = 'focus', data = { cursor = on, key = Menu.keyLabel() } })
    end
end

---Stops the position check of the panel (its thread ends on its next wake, unless a new panel starts first).
function Menu.stopPanel()
    Menu.panel = nil
    if Menu.hidden then
        Menu.hidden = false
        if Menu.isOpen then
            SendNUIMessage({ action = 'hud', data = { hidden = false } })
        end
    end
end

---One position check of the panel: pause menu, then the places where the player stands. A new list goes to the page
---after SAME_READS equal reads in a row; the place of a teleport is kept until `pinUntil`.
function Menu.panelTick()
    local p = Menu.panel
    if not p then
        return
    end
    local now = GetGameTimer()
    local paused = IsPauseMenuActive()
    if paused ~= Menu.hidden then
        Menu.hidden = paused
        SendNUIMessage({ action = 'hud', data = { hidden = paused } })
    end
    local ped = PlayerPedId()
    local handle = GetInteriorFromEntity(ped)
    local ids = p.read
    if ids == nil or handle ~= p.handle or (handle == 0 and now - p.readAt >= Menu.OUTSIDE_MS) then
        ids = DisDevIpl.Place.at(GetEntityCoords(ped), handle)
        p.handle, p.readAt = handle, now
    end
    if p.pinUntil and now < p.pinUntil then
        p.read, p.count = ids, 0
        return
    end
    p.pinUntil = nil
    p.count = DisDevIpl.Place.same(ids, p.read) and p.count + 1 or 1
    p.read = ids
    if p.count >= Menu.SAME_READS and not DisDevIpl.Place.same(ids, p.sent) then
        p.sent = ids
        Menu.demote(ids)
        SendNUIMessage({ action = 'here', data = { ids = ids } })
    end
end

---Shows the panel: cursor mode and the position check (one thread, PANEL_MS).
---@param ids string[] places the page shows now
---@param handle integer|nil interior of the player when `ids` was read (nil = read again at the first check)
---@param pinUntil integer|nil game timer until which `ids` is kept (after a teleport)
function Menu.startPanel(ids, handle, pinUntil)
    Menu.stopPanel()
    Menu.mode = 'panel'
    Menu.panel = {
        sent = ids,
        read = handle and ids or nil,
        count = Menu.SAME_READS,
        handle = handle,
        readAt = GetGameTimer(),
        pinUntil = pinUntil,
    }
    -- a running thread checks the new panel on its next wake
    if not Menu.panelAlive then
        Menu.panelAlive = true
        CreateThread(function()
            while Menu.isOpen and Menu.mode == 'panel' and Menu.panel do
                Wait(Menu.PANEL_MS) -- position check, only while the panel is shown
                if Menu.isOpen and Menu.mode == 'panel' and Menu.panel then
                    local ok, err = pcall(Menu.panelTick)
                    if not ok then
                        DisDevIpl.Util.logOnce('panel', 'panel check failed: %s', tostring(err))
                    end
                end
            end
            Menu.panelAlive = false
        end)
    end
    Menu.setCursor(true, false) -- cursor mode: also starts the controls guard (each frame, Menu.startGuard)
end

---Big menu: no thread, cursor mode.
function Menu.showMenu()
    Menu.stopPanel()
    Menu.mode = 'menu'
    Menu.setCursor(true, false)
end

---The accepted teleport ended (screen fading in): the panel shows the target place, kept PIN_MS_AFTER_TELEPORT.
---@param id string
function Menu.arrived(id)
    Menu.teleportTarget = nil
    if not Menu.isOpen then
        return
    end
    local ids = { id }
    Menu.startPanel(ids, nil, GetGameTimer() + Menu.PIN_MS_AFTER_TELEPORT)
    Menu.demote(ids)
    SendNUIMessage({ action = 'here', data = { ids = ids, pinned = true } })
end

---The server accepted a teleport: wait for its end (client/debug_teleport.lua), at most TELEPORT_WAIT_MS.
---@param id string
function Menu.expectTeleport(id)
    Menu.stopPanel()
    Menu.teleportTarget = id
    Menu.teleportGen = Menu.teleportGen + 1
    local last = Menu.lastTeleport
    if last and last.id == id and GetGameTimer() - last.at < 1000 then
        Menu.arrived(id) -- its end was heard before the answer of the server
        return
    end
    local gen = Menu.teleportGen
    SetTimeout(Menu.TELEPORT_WAIT_MS, function()
        if Menu.teleportTarget == id and Menu.teleportGen == gen then
            Menu.arrived(id)
        end
    end)
end

-- End of a teleport of the debug tool (client/debug_teleport.lua, local event): the panel follows an accepted teleport
AddEventHandler('disdev-ipl:teleported', function(id)
    if type(id) ~= 'string' then
        return
    end
    Menu.lastTeleport = { id = id, at = GetGameTimer() }
    if Menu.isOpen and Menu.teleportTarget == id then
        Menu.arrived(id)
    end
end)

-- A teleport found no floor at a place without entry point (client/debug_teleport.lua, local event): the player stayed where
-- he was, the big menu comes back with the reason
AddEventHandler('disdev-ipl:teleportFailed', function(id, text)
    if type(id) ~= 'string' or type(text) ~= 'string' or not Menu.isOpen then
        return
    end
    if Menu.teleportTarget == id then
        Menu.teleportTarget = nil
    end
    Menu.showMenu()
    SendNUIMessage({ action = 'teleportFailed', data = { id = id, text = text } })
end)

-- Key of the panel: cursor mode <-> look mode; nothing when the panel is not shown. In cursor mode the page also
-- listens to the key and calls `look`: a press heard by both switches once (KEY_REPEAT_MS).
RegisterCommand(Menu.KEY_COMMAND, function()
    if Menu.isOpen and Menu.mode == 'panel' and not IsPauseMenuActive() then
        if GetGameTimer() - Menu.switchedAt < Menu.KEY_REPEAT_MS then
            return
        end
        Menu.setCursor(not Menu.cursor, true)
    end
end, false)
RegisterCommand(Menu.KEY_RELEASE, function() end, false)
-- label in the language of the game when the resource starts
RegisterKeyMapping(
    Menu.KEY_COMMAND,
    Menu.text('keymap_panel') or 'Interiors: panel mouse',
    'keyboard',
    Menu.KEY_DEFAULT
)
SetTimeout(500, function()
    -- a key, not a command to type: hidden from the chat suggestions (no effect without a chat resource)
    TriggerEvent('chat:removeSuggestion', '/' .. Menu.KEY_COMMAND)
    TriggerEvent('chat:removeSuggestion', '/' .. Menu.KEY_RELEASE)
end)
