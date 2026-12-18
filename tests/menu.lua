-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- In-game menu /ipl (docs/NUI.md): server checks of every request, undo, changes pushed to the other admins,
-- client relay, NUI focus and game pictures. Real files of the resource against the fakes of tests/lib/stubs.lua.

return function(t)
    local Stubs = t.Stubs
    local test, check, eq = t.test, t.check, t.eq

    local OFFICE, PILLBOX, DESTROYED, BUNKER, G9 =
        'executive.office.arcadius',
        'world.hospital.pillbox',
        'world.hospital.pillbox_destroyed',
        'gunrunning.bunker.interior',
        'enhanced.garage.sample'
    local ADMIN = 'command.ipl'

    local function files(extra)
        local f = Stubs.sampleFiles()
        f['locales/en.json'] = Stubs.readFile(Stubs.resource .. '/locales/en.json')
        f['locales/fr.json'] = Stubs.readFile(Stubs.resource .. '/locales/fr.json')
        for k, v in pairs(extra or {}) do
            f[k] = v
        end
        return f
    end

    local function server(opts)
        opts = opts or {}
        opts.files = opts.files or files()
        opts.build = opts.build or 3889
        opts.aces = opts.aces or { [1] = ADMIN, [2] = ADMIN }
        local w = Stubs.env('server', opts)
        Stubs.runThreads()
        return w
    end

    local function events(w, name, target)
        local out = {}
        for _, ev in ipairs(w.clientEvents) do
            if ev.name == name and (target == nil or ev.target == target) then
                out[#out + 1] = ev
            end
        end
        return out
    end

    local rid = 0
    ---Sends one request as player `src`; returns the reply (nil when the request was ignored).
    local function req(w, src, action, data, forceRid)
        rid = rid + 1
        local before = #w.clientEvents
        _G.source = src
        w.netEvents['disdev-ipl:menu:request']({ rid = forceRid or rid, action = action, data = data })
        _G.source = nil
        for i = #w.clientEvents, before + 1, -1 do
            local ev = w.clientEvents[i]
            if ev.name == 'disdev-ipl:menu:reply' and ev.target == src then
                return ev.args[1]
            end
        end
        return nil
    end

    local function open(w, src)
        w.commands.ipl.fn(src, {})
    end

    -- deep search of a key in a table (no IPL or entity set name may leave the server)
    local function hasKey(v, key, depth)
        if type(v) ~= 'table' or (depth or 0) > 10 then
            return false
        end
        for k, x in pairs(v) do
            if k == key or hasKey(x, key, (depth or 0) + 1) then
                return true
            end
        end
        return false
    end

    -- Opening ------------------------------------------------------------------------------------------------
    test('menu: /ipl without argument opens the menu for a player, prints the usage in the console', function()
        local w = server()
        open(w, 1)
        local ev = events(w, 'disdev-ipl:menu:open', 1)[1]
        check(ev and ev.latent and ev.bps >= 100000, 'latent snapshot')
        local snap = ev.args[1]
        eq(snap.build.number, 3889)
        eq(snap.build.label, 'Legacy')
        eq(snap.persist, true)
        eq(snap.canTeleport, false)
        eq(#snap.interiors, 7)
        eq(snap.families[1].id, 'world', 'base game families first')
        eq(snap.families[#snap.families].id, 'enhanced', 'families with nothing usable last')
        eq(snap.families[#snap.families].usable, 0)
        local office
        for _, row in ipairs(snap.interiors) do
            if row.id == OFFICE then
                office = row
            end
        end
        eq(office.style, 'rich')
        eq(office.enabled, true)
        eq(office.modified, false)
        eq(office.available, true)
        check(not hasKey(snap, 'ipls') and not hasKey(snap, 'styleSets') and not hasKey(snap, 'sets'))
        check(DisDevIpl.Menu.open[1], 'player noted as open')
        -- console: usage, no menu
        local n = #w.clientEvents
        w.commands.ipl.fn(0, {})
        check(Stubs.logged('usage: ipl info'))
        eq(#w.clientEvents, n)
        -- a player with arguments still runs the sub-command
        w.commands.ipl.fn(1, { 'info' })
        eq(w.clientEvents[#w.clientEvents].name, 'disdev-ipl:reply')
    end)

    test('menu: the snapshot shows unavailable interiors with their reason and the persist banner', function()
        local w = server({
            build = 1604,
            config = function(c)
                c.Persist = false
                c.Disabled = { PILLBOX }
            end,
        })
        open(w, 1)
        local snap = events(w, 'disdev-ipl:menu:open', 1)[1].args[1]
        eq(snap.persist, false)
        local by = {}
        for _, row in ipairs(snap.interiors) do
            by[row.id] = row
        end
        eq(by['kortz.vault.main'].reason, 'needs_build')
        eq(by['kortz.vault.main'].needBuild, 3889)
        eq(by[G9].reason, 'enhanced_only')
        eq(by[PILLBOX].reason, 'disabled')
        eq(by[PILLBOX].enabled, false)
    end)

    -- Checks of every request --------------------------------------------------------------------------------
    test('menu: forged requests are refused and change nothing', function()
        local w = server()
        local state = Stubs.Json.encode(GlobalState['disdev-ipl'].i)
        -- not open
        eq(req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } }).reason, 'not_open')
        open(w, 1)
        -- unknown action, bad rid: ignored, logged once
        eq(req(w, 1, 'explode', {}), nil)
        eq(req(w, 1, 'get', { id = OFFICE }, 0), nil)
        eq(req(w, 1, 'get', { id = OFFICE }, 1.5), nil)
        check(Stubs.logged('menu: unknown request ignored'))
        check(not Stubs.logged('explode'), 'the value of the client never reaches the console')
        -- values
        eq(req(w, 1, 'apply', { id = 'nope.nope.nope', patch = { style = 'warm' } }).reason, 'unknown_interior')
        eq(req(w, 1, 'apply', { id = ('x'):rep(500), patch = {} }).reason, 'unknown_interior')
        local r = req(w, 1, 'apply', { id = OFFICE, patch = { colour = 'red' } })
        eq(r.reason, 'invalid_choice')
        check(r.detail:find('unknown field', 1, true))
        eq(req(w, 1, 'apply', { id = OFFICE, patch = { style = 'gold' } }).reason, 'invalid_choice')
        eq(req(w, 1, 'apply', { id = OFFICE, patch = { sign = 'a~r~b' } }).reason, 'invalid_choice')
        eq(req(w, 1, 'apply', { id = OFFICE, patch = { sign = ('x'):rep(33) } }).reason, 'invalid_choice')
        eq(req(w, 1, 'apply', { id = OFFICE, patch = 'warm' }).reason, 'invalid_choice')
        Stubs.w.time = Stubs.w.time + 2001 -- new rate window (8 actions per 2 s)
        eq(req(w, 1, 'enable', { id = OFFICE, on = 'yes' }).reason, 'invalid_choice')
        eq(req(w, 1, 'apply', { id = G9, patch = {} }).reason, 'enhanced_only')
        Stubs.w.time = Stubs.w.time + 5000 -- new rate window
        -- 50 KB
        eq(req(w, 1, 'apply', { id = OFFICE, patch = { sign = ('x'):rep(50000) } }).reason, 'too_large')
        eq(Stubs.Json.encode(GlobalState['disdev-ipl'].i), state, 'nothing changed')
        check(not w.kvp['disdev-ipl:i:' .. OFFICE], 'nothing saved')
    end)

    test('menu: player without ACE, action "a\\nb": no console line, no json.encode', function()
        local w = server({ aces = { [1] = ADMIN } })
        local logs = #w.logs
        local encode, calls = json.encode, 0
        json.encode = function(...)
            calls = calls + 1
            return encode(...)
        end
        local r1 = req(w, 2, 'a\nb', { big = ('x'):rep(50000) })
        local r2 = req(w, 2, 'get', { id = OFFICE }, 0)
        json.encode = encode
        eq(#w.logs, logs, 'no console line')
        eq(calls, 0, 'nothing measured before the access check')
        eq(r1.reason, 'no_access', 'only the fixed refusal')
        eq(r2, nil, 'an invalid rid gets no reply')
        eq(req(w, 2, 'get', { id = OFFICE }).reason, 'no_access')
    end)

    test('menu: close is answered before the rate limit and the access check', function()
        local w = server()
        open(w, 1)
        for _ = 1, 30 do
            req(w, 1, 'get', { id = OFFICE })
        end
        eq(req(w, 1, 'get', { id = OFFICE }).reason, 'too_fast')
        eq(req(w, 1, 'close', {}).ok, true, 'close is never rate limited')
        check(not DisDevIpl.Menu.open[1])
        open(w, 2)
        w.aces[2] = nil
        eq(req(w, 2, 'close', {}).ok, true, 'close needs no access')
        check(not DisDevIpl.Menu.open[2])
    end)

    test('menu: /ipl again within 1 s of the snapshot is ignored while the menu is open', function()
        local w = server()
        open(w, 1)
        open(w, 1)
        eq(#events(w, 'disdev-ipl:menu:open', 1), 1, 'spammed /ipl: one snapshot')
        Stubs.w.time = Stubs.w.time + 1001
        open(w, 1)
        eq(#events(w, 'disdev-ipl:menu:open', 1), 2, 'after 1 s: a fresh snapshot')
        req(w, 1, 'close', {})
        open(w, 1)
        eq(#events(w, 'disdev-ipl:menu:open', 1), 3, 'closed: opens at once')
    end)

    test('menu: 8 actions per 2 s per player, the other player is not blocked', function()
        local w = server()
        open(w, 1)
        open(w, 2)
        local refused = 0
        for _ = 1, 30 do
            if req(w, 1, 'get', { id = OFFICE }).reason == 'too_fast' then
                refused = refused + 1
            end
        end
        eq(refused, 22)
        eq(req(w, 2, 'get', { id = OFFICE }).ok, true)
        Stubs.w.time = Stubs.w.time + 2001
        eq(req(w, 1, 'get', { id = OFFICE }).ok, true)
    end)

    test('menu: the ACE is read again at each request; losing it closes the menu', function()
        local w = server()
        open(w, 1)
        w.aces[1] = nil
        local r = req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } })
        eq(r.reason, 'no_access')
        eq(events(w, 'disdev-ipl:menu:close', 1)[1].args[1].reason, 'no_access')
        check(not DisDevIpl.Menu.open[1])
        w.aces[1] = ADMIN
        eq(req(w, 1, 'get', { id = OFFICE }).reason, 'not_open', 'must reopen with /ipl')
    end)

    test('menu: close and disconnection forget the player', function()
        local w = server()
        open(w, 1)
        eq(req(w, 1, 'close', {}).ok, true)
        check(not DisDevIpl.Menu.open[1])
        open(w, 2)
        _G.source = 2
        for _, fn in ipairs(w.events.playerDropped) do
            fn()
        end
        _G.source = nil
        check(not DisDevIpl.Menu.open[2] and not DisDevIpl.Menu.rate[2])
    end)

    -- Actions ------------------------------------------------------------------------------------------------
    test('menu: get sends the detail without IPL or entity set names', function()
        local w = server()
        open(w, 1)
        local d = req(w, 1, 'get', { id = BUNKER }).data.interior
        eq(d.id, BUNKER)
        eq(d.styles.default, 'a')
        eq(d.tint.max, 9)
        eq(d.tints[1].name, 'floor')
        eq(#d.variants, 2)
        eq(d.options[1].name, 'security')
        eq(d.signage, false)
        eq(d.signMax, 32)
        eq(d.canTeleport, false)
        check(not hasKey(d, 'ipls') and not hasKey(d, 'styleSets') and not hasKey(d, 'sets'))
        local p = req(w, 1, 'get', { id = PILLBOX }).data.interior
        eq(p.exclusiveWith[1].id, DESTROYED)
        eq(p.exclusiveWith[1].enabled, false)
    end)

    test('menu: numbered options become one series (3 or more), the rest stay switches', function()
        server()
        local series, inSeries = DisDevIpl.Menu.series({
            'booze',
            'cash_01',
            'cash_02',
            'cash_10',
            'cash_03',
            'gate_01a',
            'station1',
            'station2',
        })
        eq(#series, 1)
        eq(series[1].name, 'cash')
        eq(table.concat(series[1].items, ','), 'cash_01,cash_02,cash_03,cash_10')
        check(inSeries.cash_10 and not inSeries.station1 and not inSeries.booze and not inSeries.gate_01a)
    end)

    test('menu: apply goes through the API, logs the player, saves and answers the new state', function()
        local w = server()
        open(w, 1)
        local r = req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm', options = { cash = true } } })
        eq(r.ok, true)
        eq(r.data.choices.style, 'warm')
        eq(r.data.choices.options.cash, true)
        eq(r.data.summary.modified, true)
        eq(r.data.undo, true)
        check(Stubs.logged('[disdev-ipl] Alice (menu): ' .. OFFICE .. ' style warm, cash on'))
        check(w.kvp['disdev-ipl:i:' .. OFFICE], 'saved in the KVP')
        eq(GlobalState['disdev-ipl'].i[OFFICE].style, 'warm')
        -- same value again: nothing to undo
        eq(req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } }).data.undo, false)
    end)

    test('menu: a choice on a place that is off turns it on (one undo), unless an exclusive place is on', function()
        local w = server()
        open(w, 1)
        DisDevIpl.Api.SetEnabled(OFFICE, false)
        local r = req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } })
        eq(r.ok, true)
        eq(r.data.summary.enabled, true, 'picking a style shows it')
        check(Stubs.logged('Alice (menu): ' .. OFFICE .. ' style warm, enabled'))
        local u = req(w, 1, 'undo', {})
        eq(u.ok, true)
        eq(DisDevIpl.State.isEnabled(DisDevIpl.Catalogue.byId[OFFICE]), false, 'undo switches it off again')
        -- the destroyed hospital stays off while the normal one is on (the switch asks before swapping)
        Stubs.w.time = Stubs.w.time + 2001
        local d = req(w, 1, 'apply', { id = DESTROYED, patch = {} })
        eq(d.ok, true)
        eq(d.data.summary.enabled, false)
        eq(DisDevIpl.State.isEnabled(DisDevIpl.Catalogue.byId[PILLBOX]), true)
    end)

    test('menu: undo puts back exactly the state before, once, within the delay', function()
        local w = server()
        open(w, 1)
        req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } })
        local r = req(w, 1, 'undo', {})
        eq(r.ok, true)
        eq(r.data.items[1].id, OFFICE)
        eq(r.data.items[1].summary.modified, false, 'not marked modified after undo')
        eq(r.data.items[1].choices.style, 'rich')
        check(not w.kvp['disdev-ipl:i:' .. OFFICE], 'KVP removed')
        check(DisDevIpl.State.global[OFFICE] == nil, 'console / API layer removed')
        eq(req(w, 1, 'undo', {}).reason, 'undo_expired', 'one undo only')
        -- too late
        req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } })
        Stubs.w.time = Stubs.w.time + 8001
        eq(req(w, 1, 'undo', {}).reason, 'undo_expired')
        eq(GlobalState['disdev-ipl'].i[OFFICE].style, 'warm')
    end)

    test('menu: undo refused when another admin changed the interior meanwhile', function()
        local w = server()
        open(w, 1)
        open(w, 2)
        req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } })
        req(w, 2, 'apply', { id = OFFICE, patch = { options = { cash = true } } })
        eq(req(w, 1, 'undo', {}).reason, 'undo_changed')
        eq(GlobalState['disdev-ipl'].i[OFFICE].options.cash, true, "Bob's change kept")
    end)

    test('menu: enable switches off the exclusive states, undo switches them back', function()
        local w = server()
        open(w, 1)
        local r = req(w, 1, 'enable', { id = DESTROYED, on = true })
        eq(r.ok, true)
        eq(r.data.summary.enabled, true)
        eq(#r.data.turnedOff, 1)
        eq(r.data.turnedOff[1].id, PILLBOX)
        eq(r.data.turnedOff[1].summary.enabled, false)
        check(Stubs.logged('Alice (menu): ' .. DESTROYED .. ' enabled'))
        local u = req(w, 1, 'undo', {})
        eq(#u.data.items, 2)
        eq(DisDevIpl.State.isEnabled(DisDevIpl.Catalogue.byId[PILLBOX]), true)
        eq(DisDevIpl.State.isEnabled(DisDevIpl.Catalogue.byId[DESTROYED]), false)
        check(not DisDevIpl.State.modified(PILLBOX) and not DisDevIpl.State.modified(DESTROYED))
    end)

    test('menu: reset and reset all, each with its undo', function()
        local w = server()
        open(w, 1)
        req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } })
        req(w, 1, 'apply', { id = BUNKER, patch = { tint = 4 } })
        local r = req(w, 1, 'reset', { id = OFFICE })
        eq(r.data.choices.style, 'rich')
        eq(r.data.summary.modified, false)
        eq(r.data.undo, true)
        eq(req(w, 1, 'undo', {}).data.items[1].choices.style, 'warm')
        local all = req(w, 1, 'resetAll', {})
        eq(#all.data.interiors, 2)
        eq(all.data.interiors[1].modified, false)
        check(not DisDevIpl.State.modified(OFFICE) and not DisDevIpl.State.modified(BUNKER))
        eq(#req(w, 1, 'undo', {}).data.items, 2)
        eq(DisDevIpl.State.effective(DisDevIpl.Catalogue.byId[BUNKER]).tint, 4)
        eq(req(w, 1, 'resetAll', {}).ok, true)
        eq(req(w, 1, 'resetAll', {}).data.undo, false, 'nothing modified: no undo')
        -- reset all touches the KVP of the modified interiors only
        Stubs.w.time = Stubs.w.time + 2001 -- new rate window
        req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } })
        local deleted = {}
        local del = _G.DeleteResourceKvp
        _G.DeleteResourceKvp = function(k)
            deleted[#deleted + 1] = k
            return del(k)
        end
        local set = _G.SetResourceKvp
        _G.SetResourceKvp = function(k, v)
            deleted[#deleted + 1] = k
            return set(k, v)
        end
        req(w, 1, 'resetAll', {})
        _G.DeleteResourceKvp, _G.SetResourceKvp = del, set
        for _, k in ipairs(deleted) do
            check(k:find(OFFICE, 1, true), 'KVP of an interior that was not modified touched: ' .. k)
        end
        check(#deleted >= 1, 'the modified one is deleted')
    end)

    test('menu: changes reach the other admins with the menu open, grouped, not the author', function()
        local w = server()
        open(w, 1)
        open(w, 2)
        req(w, 1, 'apply', { id = OFFICE, patch = { style = 'warm' } })
        req(w, 1, 'apply', { id = BUNKER, patch = { tint = 2 } })
        Stubs.flushTimers()
        local toBob = events(w, 'disdev-ipl:menu:changed', 2)
        eq(#toBob, 1, 'one grouped message')
        eq(toBob[1].args[1].by, 'Alice')
        eq(#toBob[1].args[1].items, 2)
        eq(#events(w, 'disdev-ipl:menu:changed', 1), 0, 'not to the author')
        check(not toBob[1].latent, 'small message: reliable event')
        check(toBob[1].args[1].revision > 0, 'revision of the change')
        local revision = toBob[1].args[1].revision
        -- more than LATENT_ITEMS items: latent, revision growing
        local limit = DisDevIpl.Menu.LATENT_ITEMS
        DisDevIpl.Menu.LATENT_ITEMS = 1
        req(w, 1, 'resetAll', {})
        Stubs.flushTimers()
        DisDevIpl.Menu.LATENT_ITEMS = limit
        toBob = events(w, 'disdev-ipl:menu:changed', 2)
        check(toBob[2].latent and toBob[2].bps >= 100000, 'big message: latent')
        check(toBob[2].args[1].revision > revision, 'newer revision')
        -- a console change reaches both, without a name
        DisDevIpl.Commands.run({ 'style', OFFICE, 'rich' })
        Stubs.flushTimers()
        local toAlice = events(w, 'disdev-ipl:menu:changed', 1)
        eq(#toAlice, 1)
        eq(toAlice[1].args[1].by, nil)
        eq(toAlice[1].args[1].items[1].choices.style, 'rich')
        -- an admin who lost the ACE is closed instead
        w.aces[2] = nil
        DisDevIpl.Commands.run({ 'style', OFFICE, 'warm' })
        Stubs.flushTimers()
        eq(events(w, 'disdev-ipl:menu:close', 2)[1].args[1].reason, 'no_access')
        check(not DisDevIpl.Menu.open[2])
    end)

    test('menu: teleport needs the debug convar and the ACE command.ipldebug; position from the catalogue', function()
        local w = server({ aces = { [1] = { [ADMIN] = true } } })
        open(w, 1)
        eq(req(w, 1, 'teleport', { id = OFFICE }).reason, 'no_debug')
        w = server({
            convars = { disdev_ipl_debug = 'true' },
            aces = { [1] = { [ADMIN] = true, ['command.ipldebug'] = true } },
        })
        open(w, 1)
        eq(events(w, 'disdev-ipl:menu:open', 1)[1].args[1].canTeleport, true)
        eq(req(w, 1, 'teleport', { id = OFFICE, coords = { 0, 0, 0 } }).ok, true)
        local ev = events(w, 'disdev-ipl:debug', 1)
        ev = ev[#ev]
        eq(ev.args[1], true)
        eq(ev.args[2][1], 'tp')
        eq(ev.args[2][2], OFFICE)
        eq(ev.args[2][3], nil, 'no position from the client')
    end)

    -- Client -------------------------------------------------------------------------------------------------
    local PREVIEWS = Stubs.Json.encode({
        [OFFICE] = {
            main = 'dict_a/office',
            styles = { warm = 'dict_b/warm', rich = 'dict_c/rich' },
            -- the main picture and a duplicate are dropped, a malformed name is ignored
            gallery = { 'dict_e/outside', 'dict_a/office', 'bad name', 'dict_e/outside', 'dict_e/inside' },
            styleGallery = { warm = { 'dict_f/bed' }, rich = { 'dict_a/office' } },
        },
        [BUNKER] = { main = 'dict_d/bunker' },
    })

    local function client(opts)
        opts = opts or {}
        opts.files = opts.files or files({ ['data/previews.json'] = PREVIEWS })
        local w = Stubs.env('client', opts)
        local start = w.threads[1]
        w.threads = {}
        start()
        w.threads = {}
        _G.Wait = function(ms)
            w.time = w.time + math.max(ms or 0, 1) -- a frame always takes time (the 2 s wait of a picture ends)
        end
        DisDevIpl.Pictures.size = function(dict, texture)
            local size = w.dicts[dict] and w.textures[dict] and w.textures[dict][texture] or 4
            return size, size
        end
        return w
    end

    local function snapshot()
        return {
            build = { number = 3889, label = 'Legacy' },
            persist = true,
            canTeleport = false,
            families = { { id = 'executive', count = 1, usable = 1 } },
            interiors = { { id = OFFICE, name = 'x', family = 'executive' }, { id = PILLBOX, family = 'world' } },
        }
    end

    local function nui(w, name, body)
        local answer
        w.nuiCallbacks[name](body, function(a)
            answer = a
        end)
        return answer
    end

    local function lastRequest(w)
        return w.serverEvents[#w.serverEvents].args[1]
    end

    test('client menu: closed = no thread, no message, no focus', function()
        local w = client()
        eq(#w.threads, 0)
        eq(#w.nuiMessages, 0)
        eq(w.focus, nil)
        eq(DisDevIpl.ClientMenu.isOpen, false)
    end)

    test('client menu: open adds the language, the texts and the pictures, then takes the focus', function()
        local w = client({ language = 1 })
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        local msg = w.nuiMessages[1]
        eq(msg.action, 'open')
        eq(msg.data.lang, 'fr')
        eq(msg.data.strings.title, 'Intérieurs')
        eq(msg.data.interiors[1].picture, 'dict_a/office')
        eq(msg.data.interiors[2].picture, nil)
        eq(w.focus, true)
        -- a game language without a file: English
        w = client({ language = 8 })
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        eq(w.nuiMessages[1].data.lang, 'en')
        eq(w.nuiMessages[1].data.strings.title, 'Interiors')
    end)

    test('client menu: callbacks are relayed with a request number, answered by the server reply', function()
        local w = client()
        eq(nui(w, 'apply', { id = OFFICE, patch = { style = 'warm' } }).reason, 'not_open', 'closed: no request')
        eq(#w.serverEvents, 0)
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        local answer
        w.nuiCallbacks.apply({ id = OFFICE, patch = { style = 'warm' }, extra = 'x' }, function(a)
            answer = a
        end)
        local r = lastRequest(w)
        eq(w.serverEvents[1].name, 'disdev-ipl:menu:request')
        eq(r.action, 'apply')
        eq(r.data.patch.style, 'warm')
        eq(r.data.extra, nil, 'only the fields of the contract')
        w.netEvents['disdev-ipl:menu:reply']({
            rid = r.rid,
            ok = true,
            data = { choices = { style = 'warm' }, summary = { id = OFFICE }, undo = true },
        })
        eq(answer.ok, true)
        eq(answer.undo, true)
        eq(answer.summary.picture, 'dict_a/office', 'picture added by the client')
        -- refused
        w.nuiCallbacks.getInterior({ id = OFFICE }, function(a)
            answer = a
        end)
        w.netEvents['disdev-ipl:menu:reply']({ rid = lastRequest(w).rid, ok = false, reason = 'too_fast', data = {} })
        eq(answer.ok, false)
        eq(answer.reason, 'too_fast')
        -- detail decorated with the pictures and the MLO flag
        w.nuiCallbacks.getInterior({ id = OFFICE }, function(a)
            answer = a
        end)
        w.netEvents['disdev-ipl:menu:reply']({
            rid = lastRequest(w).rid,
            ok = true,
            data = { interior = { id = OFFICE } },
        })
        eq(answer.interior.pictures.styles.warm, 'dict_b/warm')
        eq(#answer.interior.pictures.gallery, 2, 'gallery without the main picture, duplicates and bad names')
        eq(answer.interior.pictures.gallery[1], 'dict_e/outside')
        eq(answer.interior.pictures.gallery[2], 'dict_e/inside')
        eq(answer.interior.pictures.styleGallery.warm[1], 'dict_f/bed')
        eq(answer.interior.pictures.styleGallery.rich, nil, 'a style gallery left empty is dropped')
        eq(answer.interior.mlo, false)
    end)

    test('client menu: no answer in 5 s = timeout; a late answer is ignored', function()
        local w = client()
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        local answer
        w.nuiCallbacks.reset({ id = OFFICE }, function(a)
            answer = a
        end)
        local r = lastRequest(w)
        Stubs.flushTimers()
        eq(answer.reason, 'timeout')
        answer = nil
        w.netEvents['disdev-ipl:menu:reply']({ rid = r.rid, ok = true, data = {} })
        eq(answer, nil)
    end)

    test('client menu: pictures only from previews.json, 6 dictionaries at most, all released on close', function()
        local w = client()
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        local function picture(ref)
            local answer
            w.nuiCallbacks.picture({ ref = ref }, function(a)
                answer = a
            end)
            Stubs.runThreads()
            return answer
        end
        eq(picture('other_dict/anything').ok, false, 'not in previews.json')
        eq(#w.dictRequests, 0)
        eq(picture('dict_a/office').ok, false, 'dictionary not streamed')
        local requests = #w.dictRequests
        eq(picture('dict_a/office').ok, false, 'a timeout is not remembered: tried again')
        check(#w.dictRequests > requests, 'requested again')
        w.textures.dict_c = { other = 512 }
        eq(picture('dict_c/rich').ok, false, 'texture missing in a loaded dictionary')
        requests = #w.dictRequests
        eq(picture('dict_c/rich').ok, false, 'missing texture remembered')
        eq(#w.dictRequests, requests)
        w.textures.dict_b = { warm = 512 }
        local ok = picture('dict_b/warm')
        eq(ok.ok, true)
        eq(ok.url, 'https://nui-img/dict_b/warm')
        -- gallery pictures are known references too (main list and style list)
        w.textures.dict_e = { inside = 512 }
        eq(picture('dict_e/inside').ok, true, 'gallery picture')
        w.textures.dict_f = { bed = 512 }
        eq(picture('dict_f/bed').ok, true, 'style gallery picture')
        -- LRU bound: fill with fake known references
        DisDevIpl.ClientMenu.refs = { ['d1/t'] = true, ['d2/t'] = true, ['d3/t'] = true, ['d4/t'] = true }
        DisDevIpl.ClientMenu.refs['d5/t'], DisDevIpl.ClientMenu.refs['d6/t'] = true, true
        for i = 1, 6 do
            w.textures['d' .. i] = { t = 256 }
            w.time = w.time + 1
            eq(picture('d' .. i .. '/t').ok, true)
        end
        check(#DisDevIpl.ClientMenu.dicts > 6, 'all pinned: nothing released before the page decoded it')
        check(w.dicts.dict_b, 'still pinned')
        Stubs.flushTimers()
        eq(#DisDevIpl.ClientMenu.dicts, 6, 'trimmed once the pin is over')
        check(not w.dicts.dict_b, 'oldest released')
        w.nuiCallbacks.close({}, function() end)
        eq(w.focus, false)
        eq(#DisDevIpl.ClientMenu.dicts, 0)
        for i = 1, 6 do
            check(not w.dicts['d' .. i], 'released on close')
        end
        eq(lastRequest(w).action, 'close')
    end)

    test('client menu: server close, changed and teleport', function()
        local w = client()
        w.netEvents['disdev-ipl:menu:changed']({ items = {} })
        eq(#w.nuiMessages, 0, 'closed: nothing sent to the page')
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        w.netEvents['disdev-ipl:menu:changed']({ by = 'Bob', items = { { id = OFFICE, summary = { id = OFFICE } } } })
        local msg = w.nuiMessages[#w.nuiMessages]
        eq(msg.action, 'changed')
        eq(msg.data.items[1].summary.picture, 'dict_a/office')
        w.netEvents['disdev-ipl:menu:close']({ reason = 'no_access' })
        eq(w.nuiMessages[#w.nuiMessages].action, 'close')
        eq(w.nuiMessages[#w.nuiMessages].data.reason, 'no_access')
        eq(w.focus, false)
        -- teleport accepted: the menu stays open, the panel opens on the place once the teleport ended
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        local answer
        w.nuiCallbacks.teleport({ id = OFFICE }, function(a)
            answer = a
        end)
        w.netEvents['disdev-ipl:menu:reply']({ rid = lastRequest(w).rid, ok = true, data = {} })
        eq(answer.ok, true)
        eq(DisDevIpl.ClientMenu.isOpen, true, 'no close after a teleport any more')
        eq(lastRequest(w).action, 'teleport', 'the server is not told to close')
        eq(w.nuiMessages[#w.nuiMessages].action, 'open', 'nothing sent before the end of the teleport')
        w.events['disdev-ipl:teleported'][1](BUNKER)
        eq(DisDevIpl.ClientMenu.mode, 'menu', 'the end of another teleport is ignored')
        w.events['disdev-ipl:teleported'][1](OFFICE)
        local msg2 = w.nuiMessages[#w.nuiMessages]
        eq(msg2.action, 'here')
        eq(msg2.data.ids[1], OFFICE)
        eq(msg2.data.pinned, true)
        eq(DisDevIpl.ClientMenu.mode, 'panel')
        eq(w.focus, true, 'cursor mode')
        -- refused teleport: nothing changes
        w.nuiCallbacks.setMode({ mode = 'menu' }, function() end)
        w.nuiCallbacks.teleport({ id = OFFICE }, function(a)
            answer = a
        end)
        w.netEvents['disdev-ipl:menu:reply']({ rid = lastRequest(w).rid, ok = false, reason = 'no_debug' })
        eq(answer.reason, 'no_debug')
        eq(DisDevIpl.ClientMenu.teleportTarget, nil)
        eq(DisDevIpl.ClientMenu.mode, 'menu')
    end)

    test('client menu: the end of a teleport never heard opens the panel after 10 s', function()
        local w = client()
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        w.nuiCallbacks.teleport({ id = OFFICE }, function() end)
        w.netEvents['disdev-ipl:menu:reply']({ rid = lastRequest(w).rid, ok = true, data = {} })
        eq(DisDevIpl.ClientMenu.mode, 'menu')
        Stubs.flushTimers()
        eq(DisDevIpl.ClientMenu.mode, 'panel')
        eq(w.nuiMessages[#w.nuiMessages].data.pinned, true)
    end)

    -- panel, position, key, code ----------------------------------------------------------------------
    local function inOffice(w)
        Stubs.addInterior(5, -139.54, -629.08, 167.82, 'ex_int_office_02b_dlc')
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        w.playerInterior = 5
    end

    local function messages(w, action)
        local out = {}
        for _, m in ipairs(w.nuiMessages) do
            if m.action == action then
                out[#out + 1] = m
            end
        end
        return out
    end

    test('client menu: open sends the places here and the key label; chip read once', function()
        local w = client()
        w.pos = { x = 0.0, y = 0.0, z = 0.0 }
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        local data = w.nuiMessages[1].data
        eq(#data.here.ids, 0, 'in the street: no place')
        eq(data.key, 'F3')
        eq(w.lastControl, (Stubs.joaat('+ipl_panel') | 0x80000000))
        eq(#w.threads, 0, 'big menu: no thread')
        w = client()
        inOffice(w)
        w.keyLabel = ''
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        data = w.nuiMessages[1].data
        eq(data.here.ids[1], OFFICE)
        eq(data.key, '', 'no key bound')
    end)

    test('client: places here - inside = same interior handle, outside = only places without interior', function()
        local w = client()
        inOffice(w)
        local ids = DisDevIpl.Place.here()
        eq(#ids, 1)
        eq(ids[1], OFFICE)
        -- a MLO or a shop: the player is in an interior that no catalogue place has
        w.playerInterior = 99
        eq(#DisDevIpl.Place.here(), 0)
        -- outside, in the radius of the office: never an interior seen from the street
        w.playerInterior = 0
        eq(#DisDevIpl.Place.here(), 0)
        -- outside at the hospital (IPLs only): the active one first, the exclusive state after
        w.pos = { x = 311.0, y = -592.0, z = 42.0 }
        ids = DisDevIpl.Place.here()
        eq(#ids, 2)
        eq(ids[1], PILLBOX, 'active first')
        eq(ids[2], DESTROYED)
        check(DisDevIpl.Place.same({ 'a', 'b' }, { 'a', 'b' }))
        check(not DisDevIpl.Place.same({ 'a' }, { 'a', 'b' }))
        check(not DisDevIpl.Place.same({ 'a', 'b' }, { 'b', 'a' }))
    end)

    test('client menu: setMode panel / menu, one thread only while the panel is shown, Edit on the spot', function()
        local w = client()
        eq(nui(w, 'setMode', { mode = 'panel' }).reason, 'not_open')
        w.pos = { x = 0.0, y = 0.0, z = 0.0 }
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        eq(nui(w, 'setMode', { mode = 'panel', id = OFFICE }).reason, 'not_here')
        eq(DisDevIpl.ClientMenu.mode, 'menu')
        eq(#w.threads, 0)
        inOffice(w)
        local answer = nui(w, 'setMode', { mode = 'panel', id = OFFICE })
        eq(answer.ok, true)
        eq(answer.here.ids[1], OFFICE)
        eq(DisDevIpl.ClientMenu.mode, 'panel')
        eq(#w.threads, 2, 'position check + controls guard')
        eq(nui(w, 'setMode', { mode = 'wrong' }).ok, false)
        eq(nui(w, 'setMode', { mode = 'menu' }).ok, true)
        eq(DisDevIpl.ClientMenu.mode, 'menu')
        eq(DisDevIpl.ClientMenu.panel, nil)
        -- the old thread ends on its next wake
        local thread = w.threads[1]
        w.threads = {}
        local waits = 0
        local oldWait = _G.Wait
        _G.Wait = function(ms)
            waits = waits + 1
            eq(ms, 500)
            oldWait(ms)
        end
        thread()
        _G.Wait = oldWait
        check(waits <= 1, 'the old thread ends at once')
        for _, m in ipairs(w.serverEvents) do
            check(m.args[1].action ~= 'close', 'switching modes never tells the server')
        end
    end)

    test('client menu: the panel follows the player after two equal reads, pause menu hides it', function()
        local w = client()
        inOffice(w)
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        nui(w, 'setMode', { mode = 'panel' })
        local M = DisDevIpl.ClientMenu
        M.panelTick()
        eq(#messages(w, 'here'), 0, 'same place: nothing sent')
        -- out in the street: empty state after two reads
        w.playerInterior, w.pos = 0, { x = 0.0, y = 0.0, z = 0.0 }
        M.panelTick()
        eq(#messages(w, 'here'), 0, 'one read only: no blinking')
        w.time = w.time + 500
        M.panelTick()
        local here = messages(w, 'here')
        eq(#here, 1)
        eq(#here[1].data.ids, 0)
        eq(M.mode, 'panel', 'the panel stays open outside')
        -- back in for one read only, then out again: nothing sent
        inOffice(w)
        M.panelTick()
        w.playerInterior, w.pos = 0, { x = 0.0, y = 0.0, z = 0.0 }
        M.panelTick()
        M.panelTick()
        eq(#messages(w, 'here'), 1)
        -- pause menu
        w.paused = true
        M.panelTick()
        local hud = messages(w, 'hud')
        eq(#hud, 1)
        eq(hud[1].data.hidden, true)
        M.panelTick()
        eq(#messages(w, 'hud'), 1, 'once per change')
        w.paused = false
        M.panelTick()
        eq(messages(w, 'hud')[2].data.hidden, false)
        -- pinned after a teleport: kept 3 s whatever the reads say
        M.arrived(OFFICE)
        local n = #messages(w, 'here')
        M.panelTick()
        M.panelTick()
        eq(#messages(w, 'here'), n, 'pinned')
        w.time = w.time + 3000
        M.panelTick()
        M.panelTick()
        eq(#messages(w, 'here'), n + 1, 'after the pin: the real place (street)')
        -- close: no thread left running
        nui(w, 'close', {})
        eq(M.panel, nil)
        eq(M.mode, nil)
    end)

    test('client menu: look and the key switch cursor mode and move mode; key does nothing when closed', function()
        local w = client()
        inOffice(w)
        local key = w.commands['+ipl_panel'].fn
        check(w.commands['-ipl_panel'], 'release command')
        eq(w.keyMappings['+ipl_panel'].key, 'F3')
        eq(w.keyMappings['+ipl_panel'].mapper, 'keyboard')
        key()
        eq(#w.nuiMessages, 0, 'closed: nothing')
        eq(w.focus, nil)
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        key()
        eq(#messages(w, 'focus'), 0, 'big menu: nothing')
        eq(nui(w, 'look', { on = true }).ok, false, 'not in the panel')
        nui(w, 'setMode', { mode = 'panel' })
        eq(nui(w, 'look', { on = 'yes' }).ok, false)
        eq(nui(w, 'look', { on = true }).ok, true)
        eq(w.focus, false, 'move mode: focus given back')
        local f = messages(w, 'focus')
        eq(f[#f].data.cursor, false)
        eq(f[#f].data.key, 'F3')
        key()
        eq(w.focus, false, 'the same press heard by the page and the key: one switch')
        w.time = w.time + DisDevIpl.ClientMenu.KEY_REPEAT_MS
        key()
        eq(w.focus, true, 'key: cursor mode')
        eq(messages(w, 'focus')[2].data.cursor, true)
        w.time = w.time + DisDevIpl.ClientMenu.KEY_REPEAT_MS
        w.paused = true
        key()
        eq(w.focus, true, 'pause menu: key ignored')
    end)

    test('client menu: panel keeps the game input, typing takes it back, guard only in cursor mode', function()
        local w = client()
        inOffice(w)
        local M = DisDevIpl.ClientMenu
        eq(nui(w, 'typing', { on = true }).reason, 'not_open')
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        eq(w.focus, true)
        eq(w.keepInput, nil, 'big menu: no game input')
        eq(#w.threads, 0, 'big menu: no thread')
        eq(nui(w, 'typing', { on = true }).ok, true)
        eq(w.keepInput, nil, 'big menu: typing changes nothing')
        eq(nui(w, 'typing', { on = false }).ok, true)
        nui(w, 'setMode', { mode = 'panel' })
        eq(w.focus, true)
        eq(w.keepInput, true, 'panel: the player walks')
        eq(#w.threads, 2)
        -- guard: runs each frame, disables the mouse and combat controls, never walking
        local guard = w.threads[2]
        local frames = 0
        local oldWait = _G.Wait
        _G.Wait = function(ms)
            eq(ms, 0)
            frames = frames + 1
            if frames == 2 then
                eq(w.disabledControls[1], true, 'look')
                eq(w.disabledControls[24], true, 'attack')
                eq(w.disabledControls[37], true, 'weapon wheel')
                eq(w.disabledControls[200], true, 'pause (Esc)')
                eq(w.disabledControls[30], nil, 'walk stays')
                eq(w.disabledControls[22], nil, 'jump stays')
                nui(w, 'look', { on = true }) -- look mode: the guard ends
            end
            oldWait(ms)
        end
        guard()
        _G.Wait = oldWait
        eq(frames, 2, 'guard ends with cursor mode')
        eq(w.focus, false)
        eq(w.keepInput, false)
        eq(M.guardAlive, false)
        w.time = w.time + M.KEY_REPEAT_MS
        w.commands['+ipl_panel'].fn()
        eq(w.keepInput, true)
        eq(#w.threads, 3, 'cursor mode again: a new guard')
        -- a text field: no game input while it has the focus
        eq(nui(w, 'typing', { on = 'yes' }).ok, false)
        eq(nui(w, 'typing', { on = true }).ok, true)
        eq(w.focus, true)
        eq(w.keepInput, false, 'typing: the game gets no key')
        eq(nui(w, 'typing', { on = false }).ok, true)
        eq(w.keepInput, true)
        local calls = w.keepCalls
        nui(w, 'typing', { on = false })
        eq(w.keepCalls, calls, 'native called only on a change')
        -- close: focus and game input given back, typing reset
        nui(w, 'typing', { on = true })
        w.netEvents['disdev-ipl:menu:close']({ reason = 'no_access' })
        eq(w.focus, false)
        eq(w.keepInput, false)
        eq(M.typing, false)
    end)

    test('client menu: snippet checks the request (closed, id, format, choices, size)', function()
        local w = client()
        eq(nui(w, 'snippet', { id = OFFICE, format = 'config', choices = {} }).reason, 'not_open')
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        eq(nui(w, 'snippet', { id = 'nope', format = 'config', choices = {} }).ok, false)
        eq(nui(w, 'snippet', { id = OFFICE, format = 'lua', choices = {} }).ok, false)
        eq(nui(w, 'snippet', { id = OFFICE, format = 'config' }).ok, false)
        eq(nui(w, 'snippet', 'x').ok, false)
        eq(nui(w, 'snippet', { id = OFFICE, format = 'config', choices = { style = 'nope' } }).ok, false)
        eq(nui(w, 'snippet', { id = OFFICE, format = 'config', choices = { sign = 'a~b' } }).ok, false)
        local big = {}
        for i = 1, 2000 do
            big['k' .. i] = ('x'):rep(20)
        end
        eq(nui(w, 'snippet', { id = OFFICE, format = 'config', choices = { options = big } }).reason, 'too_large')
        local a = nui(w, 'snippet', { id = OFFICE, format = 'config', choices = { style = 'rich' } })
        eq(a.ok, true)
        eq(a.empty, true, 'factory style')
        a = nui(
            w,
            'snippet',
            { id = OFFICE, format = 'script', choices = { style = 'warm', options = { cash = true } } }
        )
        eq(a.ok, true)
        eq(a.empty, false)
        check(a.text:find("exports['disdev-ipl']:SetStyle('executive.office.arcadius'", 1, true), a.text)
        -- on/off state of the page when given (the state bag may be late)
        a = nui(w, 'snippet', { id = DESTROYED, format = 'config', choices = {}, enabled = true })
        eq(a.empty, false)
        eq(nui(w, 'snippet', { id = DESTROYED, format = 'config', choices = {}, enabled = 'x' }).empty, true)
        eq(#w.serverEvents, 0, 'no server call')
    end)

    test('snippet: config format - only what differs, field order, escaping, one line or one field per line', function()
        client()
        local S, C = DisDevIpl.Snippet, DisDevIpl.Catalogue.byId
        local text, empty = S.build(C[OFFICE], 'config', { style = 'rich', options = { booze = true } })
        eq(text, S.FACTORY)
        eq(empty, true)
        text, empty = S.build(C[OFFICE], 'config', { sign = "It's \\ a", options = { cash = true, booze = false } })
        eq(empty, false)
        eq(
            text,
            '-- Arcadius Business Center office, sample (game build 1604+)\n'
                .. "['executive.office.arcadius'] = { options = { booze = false, cash = true }, sign = 'It\\'s \\\\ a' },"
        )
        text = S.build(C[BUNKER], 'config', {
            style = 'b',
            tint = 3,
            tints = { floor = 2 },
            variants = { sign = 'neon', lights = false },
            options = { security = true },
        })
        eq(
            text,
            table.concat({
                '-- Bunker, sample (game build 1604+)',
                "['gunrunning.bunker.interior'] = {",
                "    style = 'b',",
                '    tint = 3,',
                '    tints = { floor = 2 },',
                "    variants = { lights = false, sign = 'neon' },",
                '    options = { security = true },',
                '},',
            }, '\n')
        )
        for line in text:gmatch('[^\n]+') do
            check(#line <= S.LINE, 'line of 120 characters at most')
        end
        -- numbered names in number order, keywords and odd keys quoted
        check(S.natural('cash_2', 'cash_10'))
        check(not S.natural('cash_10', 'cash_2'))
        check(S.natural('a', 'b'))
        eq(
            S.render(S.choicesNode({ options = { cash_10 = true, cash_2 = true } }), '', 0, ''),
            '{ options = { cash_2 = true, cash_10 = true } }'
        )
        eq(
            S.render(S.choicesNode({ tints = { ['end'] = 1, ['a-b'] = 2 } }), '', 0, ''),
            "{ tints = { ['a-b'] = 2, ['end'] = 1 } }"
        )
        eq(S.quote('a\nb'), "'a\\010b'")
        -- only the on/off state differs
        text, empty = S.build(C[DESTROYED], 'config', {}, { enabled = true })
        eq(empty, false)
        check(text:find("SetEnabled('world.hospital.pillbox_destroyed', true)", 1, true), text)
        eq(select(2, S.build(C[DESTROYED], 'config', {}, { enabled = false })), true, 'off = its factory state')
        eq(select(2, S.build(C[OFFICE], 'lua', {})), 'error')
        local max = S.MAX_BYTES
        S.MAX_BYTES = 10
        eq(select(2, S.build(C[OFFICE], 'config', { style = 'warm' })), 'too_large')
        S.MAX_BYTES = max
    end)

    test('snippet: the place is named as in the English menu, and a name or tag never ends its comment', function()
        client()
        local S, C = DisDevIpl.Snippet, DisDevIpl.Catalogue.byId
        local office = C[OFFICE]
        eq(
            S.title(office, 'CEO office (Arcadius Business Center)'),
            'CEO office, Arcadius Business Center (game build 1604+)',
            'no double parentheses'
        )
        eq(S.title(office, nil), 'Arcadius Business Center office, sample (game build 1604+)', 'catalogue name')
        -- the menu gives the English name it shows (locales/en.json)
        local w = client()
        DisDevIpl.ClientMenu.english = { ['interior.' .. OFFICE] = 'CEO office (Arcadius Business Center)' }
        eq(DisDevIpl.ClientMenu.englishName(OFFICE), 'CEO office (Arcadius Business Center)')
        w.netEvents['disdev-ipl:menu:open'](snapshot())
        local got = nui(w, 'snippet', { id = OFFICE, format = 'config', choices = { style = 'warm' } })
        check(got.ok and got.text:find('^%-%- CEO office, Arcadius Business Center %(game build 1604%+%)\n'), got.text)
        -- a name with a line break (data written by hand) never puts code on a line of its own
        local evil = { name = "X\nRemoveIpl('all')", special = { "tag\nRequestIpl('x')" } }
        local entry = setmetatable(evil, { __index = office })
        for _, format in ipairs({ 'config', 'script', 'natives' }) do
            local text = S.build(
                entry,
                format,
                { style = 'warm', sign = 'A' },
                { byId = C, name = 'Y\r\nRemoveIpl(1)' }
            )
            for line in text:gmatch('[^\n]+') do
                check(
                    not line:find('^%s*Remove') and not line:find('^%s*Request')
                        or line:find("^%s*RemoveIpl%('ex_")
                        or line:find("^%s*RequestIpl%('ex_")
                        or line:find('^%s*RemoveIpl%(name%)')
                        or line:find('^%s*RequestIpl%(name%)'),
                    format .. ': injected line: ' .. line
                )
                check(not line:find('\r', 1, true), 'no carriage return')
            end
            text = S.build(entry, format, { style = 'warm' }, { byId = C })
            check(not text:find("\nRemoveIpl%('all"), format .. ': name injected')
        end
        -- the IPLs of the other styles are unloaded under a comment of their own, never after the code
        local text = S.build(office, 'natives', { style = 'warm' }, { byId = C })
        check(
            text:find("    -- other styles and states of this place\n    RemoveIpl('ex_dt1_02_office_02b')", 1, true),
            text
        )
        for line in text:gmatch('[^\n]+') do
            check(line:find('^%s*%-%-') or not line:find('%-%-'), 'no comment at the end of a code line: ' .. line)
        end
    end)

    test('snippet: script format - SetStyle, SetEnabled when the state differs, SetPlayerView in a comment', function()
        client()
        local S, C = DisDevIpl.Snippet, DisDevIpl.Catalogue.byId
        local text = S.build(C[OFFICE], 'script', { style = 'warm', options = { cash = true } }, { enabled = false })
        local lines = {}
        for line in text:gmatch('[^\n]+') do
            lines[#lines + 1] = line
        end
        check(lines[1]:find('^%-%- Arcadius'), lines[1])
        eq(
            lines[2],
            "exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm', options = { cash = true } })"
        )
        eq(lines[3], "exports['disdev-ipl']:SetEnabled('executive.office.arcadius', false)")
        check(lines[4]:find('^%-%- One player only'))
        eq(
            lines[5],
            "-- exports['disdev-ipl']:SetPlayerView(source, 'executive.office.arcadius', { style = 'warm', options = { cash = true } })"
        )
        eq(#lines, 5)
    end)

    test('snippet: natives format - IPLs of the other styles removed, sets, tints, timecycles, map places', function()
        client()
        local S, C = DisDevIpl.Snippet, DisDevIpl.Catalogue.byId
        local opts = { byId = C }
        local text = S.build(C[OFFICE], 'natives', { style = 'warm', options = { cash = true }, sign = 'X' }, opts)
        check(text:find("RemoveIpl('ex_dt1_02_office_02b')", 1, true), 'other style removed')
        check(text:find("RequestIpl('ex_dt1_02_office_01a')", 1, true))
        check(text:find('Not included: the sign text', 1, true), 'the sign is not done by natives')
        check(text:find("for _, archetype in ipairs({ 'ex_int_office_02b_dlc', 'ex_int_office_01a_dlc' }) do", 1, true))
        check(text:find("for _, set in ipairs({ 'sample_booze', 'sample_cash' }) do", 1, true))
        text = S.build(
            C[BUNKER],
            'natives',
            { style = 'b', tint = 3, tints = { floor = 2 }, variants = { sign = 'neon', lights = false } },
            opts
        )
        check(
            text:find(
                "local interior = GetInteriorAtCoordsWithType(938.310, -3196.110, -100.000, 'gr_grdlc_int_02')",
                1,
                true
            ),
            text
        )
        check(
            text:find(
                "for _, set in ipairs({ 'sample_lights_on', 'sample_security', 'sample_style_a' }) do\n        DeactivateInteriorEntitySet(interior, set)",
                1,
                true
            ),
            text
        )
        check(text:find("SetInteriorEntitySetColor(interior, 'sample_style_b', 3)", 1, true))
        check(text:find("SetInteriorEntitySetColor(interior, 'sample_floor', 2)", 1, true))
        check(text:find("local room = GetInteriorRoomIndexByHash(interior, GetHashKey('sample_room'))", 1, true))
        check(text:find("RequestIpl('sample_neon_ipl')", 1, true))
        check(text:find('RefreshInterior(interior)\nend)', 1, true))
        -- a map place (IPLs only): no thread, its exclusive state removed
        text = S.build(C[DESTROYED], 'natives', {}, { enabled = true, byId = C })
        check(not text:find('CreateThread', 1, true))
        check(
            text:find(
                "for _, name in ipairs({ 'rc12b_default', 'rc12b_hospitalinterior' }) do\n    RemoveIpl(name)\nend",
                1,
                true
            ),
            text
        )
        check(text:find("RequestIpl('rc12b_destroyed')", 1, true))
        -- switched off: its IPLs removed
        text = S.build(C[PILLBOX], 'natives', {}, { enabled = false, byId = C })
        check(text:find('switched off', 1, true))
        check(not text:find('RequestIpl', 1, true))
    end)

    test(
        'locales: en and fr have the same keys, every family, interior, update and value of the catalogue has a label',
        function()
            local en = Stubs.Json.decode(Stubs.readFile(Stubs.resource .. '/locales/en.json'))
            local fr = Stubs.Json.decode(Stubs.readFile(Stubs.resource .. '/locales/fr.json'))
            for k in pairs(en) do
                check(fr[k], 'fr.json misses ' .. k)
            end
            for k in pairs(fr) do
                check(en[k], 'en.json misses ' .. k)
            end
            local index = Stubs.Json.decode(Stubs.readFile(Stubs.resource .. '/data/index.json'))
            local missing = {}
            local function need(key)
                if not en[key] then
                    missing[#missing + 1] = key
                end
            end
            -- a value is named by value.<interiorId>.<name> (the page looks it up first) or the shared value.<name>
            local real = {} -- every value.<id>.<name> that matches a real value of the catalogue
            local current
            local function needValue(name)
                local own = 'value.' .. current .. '.' .. name
                real[own] = true
                if not en[own] then
                    need('value.' .. name)
                end
            end
            local function keys(map)
                local out = {}
                for k in pairs(map or {}) do
                    out[#out + 1] = k
                end
                return out
            end
            for _, file in ipairs(index.files) do
                local list = Stubs.Json.decode(Stubs.readFile(Stubs.resource .. '/data/' .. file))
                for _, e in ipairs(list.interiors or list) do
                    check(en['family.' .. e.family], 'no name for family ' .. tostring(e.family))
                    need('interior.' .. e.id)
                    need('dlc.' .. e.dlc)
                    current = e.id
                    for _, v in ipairs(e.styles and e.styles.values or {}) do
                        needValue(v)
                    end
                    for name, group in pairs(e.variants or {}) do
                        needValue(name)
                        for _, v in ipairs(keys(group.values)) do
                            needValue(v)
                        end
                    end
                    for _, name in ipairs(keys(e.tints)) do
                        needValue(name)
                    end
                    local prefixes = {}
                    for _, name in ipairs(keys(e.options)) do
                        needValue(name)
                        local prefix = name:match('^(.-)_?%d+$')
                        if prefix and prefix ~= '' then
                            prefixes[prefix] = (prefixes[prefix] or 0) + 1
                        end
                    end
                    for prefix, n in pairs(prefixes) do
                        if n >= 3 then
                            needValue(prefix)
                        end
                    end
                end
            end
            for k in pairs(en) do
                local rest = k:match('^value%.(.+)$')
                local id = rest and rest:match('^(.+)%.[^.]+$')
                if id and en['interior.' .. id] then
                    check(real[k], k .. ' names no value of ' .. id)
                end
            end
            table.sort(missing)
            check(
                #missing == 0,
                ('%d catalogue labels missing in en.json: %s'):format(
                    #missing,
                    table.concat(missing, ', ', 1, math.min(#missing, 20))
                )
            )
        end
    )

    test(
        'menu: key mapping label read from the locale of the game, English otherwise, without decoding the files',
        function()
            local w = client({ language = 1 })
            local fr = Stubs.Json.decode(Stubs.readFile(Stubs.resource .. '/locales/fr.json')).keymap_panel
            eq(w.keyMappings[DisDevIpl.ClientMenu.KEY_COMMAND].description, fr)
            w = client({ language = 0 })
            eq(w.keyMappings[DisDevIpl.ClientMenu.KEY_COMMAND].description, 'Interiors: panel mouse')
            w = client({ language = 2 }) -- German: no locale file yet
            eq(w.keyMappings[DisDevIpl.ClientMenu.KEY_COMMAND].description, 'Interiors: panel mouse')
            eq(DisDevIpl.ClientMenu.text('missing_key_x'), nil)
        end
    )
end
