-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Switching a place off, on the real catalogue: which places have a switch (the list of tests/fixtures/switches.json is
-- also read by the site and by the browser preview of the menu), what is refused, and what a player sees go away.

return function(t)
    local Stubs = t.Stubs
    local test, check, eq = t.test, t.check, t.eq

    -- always there with nothing to set; always there with options; part of an island; room that stays without its decor;
    -- decor of the base map; places that share IPLs
    local BANK, STILTS, OFFICE, ISLAND, BAIL, GUNS, VILLA, VILLA2 =
        'kortz.interior.loadingbay',
        'gtao.apartment.midrange',
        'cayoperico.office.main',
        'cayoperico.island.main',
        'bounties.office.bail',
        'world.ammunation.chumash',
        'mansions.villa.richman',
        'mansions.villa.tongva'

    local function start(side, opts)
        opts = opts or {}
        opts.build = 3889
        local w = Stubs.env(side, opts)
        if opts.global then
            GlobalState['disdev-ipl'] = opts.global
        end
        local first = w.threads[1]
        w.threads = {}
        first()
        return w
    end

    -- state bag written by a server on which `change(Api)` was called
    local function bagAfter(change)
        start('server')
        if change then
            change(DisDevIpl.Api)
        end
        DisDevIpl.State.write()
        return GlobalState['disdev-ipl']
    end

    local function setOf(list)
        local set = {}
        for _, id in ipairs(list) do
            set[id] = true
        end
        return set
    end

    test('switch: the places without a switch and the rooms that stay are the ones of the fixture', function()
        start('server')
        local expected = Stubs.Json.decode(Stubs.readFile(Stubs.root .. '/tests/fixtures/switches.json'))
        local fixed, stays = setOf(expected.fixed), setOf(expected.roomStays)
        for _, entry in ipairs(DisDevIpl.Catalogue.list) do
            local on = DisDevIpl.Choices.switchable(entry)
            eq(on, not fixed[entry.id], entry.id .. ' switchable')
            eq(on and DisDevIpl.Choices.roomStays(entry), stays[entry.id] == true, entry.id .. ' roomStays')
            fixed[entry.id], stays[entry.id] = nil, nil
        end
        eq(next(fixed), nil, 'unknown id in fixed')
        eq(next(stays), nil, 'unknown id in roomStays')
    end)

    test('switch: a place without a switch is on, cannot go off, and says why', function()
        start('server')
        local Api = DisDevIpl.Api
        eq(Api.IsEnabled(BANK), true)
        local ok, reason, detail = Api.SetEnabled(BANK, false)
        eq(ok, false)
        eq(reason, 'not_switchable')
        eq(detail, nil)
        eq(Api.SetEnabled(BANK, true), true, 'already on: nothing to refuse')
        eq(DisDevIpl.State.modified(BANK), false)
        eq(Api.GetInterior(BANK).switchable, false)
        eq(Api.GetInterior(GUNS).switchable, true)
        eq(
            DisDevIpl.Commands.run({ 'disable', BANK })[1],
            '"' .. BANK .. '" is always part of the map: there is nothing to switch on or off'
        )
    end)

    test('switch: the rooms of the island follow the island', function()
        start('server')
        local Api = DisDevIpl.Api
        eq(Api.IsEnabled(OFFICE), false, 'the island is off out of the box')
        local ok, reason, detail = Api.SetEnabled(OFFICE, true)
        eq(ok, false)
        eq(reason, 'not_switchable')
        eq(detail, ISLAND)
        check(DisDevIpl.Commands.run({ 'enable', OFFICE })[1]:find('comes with "' .. ISLAND, 1, true))
        check(Api.SetEnabled(ISLAND, true))
        eq(Api.IsEnabled(OFFICE), true)
    end)

    test('switch: options of a place without a switch apply even when its group is off', function()
        start('server')
        local State, Api = DisDevIpl.State, DisDevIpl.Api
        State.groups.online = false
        State.write()
        eq(GlobalState['disdev-ipl'].e[STILTS], false, 'nothing asked: left alone')
        eq(Api.IsEnabled(STILTS), true, 'the room is there all the same')
        check(Api.SetStyle(STILTS, { options = { booze_a = true } }))
        State.write()
        eq(GlobalState['disdev-ipl'].e[STILTS], nil, 'choices were made: applied')
    end)

    test('switch: an old saved "off" of a place without a switch is forgotten', function()
        local w = start('server')
        DisDevIpl.Persist.save(BANK, { e = false })
        DisDevIpl.Persist.save(GUNS, { e = false })
        DisDevIpl.State.init()
        eq(DisDevIpl.State.modified(BANK), false)
        eq(DisDevIpl.State.modified(GUNS), true)
        check(w)
        eq((DisDevIpl.Persist.readAll())[BANK], nil, 'deleted from the KVP')
    end)

    test('switch: code to copy never switches a place that has no switch', function()
        start('client')
        local entry = DisDevIpl.Catalogue.byId[STILTS]
        local choices = DisDevIpl.Choices.defaults(entry)
        local text, empty = DisDevIpl.Snippet.build(entry, 'script', choices, { enabled = false })
        eq(empty, true, text)
    end)

    test('switch: IPLs the game loaded by itself go away when an admin switched the place off', function()
        local bag = bagAfter(function(Api)
            check(Api.SetEnabled(BAIL, false))
        end)
        eq(bag.o[BAIL], true)
        start('client', { global = bag })
        local entry = DisDevIpl.Catalogue.byId[BAIL]
        local wanted, _, removed = DisDevIpl.Apply.iplPlan()
        for name in pairs(DisDevIpl.Choices.allIpls(entry)) do
            eq(wanted[name], nil)
            eq(removed[name], true, name)
        end
        eq(removed[entry.ipls.room[1]], 'room')
        -- loaded by the game: removed, then given back when the admin resets the place
        local name = next(DisDevIpl.Choices.allIpls(entry))
        RequestIpl(name)
        DisDevIpl.Apply.syncIpls()
        check(not IsIplActive(name), 'removed')
        Stubs.bagChange('disdev-ipl', { i = {}, e = {}, o = {}, x = {} })
        check(IsIplActive(name), 'back')
    end)

    test('switch: an IPL another active place wants stays, and the menu says which place', function()
        local bag = bagAfter(function(Api)
            check(Api.SetEnabled(VILLA, false))
            check(Api.SetEnabled('mansions.villa.vinewood', false))
            local entry = DisDevIpl.Catalogue.byId[VILLA]
            local kept = DisDevIpl.Menu.summary(entry).keptBy
            eq(#kept, 2, 'its basement and the other villa')
            eq(kept[1].id, 'mansions.basement.richman')
            eq(kept[2].id, VILLA2)
            eq(#DisDevIpl.Menu.summary(DisDevIpl.Catalogue.byId[VILLA2]).keptBy, 0, 'on: nothing to say')
            eq(DisDevIpl.Menu.summary(DisDevIpl.Catalogue.byId[GUNS]).keptBy, nil)
        end)
        start('client', { global = bag })
        local wanted, _, removed = DisDevIpl.Apply.iplPlan()
        check(wanted.m25_2_mansion_props, 'still wanted by the other villa')
        eq(removed.m25_2_mansion_props, nil)
    end)

    test('switch: a change is also told for the places that depend on it', function()
        start('server')
        local Menu = DisDevIpl.Menu
        Menu.open[1] = true
        Menu.actor = 1
        check(DisDevIpl.Api.SetEnabled(ISLAND, true))
        eq(Menu.queued[ISLAND], 1)
        eq(Menu.queued[OFFICE], 0, 'its author must hear it too')
        Menu.actor = 0
    end)

    test('switch: a player who comes after the place was switched off finds the room without its decor', function()
        local bag = bagAfter(function(Api)
            check(Api.SetEnabled(GUNS, false))
        end)
        local w = start('client', { global = bag })
        local entry = DisDevIpl.Catalogue.byId[GUNS]
        local c = entry.coords
        local it = Stubs.addInterior(9, c.x, c.y, c.z, entry.archetype or 'v_gun')
        it.sets.GunStoreHooks = true -- left on by the game or by an earlier visit
        it.ready, it.needsPin = false, true
        w.pos = { x = c.x, y = c.y, z = c.z }
        for _ = 1, 3 do
            DisDevIpl.Watcher.tick()
        end
        eq(it.sets.GunStoreHooks, nil)
        eq(DisDevIpl.Watcher.off[GUNS], 'done')
        local before = it.refreshes
        DisDevIpl.Watcher.tick()
        eq(it.refreshes, before, 'written once')
        Stubs.bagChange('disdev-ipl', { i = {}, e = {}, o = {}, x = {} })
        DisDevIpl.Watcher.tick()
        check(it.sets.GunStoreHooks, 'switched on again: decor back')
        eq(DisDevIpl.Watcher.off[GUNS], nil)
    end)

    test('switch: a room loaded by the game is taken away, then given back, never requested before', function()
        local BANK2 = 'heist.bank.pacific'
        local bag = bagAfter(function(Api)
            check(Api.SetEnabled(BANK2, false))
        end)
        local w = start('client')
        local room = DisDevIpl.Catalogue.byId[BANK2].ipls.room[1]
        check(not DisDevIpl.Apply.loadedIpls[room], 'the game loads it, not this resource')
        RequestIpl(room) -- the game
        Stubs.bagChange('disdev-ipl', bag)
        check(not IsIplActive(room), 'gone')
        RequestIpl(room) -- loaded again behind our back: gone when the player comes near
        local c = DisDevIpl.Catalogue.byId[BANK2].coords
        w.pos = { x = c.x, y = c.y, z = c.z }
        DisDevIpl.Watcher.tick()
        check(not IsIplActive(room), 'gone again')
        Stubs.bagChange('disdev-ipl', { i = {}, e = {}, o = {}, x = {} })
        check(IsIplActive(room), 'back')
    end)

    test('switch: a custom MLO or a group that is off never takes the room of the game away', function()
        start('client')
        local entry = DisDevIpl.Catalogue.byId['heist.police.missionrow']
        local room = entry.ipls.room[1]
        RequestIpl(room)
        DisDevIpl.Apply.markConflict(entry)
        check(IsIplActive(room), 'conflict: left alone')
        Stubs.bagChange('disdev-ipl', { i = {}, e = { [entry.id] = false }, o = {}, x = {} })
        check(IsIplActive(room), 'group off: left alone')
    end)

    test('switch: a basement switched off keeps its walls while its villa holds the room', function()
        local BASEMENT = 'mansions.basement.richman'
        local bag = bagAfter(function(Api)
            check(Api.SetEnabled(BASEMENT, false))
            eq(DisDevIpl.Menu.summary(DisDevIpl.Catalogue.byId[BASEMENT]).keptBy[1].id, VILLA)
        end)
        local w = start('client', { global = bag })
        local entry = DisDevIpl.Catalogue.byId[BASEMENT]
        check(IsIplActive(entry.ipls.room[1]), 'loaded for the villa')
        local c = entry.coords
        local it = Stubs.addInterior(9, c.x, c.y, c.z, entry.archetype)
        local keep = DisDevIpl.Choices.keptSets(entry, entry.styles and entry.styles.default)
        for set in pairs(DisDevIpl.Choices.allSets(entry)) do
            it.sets[set] = not keep[set] or nil
        end
        w.pos = { x = c.x, y = c.y, z = c.z }
        DisDevIpl.Watcher.tick()
        for set in pairs(keep) do
            check(it.sets[set], set .. ' should be on')
        end
        for set in pairs(it.sets) do
            check(keep[set], set .. ' should be off')
        end
    end)
end
