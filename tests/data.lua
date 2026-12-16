-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Data tests: every interior of disdev-ipl/data/*.json read by the real catalogue code, plus the rules
-- that tie the entries together. Without data files yet, the sample fixture is checked instead.
-- When the studio's game data dumps are next to the repository (../docs/gta-data, never shipped), every IPL name is
-- also looked up in ipls.json and every archetype in mloInteriors.json.

-- Build of each DLC pack. basegame and patchday packs = 1.
local PACK_BUILD = {
    mpvinewood = 2060,
    mpheist3 = 2060,
    mpsum = 2060,
    mpheist4 = 2189,
    mptuner = 2372,
    mpsecurity = 2545,
    mpsum2 = 2699,
    mpchristmas3 = 2802,
    mp2023_01 = 2944,
    mp2023_02 = 3095,
    mp2024_01 = 3258,
    mp2024_02 = 3407,
    mp2025_01 = 3570,
    mp2025_02 = 3751,
    mp2026_01 = 3889,
}
-- Packs released after the v3717 data dump: their IPLs cannot be in ipls.json
local AFTER_DUMP = { mp2025_02 = true, mp2026_01 = true }

local function packBuild(dlc)
    if dlc == 'basegame' or dlc:match('^patchday') then
        return 1
    end
    if PACK_BUILD[dlc] then
        return PACK_BUILD[dlc]
    end
    if dlc:match('g9ec') then
        return nil -- Enhanced only: minBuild free, enhancedOnly must be true
    end
    if dlc:match('^mp') or dlc:match('^spupgrade') or dlc:match('^patch') then
        return 1604
    end
    return nil
end

return function(t)
    local Stubs = t.Stubs
    local test, check, eq = t.test, t.check, t.eq

    -- data files of the resource: the ones of data/index.json, else one file per pack (as the resource reads them)
    local function dataFiles()
        local dir = Stubs.resource .. '/data'
        local index = Stubs.readFile(dir .. '/index.json')
        local names = {}
        if index then
            local data = Stubs.Json.decode(index)
            for _, n in ipairs(data.files or data) do
                names[#names + 1] = n
            end
        else
            Stubs.env('server', { files = {} })
            for _, pack in ipairs(DisDevIpl.Catalogue.PACK_FILES) do
                if Stubs.readFile(dir .. '/' .. pack .. '.json') then
                    names[#names + 1] = pack .. '.json'
                end
            end
        end
        local files = {}
        for _, n in ipairs(names) do
            files['data/' .. n] = Stubs.readFile(dir .. '/' .. n)
        end
        files['data/index.json'] = index
        return files, #names
    end

    local files, count = dataFiles()
    local real = count > 0
    if not real then
        files = Stubs.sampleFiles()
    end
    t.note(real and ('data: %d catalogue file(s)'):format(count) or 'data: no catalogue yet, sample fixture checked')

    local function load()
        Stubs.env('server', { files = files, build = 3889 })
        Stubs.runThreads()
        return DisDevIpl.Catalogue
    end

    test('data: every entry is read without error', function()
        local C = load()
        eq(#C.errors, 0, table.concat(C.errors, '\n  '))
        check(#C.list > 0, 'no interior')
    end)

    test('data: the catalogue loads in slices (Wait between them) and is swapped in only at the end', function()
        for _, side in ipairs({ 'server', 'client' }) do
            Stubs.env(side, { files = files, build = 3889 })
            local waits, sizes = 0, {}
            _G.Wait = function()
                waits = waits + 1
                sizes[#DisDevIpl.Catalogue.list] = true -- empty until the swap, whole after it (first IPL sync)
            end
            local threads = Stubs.w.threads
            Stubs.w.threads = {}
            threads[1]()
            check(#DisDevIpl.Catalogue.list > 0, side .. ': catalogue loaded')
            sizes[0], sizes[#DisDevIpl.Catalogue.list] = nil, nil
            eq(next(sizes), nil, side .. ': a partial catalogue was visible between two slices')
            -- server: about 3 ms per tick, client: about 0.5 ms per frame (one unit = one place, about 0.1 ms)
            check(waits >= (side == 'server' and 15 or 80), ('%s: only %d slices'):format(side, waits))
        end
    end)

    test('data: the first IPL requests are spread over frames, a state written meanwhile is applied', function()
        Stubs.env('client', { files = files, build = 3889 })
        local Apply = DisDevIpl.Apply
        local perFrame, worst, changed = 0, 0, false
        local request = _G.RequestIpl
        _G.RequestIpl = function(name)
            perFrame = perFrame + 1
            worst = math.max(worst, perFrame)
            request(name)
        end
        _G.Wait = function()
            perFrame = 0
            if not changed and next(Apply.loadedIpls) then
                changed = true
                local off = {}
                for _, e in ipairs(DisDevIpl.Catalogue.list) do
                    off[e.id] = false
                end
                Apply.setGlobal({ e = off })
            end
        end
        Stubs.w.threads[1]()
        check(changed and worst <= DisDevIpl.Client.IPLS_PER_FRAME, ('%d requests in one frame'):format(worst))
        eq(next(Apply.loadedIpls), nil, 'everything switched off meanwhile is removed before the client is ready')
        check(DisDevIpl.Client.ready)
    end)

    test('data: the style read alone is the one of the effective choices', function()
        local C = load()
        local S = DisDevIpl.State
        for _, e in ipairs(C.list) do
            eq(S.style(e), S.effective(e).style, e.id)
        end
    end)

    test('data: minBuild is the build of the DLC pack, enhancedOnly for g9ec packs', function()
        local C = load()
        for _, e in ipairs(C.list) do
            if e.dlc:match('g9ec') then
                check(e.enhancedOnly, e.id .. ': g9ec pack must be enhancedOnly')
            elseif not (e.sources[1] == 'sample') then
                local b = packBuild(e.dlc)
                check(b, e.id .. ': unknown dlc pack ' .. e.dlc)
                eq(e.minBuild, b, e.id .. ' minBuild')
            end
        end
    end)

    test('data: exclusiveWith is mutual', function()
        local C = load()
        for _, e in ipairs(C.list) do
            for _, other in ipairs(e.exclusiveWith) do
                local o = C.byId[other]
                local back = false
                for _, x in ipairs(o.exclusiveWith) do
                    back = back or x == e.id
                end
                check(back, ('%s lists %s as exclusive but not the other way'):format(e.id, other))
            end
        end
    end)

    test('data: two interiors active by default never fight over the same place', function()
        local C = load()
        local Ch = DisDevIpl.Choices
        local function exclusive(a, b)
            for _, x in ipairs(a.exclusiveWith) do
                if x == b.id then
                    return true
                end
            end
            return false
        end
        local defaults = {}
        for _, e in ipairs(C.list) do
            if e.default then
                defaults[#defaults + 1] = e
            end
        end
        for i = 1, #defaults do
            local a = defaults[i]
            local ia = Ch.allIpls(a)
            for j = i + 1, #defaults do
                local b = defaults[j]
                if not exclusive(a, b) then
                    -- a shared IPL is fine (requested once for both); one removing what the other loads is a fight
                    local ib = Ch.allIpls(b)
                    for _, name in ipairs(a.ipls.remove) do
                        check(not ib[name], ('%s removes %s that %s loads'):format(a.id, name, b.id))
                    end
                    for _, name in ipairs(b.ipls.remove) do
                        check(not ia[name], ('%s removes %s that %s loads'):format(b.id, name, a.id))
                    end
                    local dx, dy, dz = a.coords.x - b.coords.x, a.coords.y - b.coords.y, a.coords.z - b.coords.z
                    if a.archetype and b.archetype and a.archetype ~= b.archetype then
                        check(
                            dx * dx + dy * dy + dz * dz > 4.0,
                            ('%s and %s: two archetypes at the same place, declare them exclusive'):format(a.id, b.id)
                        )
                    end
                end
            end
        end
    end)

    test('data: every named sign has its definition', function()
        local C = load()
        -- known signs whose render target is still to be read in game (docs/catalogue-format.md): not drawn until then
        local pending = {}
        local waiting = {}
        for _, e in ipairs(C.list) do
            if type(e.signage) == 'string' and not C.signage[e.signage] then
                check(pending[e.signage], e.id .. ': sign "' .. e.signage .. '" has no definition')
                waiting[#waiting + 1] = e.id
            end
        end
        if #waiting > 0 then
            t.note(
                ('data: %d sign(s) without definition yet (not drawn): %s'):format(
                    #waiting,
                    table.concat(waiting, ', ')
                )
            )
        end
    end)

    test('data: a sign whose style follows the decor has a value for every style of its interiors', function()
        local C = load()
        local used = 0
        for _, e in ipairs(C.list) do
            local def = C.signageOf(e)
            if def and def.styleParam and e.styles then
                for _, style in ipairs(e.styles.values) do
                    check(
                        math.type(def.styleParam[style]) == 'integer',
                        e.id .. ': no sign style for "' .. style .. '"'
                    )
                end
                used = used + 1
            end
        end
        check(used >= 4, 'the four CEO offices use a decor-dependent sign')
    end)

    test('data: every file of data/ is read by the resource (data/index.json or a known pack name)', function()
        local dir = Stubs.resource .. '/data'
        local windows = package.config:sub(1, 1) == '\\'
        local cmd = windows and ('dir /b "%s" 2>nul'):format((dir:gsub('/', '\\')))
            or ('ls "%s" 2>/dev/null'):format(dir)
        local listing = io.popen(cmd)
        if not listing then
            return
        end
        local read = {}
        for name in pairs(files) do
            read[name:match('^data/(.+)$') or name] = true
        end
        for line in listing:lines() do
            local name = line:match('^%s*(.-)%s*$')
            -- previews.json is read by the menu pictures (client/pictures.lua), not by the catalogue
            if name:match('%.json$') and name ~= 'index.json' and name ~= 'previews.json' then
                check(
                    read[name],
                    ('data/%s is never read: add it to data/index.json or name it after its pack'):format(name)
                )
            end
        end
        listing:close()
    end)

    test('data: tint min of the arena workshop (the game tints 1 to 9)', function()
        local C = load()
        local Ch = DisDevIpl.Choices
        local arena = C.byId['arena.workshop.main']
        eq(arena.tint.min, 1)
        eq(arena.tint.default, 1)
        check(not Ch.validate(arena, { tint = 0 }), '0 refused')
        check(Ch.validate(arena, { tint = 9 }))
        eq(C.byId['tuner.methlab.main'].tint.min, 0, 'min 0 when absent')
    end)

    test('data: every special tag is handled by client/specials.lua', function()
        local C = load()
        local handled = {
            ['cayoperico-island'] = true,
            northyankton = true,
            exteriorCull = true,
            mansionGenericSwap = true,
            yachtWater = true,
            hideModel = true,
            object = true,
        }
        local later = { officeSafeDoors = true } -- known, data still to be read in game (docs/catalogue-format.md)
        local waiting = {}
        for _, e in ipairs(C.list) do
            for _, tag in ipairs(e.special) do
                local name = tag:match('^([%w%-]+)')
                check(handled[name] or later[name], ('%s: unknown special tag "%s"'):format(e.id, tag))
                if later[name] then
                    waiting[#waiting + 1] = e.id .. ': ' .. tag
                end
            end
        end
        if #waiting > 0 then
            t.note(('data: %d special tag(s) not handled yet: %s'):format(#waiting, table.concat(waiting, ', ')))
        end
        -- hideModel arguments read by the real client code
        Stubs.env('client', { files = files })
        Stubs.w.threads[1]()
        for _, e in ipairs(DisDevIpl.Catalogue.list) do
            for _, arg in ipairs(DisDevIpl.Specials.args(e, 'hideModel')) do
                check(DisDevIpl.Specials.parseHide(arg), ('%s: hideModel "%s" must be model@x,y,z'):format(e.id, arg))
            end
            for _, arg in ipairs(DisDevIpl.Specials.args(e, 'object')) do
                check(
                    DisDevIpl.Specials.parseObject(arg),
                    ('%s: object "%s" must be model@x,y,z,heading[#room]'):format(e.id, arg)
                )
            end
        end
    end)

    -- Cross-check with the studio's game data dumps (only next to the studio, never in the public repository)
    local dumps = Stubs.root .. '/../docs/gta-data'
    local iplsText = real and Stubs.readFile(dumps .. '/ipls.json') or nil
    if iplsText then
        test('data: IPLs missing from the game data dump are listed (ipls.json, v3717)', function()
            local C = load()
            local known = {}
            for _, ipl in ipairs(Stubs.Json.decode(iplsText)) do
                known[ipl.Name:lower()] = true
            end
            local missing = {}
            for _, e in ipairs(C.list) do
                if not AFTER_DUMP[e.dlc] then
                    local names = DisDevIpl.Util.copy(DisDevIpl.Choices.allIpls(e))
                    for _, name in ipairs(e.ipls.remove) do
                        names[name] = true
                    end
                    for name in pairs(names) do
                        if not known[name:lower()] then
                            missing[#missing + 1] = ('%s: %s'):format(e.id, name)
                        end
                    end
                end
            end
            table.sort(missing)
            -- the dump has no LOD, light or interior placement IPLs: listed to check in game, not an error
            if #missing > 0 then
                t.note(
                    ('data: %d IPL(s) not in ipls.json, to check in game:\n  %s'):format(
                        #missing,
                        table.concat(missing, '\n  ')
                    )
                )
            end
        end)
        local mloText = Stubs.readFile(dumps .. '/mloInteriors.json')
        test('data: every archetype exists in the game data (mloInteriors.json)', function()
            local C = load()
            local known = {}
            for _, m in ipairs(Stubs.Json.decode(mloText or '[]')) do
                known[m.Name:lower()] = true
            end
            local missing = {}
            for _, e in ipairs(C.list) do
                if not AFTER_DUMP[e.dlc] then
                    for _, a in ipairs(e.archetypes) do
                        if not known[a:lower()] then
                            missing[#missing + 1] = ('%s: %s'):format(e.id, a)
                        end
                    end
                end
            end
            table.sort(missing)
            check(
                #missing == 0,
                ('%d archetype(s) not in mloInteriors.json:\n  %s'):format(#missing, table.concat(missing, '\n  '))
            )
        end)
    end

    test('data: a villa tints the tint set of its style and its wallpaper only', function()
        local C = load()
        local villa = C.byId['mansions.villa.vinewood']
        if not villa then
            note('data: mansions.villa.vinewood not in this catalogue, skipped')
            return
        end
        local Ch = DisDevIpl.Choices
        local eff = Ch.merge(villa, { style = 'loft', tint = 2, variants = { wallpaper = 'safari' } })
        local plan = Ch.plan(villa, eff)
        eq(plan.tints['set_style_loft_tint'], 2)
        eq(plan.tints['set_wallpaper_safari'], 2)
        eq(plan.sets['set_style_cali_tint'], nil, 'tint set of another style stays off')
        eq(plan.sets['set_wallpaper_deco'], nil, 'other wallpapers stay off')
    end)

    test('data: special behaviours run only for active interiors and are given back', function()
        Stubs.env('server', { files = files, build = 3889 })
        Stubs.runThreads()
        local g = GlobalState['disdev-ipl']
        local w = Stubs.env('client', { files = files, build = 3889 })
        GlobalState['disdev-ipl'] = g
        w.threads[1]()
        local Sp, W = DisDevIpl.Specials, DisDevIpl.Watcher
        -- hideModel: hidden at start for an active interior
        local hidden = 0
        for _ in pairs(Sp.hidden) do
            hidden = hidden + 1
        end
        for _, e in ipairs(DisDevIpl.Catalogue.list) do
            if #Sp.args(e, 'hideModel') > 0 and DisDevIpl.Apply.isActive(e) then
                hidden = hidden - #Sp.args(e, 'hideModel')
            end
        end
        eq(hidden, 0, 'one hide per hideModel tag of an active interior')
        -- villa swap: generic IPL removed near, given back away
        for _, m in ipairs(Sp.mansions) do
            local e = m.entry
            if DisDevIpl.Apply.isActive(e) then
                local ipl = m.ipls[1]
                w.ipls[ipl] = true
                w.pos = { x = e.coords.x, y = e.coords.y, z = e.coords.z }
                W.tick()
                check(not w.ipls[ipl], e.id .. ': generic IPL removed near the villa')
                w.pos = { x = 9000.0, y = 9000.0, z = 0.0 }
                W.tick()
                check(w.ipls[ipl], e.id .. ': generic IPL given back')
            end
        end
        -- stop gives everything back
        Sp.stopAll()
        eq(next(Sp.hidden), nil)
        eq(next(Sp.culls), nil)
    end)

    test('data: the arcade places its cabinets and the hidden door follows the passage choice', function()
        local ARCADE = 'casinoheist.arcade.main'
        local DOOR = Stubs.joaat('ch_prop_arcade_fortune_door_01a')
        local function visit(setup)
            Stubs.env('server', { files = files, build = 3889 })
            Stubs.runThreads()
            if setup then
                setup(DisDevIpl.Api)
            end
            local g = GlobalState['disdev-ipl']
            local w = Stubs.env('client', { files = files, build = 3889 })
            GlobalState['disdev-ipl'] = g
            w.threads[1]()
            local e = DisDevIpl.Catalogue.byId[ARCADE]
            Stubs.addInterior(1, e.coords.x, e.coords.y, e.coords.z, e.archetype)
            w.pos = { x = e.coords.x, y = e.coords.y, z = e.coords.z }
            local before = #w.threads
            DisDevIpl.Watcher.tick()
            for i = before + 1, #w.threads do
                w.threads[i]()
            end
            return w, e
        end
        local function doorYaw(w)
            for handle, o in pairs(w.live or {}) do
                if o.model == DOOR then
                    return w.rotations[handle]
                end
            end
        end
        local w, e = visit()
        local wanted = #DisDevIpl.Specials.objectsOf(e, DisDevIpl.Apply.effective(e))
        check(wanted > 40, 'a full arcade: cabinets, their props and the door')
        eq(w.objects, wanted, 'every object placed')
        eq(doorYaw(w), 90, 'passage open by default')
        -- one option off: only its objects go, nothing else is created again
        local created = w.created
        DisDevIpl.Apply.previews[ARCADE] = { options = { machine_claw = false } }
        DisDevIpl.Watcher.invalidate()
        eq(w.created, created, 'nothing created again')
        eq(w.objects, wanted - #e.options.machine_claw.objects)
        -- derelict arcade: no cabinet, the door stays
        DisDevIpl.Apply.previews[ARCADE] = { style = 'derelict' }
        DisDevIpl.Watcher.invalidate()
        eq(w.objects, 1, 'only the door in the derelict arcade')
        -- leaving deletes everything
        w.pos = { x = 9000.0, y = 9000.0, z = 0.0 }
        DisDevIpl.Watcher.tick()
        eq(w.objects, 0)
        -- closed passage, set by the server export for everyone
        w = visit(function(Api)
            check(Api.SetPassage(false, { persist = false }))
            eq(select(2, Api.SetPassage('yes')), 'invalid_choice')
        end)
        eq(doorYaw(w), 0, 'passage closed')
    end)

    test('data: the client applies every interior of the catalogue without error', function()
        -- server with every interior switched on, then a client that visits each of them (fake ready interiors)
        Stubs.env('server', { files = files, build = 3889 })
        Stubs.runThreads()
        for _, e in ipairs(DisDevIpl.Catalogue.list) do
            DisDevIpl.State.setEnabled(e.id, true, false)
        end
        local g = GlobalState['disdev-ipl']
        local w = Stubs.env('client', { files = files, build = 3889 })
        GlobalState['disdev-ipl'] = g
        w.threads[1]()
        local W = DisDevIpl.Watcher
        for i, e in ipairs(DisDevIpl.Catalogue.list) do
            w.interiors = {}
            Stubs.addInterior(i, e.coords.x, e.coords.y, e.coords.z, e.archetype)
            w.pos = { x = e.coords.x, y = e.coords.y, z = e.coords.z }
            W.tick()
            if DisDevIpl.Apply.isActive(e) then
                check(DisDevIpl.ClientApi.IsReady(e.id), e.id .. ' not applied')
            end
            w.pos = { x = 9000.0, y = 9000.0, z = 0.0 }
            W.tick()
        end
    end)
end
