-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Logic tests: the real files of the resource, loaded in the order of the real fxmanifest.lua, against
-- fake natives (tests/lib/stubs.lua) and the sample interiors of tests/fixtures/sample.json.

return function(t)
    local Stubs = t.Stubs
    local test, check, eq = t.test, t.check, t.eq

    -- deep comparison of plain values (lists of params, call logs)
    local function show(v)
        if type(v) ~= 'table' then
            return type(v) == 'string' and ('%q'):format(v) or tostring(v)
        end
        local parts = {}
        for i = 1, #v do
            parts[i] = show(v[i])
        end
        return '{' .. table.concat(parts, ', ') .. '}'
    end
    local function same(a, b, msg)
        eq(show(a), show(b), msg)
    end

    local OFFICE, PILLBOX, DESTROYED, BUNKER, KORTZ, G9 =
        'executive.office.arcadius',
        'world.hospital.pillbox',
        'world.hospital.pillbox_destroyed',
        'gunrunning.bunker.interior',
        'kortz.vault.main',
        'enhanced.garage.sample'

    local function server(opts)
        opts = opts or {}
        opts.files = opts.files or Stubs.sampleFiles()
        opts.build = opts.build or 3889
        local w = Stubs.env('server', opts)
        if not opts.noStart then
            Stubs.runThreads()
        end
        return w
    end

    local function client(opts)
        opts = opts or {}
        opts.files = opts.files or Stubs.sampleFiles()
        local w = Stubs.env('client', opts)
        if opts.global then
            GlobalState['disdev-ipl'] = opts.global
        end
        local start = w.threads[1]
        w.threads = {}
        start()
        return w
    end

    -- Catalogue ------------------------------------------------------------------------------------------------
    test('catalogue: sample reads without error, sorted by id, archetype hash unsigned', function()
        server()
        local C = DisDevIpl.Catalogue
        eq(#C.errors, 0, table.concat(C.errors, '; '))
        eq(#C.list, 7)
        check(C.list[1].id < C.list[2].id)
        local office = C.byId[OFFICE]
        local h = Stubs.joaat('ex_int_office_02b_dlc') & 0xFFFFFFFF
        check(h >= 0 and office.archetypeHashes[h], 'unsigned hash of the first archetype')
        check(office.archetypeHashes[Stubs.joaat('ex_int_office_01a_dlc') & 0xFFFFFFFF], 'list of archetypes')
        eq(next(C.byId['northyankton.map.prologue'].archetypeHashes), nil, 'null archetype: no check')
        eq(office.group, 'online')
        eq(C.byId[PILLBOX].group, 'world')
    end)

    test('catalogue: a bad entry is left out with a clear error, the others stay', function()
        local files = Stubs.sampleFiles()
        files['data/index.json'] = '{ "files": ["sample.json", "bad.json"] }'
        files['data/bad.json'] = '[{ "id": "x.y.z", "coords": [1, 2, 3], "styles": { "default": "gold", "values": ["a"] } },'
            .. ' { "id": "BAD id" , "coords": [1,2,3] }]'
        server({ files = files })
        local C = DisDevIpl.Catalogue
        eq(#C.list, 7)
        eq(#C.errors, 2, table.concat(C.errors, '; '))
        check(C.errors[1]:find('styles.default "gold"', 1, true), C.errors[1])
    end)

    test('catalogue: a name or a special tag with a control character is refused (written in code comments)', function()
        local files = Stubs.sampleFiles()
        files['data/index.json'] = '{ "files": ["sample.json", "bad.json"] }'
        files['data/bad.json'] = '[{ "id": "x.y.a", "name": "A\\nRemoveIpl(1)", "coords": [1, 2, 3] },'
            .. ' { "id": "x.y.b", "name": "B", "coords": [1, 2, 3], "special": ["exteriorCull:a\\rb"] },'
            .. ' { "id": "x.y.c", "name": "C (fine)", "coords": [1, 2, 3] }]'
        server({ files = files })
        local C = DisDevIpl.Catalogue
        eq(#C.errors, 2, table.concat(C.errors, '; '))
        check(C.errors[1]:find('name must be one line', 1, true), C.errors[1])
        check(C.errors[2]:find('special[1] must be one line', 1, true), C.errors[2])
        check(C.byId['x.y.c'] and not C.byId['x.y.a'] and not C.byId['x.y.b'])
    end)

    test('catalogue: an entry point is measured unless entryVerified is false (candidate from a source)', function()
        local files = Stubs.sampleFiles()
        files['data/index.json'] = '{ "files": ["sample.json", "more.json"] }'
        files['data/more.json'] = '[{ "id": "x.y.a", "coords": [1, 2, 3], "entry": [4, 5, 6, 90] },'
            .. ' { "id": "x.y.b", "coords": [1, 2, 3], "entry": [4, 5, 6, 90], "entryVerified": false }]'
        server({ files = files })
        local C = DisDevIpl.Catalogue
        eq(#C.errors, 0, table.concat(C.errors, '; '))
        eq(C.byId['x.y.a'].entry.verified, true)
        eq(C.byId['x.y.b'].entry.verified, false)
        eq(C.byId['x.y.b'].entry.w, 90)
    end)

    test('catalogue: a yacht gets its model, colour, railings and lighting from its position (S5 freemode)', function()
        local files = Stubs.sampleFiles()
        files['data/index.json'] = '{ "files": ["sample.json", "more.json"] }'
        files['data/more.json'] = '[{ "id": "yacht.t.a", "coords": [1, 2, 3], "yacht": { "at": [100, 200, 5, 90] } },'
            .. ' { "id": "yacht.t.b", "coords": [1, 2, 3], "yacht": { "at": [100, 200, 5, 90], "jacuzzi": false } },'
            .. ' { "id": "yacht.t.c", "coords": [1, 2, 3], "yacht": { "at": [1, 2, 3, 0] }, "variants": {} }]'
        server({ files = files })
        local C, Ch = DisDevIpl.Catalogue, DisDevIpl.Choices
        eq(#C.errors, 1, 'a yacht with its own variants is refused')
        local a = C.byId['yacht.t.a']
        eq(a.styles.default, 'orion')
        eq(#a.styles.values, 3)
        local eff = Ch.merge(a)
        eq(eff.variants.orion_colour, 'col_pacific')
        local function models(list)
            local out = {}
            for _, o in ipairs(list) do
                out[#out + 1] = o.model .. (o.tint and ('~' .. o.tint) or '')
            end
            table.sort(out)
            return table.concat(out, ' ')
        end
        -- Orion: model tinted with the colour, one colour part, railing a, three radars, lighting 1, no jacuzzi
        eq(
            models(Ch.objects(a, eff)),
            'apa_mp_apa_y1_l1a apa_mp_apa_yacht_o1_rail_a apa_mp_apa_yacht_option1_cola apa_mp_apa_yacht_option1~0'
                .. ' apa_mp_apa_yacht_radar_01a apa_mp_apa_yacht_radar_01a apa_mp_apa_yacht_radar_01a'
        )
        local first = Ch.objects(a, eff)[1]
        eq(first.z, 20.0)
        eq(first.heading, 90.0)
        -- heading 90: the jacuzzi offset (-50.8, -1.98) turns to (+1.98, -50.8)
        local pisces = Ch.merge(a, { style = 'pisces', variants = { pisces_colour = 'col_ruby' } })
        local jac
        for _, o in ipairs(Ch.objects(a, pisces)) do
            if o.model == 'apa_mp_apa_yacht_jacuzzi_ripple1' then
                jac = o
            end
        end
        assert(jac, 'Pisces has the jacuzzi water')
        eq(jac.tint, 11)
        assert(
            math.abs(jac.x - 101.980) < 0.01 and math.abs(jac.y - 149.194) < 0.01,
            ('jacuzzi at %f %f'):format(jac.x, jac.y)
        )
        local b = C.byId['yacht.t.b']
        for _, o in ipairs(Ch.objects(b, Ch.merge(b, { style = 'aquarius' }))) do
            assert(o.model ~= 'apa_mp_apa_yacht_jacuzzi_ripple1', 'no jacuzzi when jacuzzi is false')
        end
    end)

    test('catalogue: without index.json the pack files are looked for and missing ones skipped', function()
        local files = { ['data/mpexecutive.json'] = Stubs.readFile(Stubs.root .. '/tests/fixtures/sample.json') }
        server({ files = files })
        eq(#DisDevIpl.Catalogue.list, 7)
        eq(#DisDevIpl.Catalogue.errors, 0)
    end)

    test('catalogue: IPL builds are known from the interiors (LoadIpl check)', function()
        server()
        eq(DisDevIpl.Catalogue.iplBuild['sample_kortz_ipl'], 3889)
        eq(DisDevIpl.Catalogue.iplBuild['ex_dt1_02_office_02b'], 1604)
    end)

    -- Choices -------------------------------------------------------------------------------------------------
    test('choices: merge priority preview > view > global > config > default', function()
        server()
        local Ch, entry = DisDevIpl.Choices, DisDevIpl.Catalogue.byId[OFFICE]
        local def = Ch.merge(entry)
        eq(def.style, 'rich')
        eq(def.options.booze, true)
        eq(def.options.cash, false)
        local cfg = { style = 'warm' }
        local global = { options = { cash = true } }
        local view = { style = 'rich', options = { booze = false } }
        local preview = { style = 'warm' }
        eq(Ch.merge(entry, cfg).style, 'warm')
        local m = Ch.merge(entry, cfg, global, view)
        eq(m.style, 'rich')
        eq(m.options.cash, true)
        eq(m.options.booze, false)
        eq(Ch.merge(entry, cfg, global, view, preview).style, 'warm')
    end)

    test('choices: a bad field refuses the whole layer and lists the values', function()
        server()
        local Ch, entry = DisDevIpl.Choices, DisDevIpl.Catalogue.byId[OFFICE]
        local ok, reason, msg = Ch.validate(entry, { style = 'gold' })
        check(not ok and reason == 'invalid_choice')
        check(msg:find('styles: warm, rich', 1, true), msg)
        check(not Ch.validate(entry, { style = 'warm', options = { cash = 'yes' } }))
        check(not Ch.validate(entry, { options = { unknown = true } }))
        check(not Ch.validate(entry, { colour = 1 }))
        check(not Ch.validate(entry, { tint = 1 }), 'office has no tint')
        check(not Ch.validate(entry, 'warm'))
        check(not Ch.validate(entry, { sign = ('x'):rep(33) }))
        check(not Ch.validate(entry, { sign = 'a\nb' }))
        check(not Ch.validate(entry, { sign = '~r~Red' }), 'game colour code refused')
        check(not Ch.validate(entry, { sign = '<font size="99">Big' }), 'markup refused')
        check(Ch.validate(entry, { sign = 'Élan Corp' }))
        local bunker = DisDevIpl.Catalogue.byId[BUNKER]
        check(Ch.validate(bunker, { tint = 9 }))
        check(not Ch.validate(bunker, { tint = 10 }))
        check(not Ch.validate(bunker, { tint = -1 }))
        check(not Ch.validate(bunker, { tint = 2.5 }))
        local opts = {}
        for i = 1, 70 do
            opts['o' .. i] = true
        end
        check(not Ch.validate(bunker, { options = opts }))
    end)

    test('choices: plan of a style by IPL and a style by entity sets', function()
        server()
        local Ch = DisDevIpl.Choices
        local office = DisDevIpl.Catalogue.byId[OFFICE]
        local p = Ch.plan(office, Ch.merge(office, { style = 'warm' }))
        check(p.ipls['ex_dt1_02_office_01a'] and not p.ipls['ex_dt1_02_office_02b'])
        check(p.sets['sample_booze'] and not p.sets['sample_cash'])
        local bunker = DisDevIpl.Catalogue.byId[BUNKER]
        local q = Ch.plan(bunker, Ch.merge(bunker, { style = 'b', tint = 4 }))
        check(q.sets['sample_style_b'] and not q.sets['sample_style_a'])
        eq(q.tints['sample_style_b'], 4)
        eq(#q.timecycles, 1)
        eq(#Ch.plan(bunker, Ch.merge(bunker)).timecycles, 0, 'timecycle only for style b')
    end)

    test('choices: only the difference is applied', function()
        server()
        local Ch = DisDevIpl.Choices
        local bunker = DisDevIpl.Catalogue.byId[BUNKER]
        local plan = Ch.plan(bunker, Ch.merge(bunker, { style = 'b' }))
        local active = { sample_style_a = true, sample_security = false }
        local on, off = Ch.setDelta(bunker, plan, function(s)
            return active[s]
        end)
        eq(table.concat(on, ','), 'sample_floor,sample_lights_on,sample_style_b')
        eq(table.concat(off, ','), 'sample_style_a')
        active = { sample_style_b = true, sample_floor = true, sample_lights_on = true }
        on, off = Ch.setDelta(bunker, plan, function(s)
            return active[s]
        end)
        eq(#on + #off, 0)
    end)

    test('choices: tints groups and variants (FORMAT CHANGES)', function()
        server()
        local Ch, bunker = DisDevIpl.Choices, DisDevIpl.Catalogue.byId[BUNKER]
        local def = Ch.merge(bunker)
        eq(def.tints.floor, 0)
        eq(def.variants.lights, 'on')
        eq(def.variants.sign, false, 'null default = none')
        check(Ch.validate(bunker, { tints = { floor = 3 }, variants = { lights = 'off', sign = 'neon' } }))
        check(Ch.validate(bunker, { variants = { lights = false } }), 'false = none')
        local ok, _, msg = Ch.validate(bunker, { variants = { lights = 'dim' } })
        check(not ok and msg:find('values: off, on', 1, true), msg)
        check(not Ch.validate(bunker, { tints = { floor = 4 } }))
        check(not Ch.validate(bunker, { tints = { wall = 1 } }))
        check(not Ch.validate(bunker, { variants = { nope = 'x' } }))
        local p =
            Ch.plan(bunker, Ch.merge(bunker, { variants = { lights = 'off', sign = 'neon' }, tints = { floor = 2 } }))
        check(not p.sets['sample_lights_on'] and p.sets['sample_neon'] and p.ipls['sample_neon_ipl'])
        check(p.sets['sample_floor'], 'tint-only set always on')
        eq(p.tints['sample_floor'], 2)
        local all = Ch.allIpls(bunker)
        check(all['sample_neon_ipl'])
        local compact = Ch.compact(bunker, { variants = { lights = 'on', sign = 'neon' }, tints = { floor = 0 } })
        eq(compact.variants.sign, 'neon')
        eq(compact.variants.lights, nil)
        eq(compact.tints, nil)
    end)

    test('command: tint groups and variants', function()
        server()
        local run = DisDevIpl.Commands.run
        eq(run({ 'tint', BUNKER, 'floor', '2' })[1], BUNKER .. ': tint floor 2')
        eq(DisDevIpl.Api.GetStyle(BUNKER).tints.floor, 2)
        eq(run({ 'variant', BUNKER, 'lights', 'off' })[1], BUNKER .. ': variant lights off')
        eq(run({ 'variant', BUNKER, 'sign', 'none' })[1], BUNKER .. ': variant sign none')
        check(run({ 'variant', BUNKER, 'lights', 'dim' })[1]:find('values: off, on', 1, true))
    end)

    -- Build -----------------------------------------------------------------------------------------------------
    test('build: too recent and Enhanced only interiors are skipped with their reason', function()
        local w = server({ build = 2802 })
        local S, Api = DisDevIpl.State, DisDevIpl.Api
        eq(S.skipped[KORTZ].reason, 'needs_build')
        eq(S.skipped[KORTZ].build, 3889)
        eq(S.skipped[G9].reason, 'enhanced_only')
        local ok, reason, build = Api.SetStyle(KORTZ, {})
        check(not ok and reason == 'needs_build' and build == 3889)
        check(Stubs.logged('2 need a newer build') == false, 'enhanced only is not a newer build')
        check(Stubs.logged('1 need a newer build (sv_enforceGameBuild 3889+)'), w.logs[1])
        check(Stubs.logged('Details: ipl info'))
    end)

    test('build: unset convar = 1604, summary line on a full build', function()
        server({ build = 0 })
        eq(DisDevIpl.Build.number, 1604)
        Stubs.env('server', { files = Stubs.sampleFiles(), build = 3889 })
        Stubs.runThreads()
        check(Stubs.logged('1.0.0 ready: 6 interiors on build 3889 (Legacy), 1 skipped, 0 conflicts.'), Stubs.w.logs[1])
    end)

    test('build: client detects Enhanced from the probe model', function()
        client({ enhanced = true, build = 3889 })
        eq(DisDevIpl.Build.platform, 'enhanced')
        check(DisDevIpl.Build.check(DisDevIpl.Catalogue.byId[G9]))
        client({ build = 3889 })
        eq(DisDevIpl.Build.platform, 'legacy')
        check(not DisDevIpl.Build.check(DisDevIpl.Catalogue.byId[G9]))
    end)

    -- Server state --------------------------------------------------------------------------------------------
    test('state: SetStyle is checked, published compact, refused calls change nothing', function()
        server()
        local Api = DisDevIpl.Api
        local rev = GlobalState['disdev-ipl'].r
        local ok, reason = Api.SetStyle('nope.nope', { style = 'warm' })
        check(not ok and reason == 'unknown_interior')
        check(Stubs.logged('SetStyle: unknown interior "nope.nope" (see ipl list)'))
        ok, reason = Api.SetStyle(OFFICE, { style = 'warm', options = { nope = true } })
        check(not ok and reason == 'invalid_choice')
        eq(GlobalState['disdev-ipl'].r, rev, 'nothing published')
        check(Api.SetStyle(OFFICE, { style = 'warm' }))
        check(Api.SetStyle(OFFICE, { options = { cash = true } }))
        local g = GlobalState['disdev-ipl']
        eq(g.i[OFFICE].style, 'warm', 'partial update keeps the style')
        eq(g.i[OFFICE].options.cash, true)
        eq(Api.GetStyle(OFFICE).style, 'warm')
        check(Api.SetStyle(OFFICE, { style = 'rich' }))
        eq(GlobalState['disdev-ipl'].i[OFFICE].style, nil, 'default left out of the state bag')
    end)

    test('state: persistence round trip in the KVP, reset deletes', function()
        local kvp = {}
        server({ kvp = kvp })
        check(DisDevIpl.Api.SetStyle(OFFICE, { style = 'warm' }))
        check(DisDevIpl.Api.SetEnabled(DESTROYED, true))
        check(kvp['disdev-ipl:i:' .. OFFICE])
        check(DisDevIpl.Api.SetStyle(BUNKER, { tint = 3 }, { persist = false }))
        check(not kvp['disdev-ipl:i:' .. BUNKER], 'persist = false')
        kvp['disdev-ipl:i:garbage'] = 'not json'
        kvp['disdev-ipl:i:' .. 'unknown.interior'] = '{"c":{"style":"x"}}'
        server({ kvp = kvp })
        eq(DisDevIpl.Api.GetStyle(OFFICE).style, 'warm')
        eq(DisDevIpl.Api.IsEnabled(DESTROYED), true)
        eq(DisDevIpl.Api.IsEnabled(PILLBOX), false, 'exclusive state switched off, saved')
        eq(kvp['disdev-ipl:i:garbage'], nil, 'bad value deleted')
        check(kvp['disdev-ipl:i:unknown.interior'], 'unknown id kept')
        check(DisDevIpl.Api.ResetStyle(OFFICE))
        eq(kvp['disdev-ipl:i:' .. OFFICE], nil)
    end)

    test('state: saved choices that became invalid are dropped', function()
        local kvp = { ['disdev-ipl:i:' .. OFFICE] = '{"c":{"style":"gold"},"e":true}' }
        server({ kvp = kvp })
        eq(DisDevIpl.Api.GetStyle(OFFICE).style, 'rich')
        check(Stubs.logged('no longer valid'))
        eq(kvp['disdev-ipl:i:' .. OFFICE], '{"e":true}')
    end)

    test('state: Config.Interiors checked at start, Config.Groups and Config.Disabled', function()
        server({
            config = function(cfg)
                cfg.Interiors[OFFICE] = { style = 'gold' }
                cfg.Interiors[BUNKER] = { style = 'b' }
                cfg.Interiors['nope.x'] = {}
                cfg.Groups.world = false
                cfg.Disabled = { BUNKER }
            end,
        })
        check(Stubs.logged('has no style "gold"'))
        check(Stubs.logged('Config.Interiors: unknown interior "nope.x"'))
        eq(DisDevIpl.Api.GetStyle(OFFICE).style, 'rich', 'factory value stays')
        eq(DisDevIpl.Api.GetStyle(BUNKER).style, 'b')
        local g = GlobalState['disdev-ipl']
        eq(g.e[PILLBOX], false, 'world group off')
        eq(g.x[BUNKER], true)
        local ok, reason = DisDevIpl.Api.SetStyle(BUNKER, { style = 'a' })
        check(not ok and reason == 'disabled')
    end)

    test('state: config layer is under the console layer', function()
        server({
            config = function(cfg)
                cfg.Interiors[OFFICE] = { style = 'warm', options = { cash = true } }
            end,
        })
        eq(GlobalState['disdev-ipl'].i[OFFICE].style, 'warm')
        check(DisDevIpl.Api.SetStyle(OFFICE, { style = 'rich' }))
        local g = GlobalState['disdev-ipl'].i[OFFICE]
        eq(g.style, nil, 'console rich wins, equal to default')
        eq(g.options.cash, true, 'config option kept')
    end)

    test('state: exclusive states, enabling one switches the other off', function()
        server()
        local Api = DisDevIpl.Api
        eq(Api.IsEnabled(PILLBOX), true)
        check(Api.SetEnabled(DESTROYED, true))
        eq(Api.IsEnabled(PILLBOX), false)
        local g = GlobalState['disdev-ipl']
        eq(g.e[DESTROYED], true)
        eq(g.e[PILLBOX], false)
        check(Api.SetEnabled(PILLBOX, true))
        eq(Api.IsEnabled(DESTROYED), false)
        check(not Api.SetEnabled(PILLBOX, 'yes'))
    end)

    test('state: player view written by the server, bounded, cleared on drop', function()
        local w = server()
        local Api, S = DisDevIpl.Api, DisDevIpl.State
        check(not Api.SetPlayerView(99, OFFICE, { style = 'warm' }), 'unknown player')
        check(not Api.SetPlayerView(1, OFFICE, { style = 'gold' }))
        check(Api.SetPlayerView(1, OFFICE, { style = 'warm' }))
        Stubs.flushTimers()
        local bag = w.playerState[1]['disdev-ipl:view']
        eq(bag.value[OFFICE].style, 'warm')
        eq(bag.replicated, true)
        check(Api.SetPlayerView(1, OFFICE, nil))
        Stubs.flushTimers()
        eq(w.playerState[1]['disdev-ipl:view'].value, false)
        check(Api.SetPlayerView(2, BUNKER, { tint = 2 }))
        _G.source = 2
        for _, fn in ipairs(w.events.playerDropped) do
            fn()
        end
        eq(S.views[2], nil)
    end)

    test('state: calls before ready are queued then applied', function()
        server({ noStart = true })
        local ok, why = DisDevIpl.Api.SetStyle(OFFICE, { style = 'warm' })
        check(ok and why == 'queued')
        Stubs.runThreads()
        eq(DisDevIpl.Api.GetStyle(OFFICE).style, 'warm')
    end)

    test('state: exports are declared when the file loads', function()
        local w = server({ noStart = true })
        for _, name in ipairs({ 'SetStyle', 'GetStyle', 'ResetStyle', 'SetEnabled', 'IsEnabled', 'SetPlayerView' }) do
            check(type(w.exports[name]) == 'function', name)
        end
        check(w.exports.ListInteriors and w.exports.GetInterior)
    end)

    test('api: ListInteriors filters, GetInterior describes', function()
        server({ build = 2802 })
        local Api = DisDevIpl.Api
        eq(#Api.ListInteriors(), 7)
        eq(#Api.ListInteriors({ family = 'world' }), 2)
        eq(#Api.ListInteriors({ available = false }), 2)
        local d = Api.GetInterior(BUNKER)
        eq(d.styles.values[2], 'b')
        eq(d.choices.tint, 1)
        check(d.coords.x)
        check(Api.GetInterior('x.y') == nil)
    end)

    test('conflicts: a known IPL resource running is reported', function()
        server({ resources = { bob74_ipl = 'started', ['fivem-ipl'] = 'started' } })
        check(Stubs.logged('DisDev IPL replaces bob74_ipl: remove "ensure bob74_ipl" from your server.cfg.'))
        check(Stubs.logged('fivem-ipl is also running: both will fight over the same interiors. Stop one of them.'))
        check(Stubs.logged('2 conflicts.'))
        local others = GlobalState['disdev-ipl:others']
        eq(others[1], 'bob74_ipl')
        eq(others[2], 'fivem-ipl')
        local status = table.concat(DisDevIpl.Commands.info(), '\n')
        check(status:find('DisDev IPL replaces bob74_ipl', 1, true), 'line in ipl status')
        DisDevIpl.Conflicts.onResourceStop('bob74_ipl')
        eq(#GlobalState['disdev-ipl:others'], 1, 'list updated when it stops')
    end)

    -- Console command ------------------------------------------------------------------------------------------
    test('command: restricted by ACE, one line per command, values listed on error', function()
        local w = server()
        check(w.commands.ipl.restricted == true)
        local run = DisDevIpl.Commands.run
        check(run({ 'style', OFFICE, 'gold' })[1]:find('styles: warm, rich', 1, true))
        eq(run({ 'style', OFFICE, 'warm' })[1], OFFICE .. ': style warm')
        check(run({ 'tint', BUNKER, '12' })[1]:find('0 to 9', 1, true))
        eq(run({ 'tint', BUNKER, '3' })[1], BUNKER .. ': tint 3')
        eq(run({ 'option', OFFICE, 'cash', 'on' })[1], OFFICE .. ': option cash on')
        check(run({ 'option', OFFICE, 'cash', 'maybe' })[1]:find('usage', 1, true))
        eq(run({ 'disable', OFFICE })[1], OFFICE .. ': disabled')
        check(run({ 'style', OFFICE, 'rich' })[1]:find('the place is off: ipl enable', 1, true), 'hint when off')
        check(run({ 'enable', KORTZ })[1]:find('3889', 1, true) == nil, 'build 3889 ok')
        eq(run({ 'reset', OFFICE })[1], OFFICE .. ': back to its default')
        eq(run({ 'reset', 'all' })[1], 'every console and API change removed')
        check(run({ 'list', 'world' })[1]:find(PILLBOX, 1, true))
        check(run({ 'info' })[1]:find('7 interiors in the catalogue', 1, true))
        check(run({})[1]:find('usage', 1, true))
        -- a player gets the answer in F8, the console prints it
        w.commands.ipl.fn(1, { 'info' })
        eq(w.clientEvents[#w.clientEvents].name, 'disdev-ipl:reply')
        eq(w.clientEvents[#w.clientEvents].target, 1)
    end)

    -- Client --------------------------------------------------------------------------------------------------
    local function serverGlobal(setup)
        server()
        if setup then
            setup(DisDevIpl.Api)
        end
        return GlobalState['disdev-ipl']
    end

    test('client: IPLs of enabled interiors requested at start, exclusive states removed', function()
        local g = serverGlobal()
        local w = client({ global = g })
        check(w.ipls['rc12b_default'] and w.ipls['ex_dt1_02_office_02b'])
        check(not w.ipls['rc12b_destroyed'])
        check(not w.ipls['sample_g9ec_ipl'], 'enhanced only skipped on legacy')
        w.ipls['rc12b_destroyed'] = true -- loaded by the game or by another script
        DisDevIpl.Apply.syncIpls()
        check(not w.ipls['rc12b_destroyed'], 'exclusive state removed')
    end)

    test('client: a state change swaps the IPLs (style by IPL, exclusive state)', function()
        local g2 = serverGlobal(function(Api)
            Api.SetStyle(OFFICE, { style = 'warm' })
            Api.SetEnabled(DESTROYED, true)
        end)
        local w = client({ global = serverGlobal() })
        Stubs.bagChange('disdev-ipl', g2)
        check(w.ipls['ex_dt1_02_office_01a'] and not w.ipls['ex_dt1_02_office_02b'])
        check(w.ipls['rc12b_destroyed'] and not w.ipls['rc12b_default'])
    end)

    -- A world state off by default whose first style is loaded by the game itself (Paleto Bay house, 18/12)
    local STATE = 'world.state.sample'
    local function stateFiles()
        local f = Stubs.sampleFiles()
        f['data/index.json'] = '{ "files": ["sample.json", "state.json"] }'
        f['data/state.json'] = Stubs.Json.encode({
            {
                id = STATE,
                name = 'World state (sample)',
                family = 'world',
                group = 'world',
                dlc = 'basegame',
                minBuild = 1,
                coords = { -162.1, 6430.4, 35.5 },
                radius = 60,
                default = false,
                ipls = { base = {}, byStyle = { normal = { 'sample_norm' }, destroyed = { 'sample_dest' } } },
                styles = { default = 'normal', values = { 'normal', 'destroyed' } },
                options = {},
                exclusiveWith = {},
                sources = { 'sample' },
            },
        })
        return f
    end

    ---Client started on a world where the game already loaded `gameIpls`.
    local function clientOnGame(global, gameIpls, kvp)
        local w = Stubs.env('client', { files = stateFiles(), kvp = kvp })
        for _, name in ipairs(gameIpls) do
            w.ipls[name] = true
        end
        GlobalState['disdev-ipl'] = global
        local start = w.threads[1]
        w.threads = {}
        start()
        return w
    end

    local function stateGlobal(setup)
        server({ files = stateFiles() })
        if setup then
            setup(DisDevIpl.Api)
        end
        return GlobalState['disdev-ipl']
    end

    test('client: a world state turned off gives the game its own IPL back (no hole, no leftover)', function()
        local off = stateGlobal()
        local destroyed = stateGlobal(function(Api)
            Api.SetEnabled(STATE, true)
            Api.SetStyle(STATE, { style = 'destroyed' })
        end)
        local normal = stateGlobal(function(Api)
            Api.SetEnabled(STATE, true)
        end)
        local w = clientOnGame(off, { 'sample_norm' })
        check(w.ipls['sample_norm'] and not w.ipls['sample_dest'], 'off: the game decides')
        Stubs.bagChange('disdev-ipl', destroyed)
        check(w.ipls['sample_dest'] and not w.ipls['sample_norm'], 'destroyed: the normal house removed')
        Stubs.bagChange('disdev-ipl', off)
        check(w.ipls['sample_norm'], 'off again: the game house is back')
        check(not w.ipls['sample_dest'], 'off again: the destroyed one is gone')
        Stubs.bagChange('disdev-ipl', normal)
        check(w.ipls['sample_norm'] and not w.ipls['sample_dest'], 'normal')
        Stubs.bagChange('disdev-ipl', off)
        check(w.ipls['sample_norm'], 'normal then off: the game house stays (it was never ours)')
    end)

    test('client: after a restart of the resource, its own IPLs are not taken for the game ones', function()
        local off = stateGlobal()
        local destroyed = stateGlobal(function(Api)
            Api.SetEnabled(STATE, true)
            Api.SetStyle(STATE, { style = 'destroyed' })
        end)
        local normal = stateGlobal(function(Api)
            Api.SetEnabled(STATE, true)
        end)
        local w = clientOnGame(destroyed, { 'sample_norm' })
        check(w.ipls['sample_dest'] and not w.ipls['sample_norm'])
        -- restart: same connection, the world keeps what the first run loaded and removed
        local world = {}
        for name in pairs(w.ipls) do
            world[#world + 1] = name
        end
        local w2 = clientOnGame(normal, world, w.kvp)
        check(w2.ipls['sample_norm'] and not w2.ipls['sample_dest'], 'destroyed of the first run removed')
        Stubs.bagChange('disdev-ipl', off)
        check(w2.ipls['sample_norm'], 'the game house is still known as the game one')
        check(not w2.ipls['sample_dest'], 'the destroyed house of the first run is not given back')
        -- another connection (other server id): the saved list is ignored
        _G.GetPlayerServerId = function()
            return 7
        end
        eq(next(DisDevIpl.Apply.readOursBefore()), nil, 'nothing kept from another connection')
    end)

    test('client: an interior switched off while the player is there loses its entity sets at once', function()
        local g2 = serverGlobal(function(Api)
            Api.SetEnabled(OFFICE, false)
        end)
        local w = client({ global = serverGlobal() })
        Stubs.addInterior(5, -139.54, -629.08, 167.82, 'ex_int_office_02b_dlc')
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        DisDevIpl.Watcher.tick()
        check(w.interiors[5].sets.sample_booze, 'default option applied')
        Stubs.bagChange('disdev-ipl', g2)
        DisDevIpl.Watcher.tick()
        eq(w.interiors[5].sets.sample_booze, nil, 'switched off')
        eq(DisDevIpl.Watcher.near[OFFICE], nil)
    end)

    test('client: an interior the game never readies on its own is pinned, applied, then unpinned once left', function()
        -- /ipldebug dump in the arcade: player inside, IsInteriorReady false for good, no set ever applied
        -- (walls and floor are entity sets there: the player saw through them)
        local w = client({ global = serverGlobal() })
        local it = Stubs.addInterior(5, -139.54, -629.08, 167.82, 'ex_int_office_02b_dlc')
        it.ready, it.needsPin = false, true
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        w.playerInterior = 5
        DisDevIpl.Watcher.tick()
        eq(it.pins, 1, 'pinned while waiting for it')
        DisDevIpl.Watcher.tick()
        check(it.sets.sample_booze, 'applied once ready')
        eq(it.pins, 1, 'pinned once')
        w.pos = { x = 0.0, y = 0.0, z = 0.0 }
        w.playerInterior = 0
        DisDevIpl.Watcher.tick()
        eq(it.unpins, 1, 'given back once the player left')
        DisDevIpl.Watcher.tick()
        eq(it.unpins, 1, 'given back once')
    end)

    test('client: an interior still not ready after the short wait is applied anyway (never blocked)', function()
        local w = client({ global = serverGlobal() })
        local it = Stubs.addInterior(5, -139.54, -629.08, 167.82, 'ex_int_office_02b_dlc')
        it.ready = false -- not even pinning readies it
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        w.playerInterior = 5
        DisDevIpl.Watcher.tick()
        eq(it.sets.sample_booze, nil, 'short wait first')
        w.time = w.time + DisDevIpl.Watcher.READY_WAIT_MS
        DisDevIpl.Watcher.tick()
        check(it.sets.sample_booze, 'applied anyway after the wait')
        check(DisDevIpl.Watcher.ready[OFFICE] == 5, 'ready, not tried again on every tick')
    end)

    test('client: never unpinned while the player is still inside (UNPIN_INTERIOR makes it invisible)', function()
        local g2 = serverGlobal(function(Api)
            Api.SetEnabled(OFFICE, false)
        end)
        local w = client({ global = serverGlobal() })
        local it = Stubs.addInterior(5, -139.54, -629.08, 167.82, 'ex_int_office_02b_dlc')
        it.ready, it.needsPin = false, true
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        w.playerInterior = 5
        DisDevIpl.Watcher.tick()
        DisDevIpl.Watcher.tick()
        Stubs.bagChange('disdev-ipl', g2)
        DisDevIpl.Watcher.tick()
        eq(it.unpins, nil, 'switched off with the player inside: still pinned')
        w.pos = { x = 0.0, y = 0.0, z = 0.0 }
        w.playerInterior = 0
        DisDevIpl.Watcher.tick()
        eq(it.unpins, 1, 'given back once he left')
    end)

    test('client: switched off while the player is there keeps the sets of the style (walls and floors)', function()
        local g2 = serverGlobal(function(Api)
            Api.SetStyle(BUNKER, { style = 'b', options = { security = true } })
            Api.SetEnabled(BUNKER, false)
        end)
        local w = client({
            global = serverGlobal(function(Api)
                Api.SetStyle(BUNKER, { style = 'b', options = { security = true } })
            end),
        })
        local it = Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02')
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        DisDevIpl.Watcher.tick()
        check(it.sets.sample_style_b and it.sets.sample_security)
        Stubs.bagChange('disdev-ipl', g2)
        DisDevIpl.Watcher.tick()
        check(it.sets.sample_style_b, 'the style (shell) stays')
        eq(it.sets.sample_security, nil, 'the chosen decor goes')
        eq(it.sets.sample_lights_on, nil)
    end)

    test('client: style A, then B, then reset leaves only the sets of the last choice', function()
        local function only(it, expected)
            for set in pairs(it.sets) do
                check(expected[set], ('set %s still on'):format(set))
            end
            for set in pairs(expected) do
                check(it.sets[set], ('set %s missing'):format(set))
            end
        end
        local gA = serverGlobal(function(Api)
            Api.SetStyle(BUNKER, { style = 'a', options = { security = true }, variants = { sign = 'neon' } })
        end)
        local gB = serverGlobal(function(Api)
            Api.SetStyle(BUNKER, { style = 'b', variants = { lights = 'off' } })
        end)
        local gReset = serverGlobal()
        local w = client({ global = gA })
        local it = Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02')
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        DisDevIpl.Watcher.tick()
        only(it, {
            sample_style_a = true,
            sample_security = true,
            sample_neon = true,
            sample_lights_on = true,
            sample_floor = true,
        })
        check(w.ipls.sample_neon_ipl, 'variant IPL loaded')
        -- the game answers late: a set switched off still reads as on, one switched on reads as off
        local read = IsInteriorEntitySetActive
        _G.IsInteriorEntitySetActive = function(h, set)
            if set == 'sample_style_a' then
                return false
            end
            return read(h, set)
        end
        local refreshes = w.refreshes
        Stubs.bagChange('disdev-ipl', gB)
        DisDevIpl.Watcher.tick()
        _G.IsInteriorEntitySetActive = read
        only(it, { sample_style_b = true, sample_floor = true })
        check(not w.ipls.sample_neon_ipl, 'variant IPL removed')
        eq(it.tints.sample_style_b, 1, 'tint set again')
        eq(w.refreshes, refreshes + 1, 'one refresh')
        Stubs.bagChange('disdev-ipl', gReset)
        DisDevIpl.Watcher.tick()
        only(it, { sample_style_a = true, sample_lights_on = true, sample_floor = true })
    end)

    test('client: a decor chosen again is switched on even when the game still reads it as on', function()
        local gA = serverGlobal(function(Api)
            Api.SetStyle(BUNKER, { style = 'a' })
        end)
        local gB = serverGlobal(function(Api)
            Api.SetStyle(BUNKER, { style = 'b' })
        end)
        local w = client({ global = gA })
        local it = Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02')
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        DisDevIpl.Watcher.tick()
        Stubs.bagChange('disdev-ipl', gB)
        DisDevIpl.Watcher.tick()
        eq(it.sets.sample_style_a, nil)
        -- the game answers late: the set switched off still reads as on (arcade derelict -> normal, beams -> beams)
        local read = IsInteriorEntitySetActive
        _G.IsInteriorEntitySetActive = function(h, set)
            if set == 'sample_style_a' then
                return true
            end
            return read(h, set)
        end
        Stubs.bagChange('disdev-ipl', gA)
        DisDevIpl.Watcher.tick()
        _G.IsInteriorEntitySetActive = read
        check(it.sets.sample_style_a, 'switched on again')
        eq(it.sets.sample_style_b, nil)
    end)

    test('teleport: the floor kept is inside the place, with room above, nearest to the coordinates', function()
        client({ global = serverGlobal() })
        local pick = DisDevIpl.Debug.pickFloor
        local origin = { x = 0.0, y = 0.0, z = 0.0 }
        local floor = pick(origin, {
            { x = 0, y = 0, z = 4.0, headroom = false, interior = true, same = true }, -- slab under the ceiling
            { x = 0, y = 0, z = -6.0, headroom = true, interior = true, same = false }, -- room of another interior
            { x = 2, y = 0, z = 0.5, headroom = true, interior = true, same = true },
            { x = 0, y = 0, z = 0.2, headroom = true, interior = false, same = false }, -- roof, outside
            { x = 4, y = 0, z = 0.0, headroom = true, interior = true, same = true },
        })
        eq(floor.x, 2)
        eq(floor.z, 0.5)
        eq(pick(origin, { { x = 0, y = 0, z = 1, headroom = false, interior = true, same = true } }), nil, 'no room')
        eq(pick(origin, {}), nil, 'nothing hit')
        floor = pick(origin, { { x = 0, y = 0, z = -6.0, headroom = true, interior = true, same = false } })
        eq(floor.z, -6.0, 'another interior only when nothing better')
    end)

    -- Variants and options limited to some styles (`styles`, am_mp_arcade: no mural in the derelict arcade)
    local function limitedFiles()
        local files = Stubs.sampleFiles()
        local text = files['data/sample.json']
        local function inject(anchor, add)
            local at = text:find(anchor, 1, true)
            assert(at, 'fixture anchor missing: ' .. anchor)
            text = text:sub(1, at + #anchor - 1) .. add .. text:sub(at + #anchor)
        end
        inject('"security": {', ' "styles": ["a"],')
        inject('"sign": {', ' "styles": ["a"],')
        files['data/sample.json'] = text
        return files
    end

    test('styles: parsed on variants and options, an unknown style refuses the entry', function()
        server({ files = limitedFiles() })
        local e = DisDevIpl.Catalogue.byId[BUNKER]
        same(e.options.security.styles, { 'a' })
        same(e.variants.sign.styles, { 'a' })
        eq(e.variants.lights.styles, nil, 'absent = every style')
        local files = limitedFiles()
        files['data/sample.json'] = files['data/sample.json']:gsub('"styles": %["a"%],', '"styles": ["gold"],', 1)
        server({ files = files })
        local C = DisDevIpl.Catalogue
        eq(C.byId[BUNKER], nil)
        check(C.errors[1]:find('options.security.styles has style "gold"', 1, true), C.errors[1])
    end)

    test('styles: plan and code leave out what does not exist in the style', function()
        local files = limitedFiles()
        server({ files = files })
        client({ files = files, global = GlobalState['disdev-ipl'] })
        local Ch, e = DisDevIpl.Choices, DisDevIpl.Catalogue.byId[BUNKER]
        local layer = { style = 'b', options = { security = true }, variants = { sign = 'neon' } }
        local plan = Ch.plan(e, Ch.merge(e, layer))
        eq(plan.sets.sample_security, nil)
        eq(plan.sets.sample_neon, nil)
        eq(plan.ipls.sample_neon_ipl, nil, 'no IPL of the variant either')
        check(plan.sets.sample_style_b)
        plan = Ch.plan(e, Ch.merge(e, { style = 'a', options = { security = true }, variants = { sign = 'neon' } }))
        check(plan.sets.sample_security and plan.sets.sample_neon and plan.ipls.sample_neon_ipl)
        check(Ch.inStyle(e.variants.lights, 'b'))
        check(Ch.inStyle(e.options.security, nil), 'no style: exists')
        same(Ch.withinStyle(e, layer, 'b'), Ch.withinStyle(e, { style = 'b' }, 'b'))
        eq(Ch.withinStyle(e, { options = { security = true } }, 'b'), nil)
        local text = DisDevIpl.Snippet.build(e, 'config', layer)
        check(not text:find('security', 1, true) and not text:find('neon', 1, true), text)
        check(text:find("style = 'b'", 1, true), text)
        text = DisDevIpl.Snippet.build(e, 'config', { style = 'a', options = { security = true } })
        check(text:find('security = true', 1, true), text)
    end)

    test('styles: an option of style a is off in style b, back on in style a', function()
        local files = limitedFiles()
        local function global(layer)
            server({ files = files })
            DisDevIpl.Api.SetStyle(BUNKER, layer)
            return GlobalState['disdev-ipl']
        end
        local gB = global({ style = 'b', options = { security = true } })
        local gA = global({ style = 'a', options = { security = true } })
        local w = client({ files = files, global = gB })
        local it = Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02')
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        DisDevIpl.Watcher.tick()
        check(it.sets.sample_style_b)
        eq(it.sets.sample_security, nil, 'not in style b')
        Stubs.bagChange('disdev-ipl', gA)
        DisDevIpl.Watcher.tick()
        check(it.sets.sample_style_a and it.sets.sample_security)
    end)

    test('client: an IPL of a style or variant not chosen is removed even when another script requested it', function()
        local w = client({ global = serverGlobal() })
        w.ipls.sample_neon_ipl = true -- requested by another resource
        DisDevIpl.Apply.syncIpls()
        check(not w.ipls.sample_neon_ipl)
    end)

    test('client: ipls.remove taken away while active, given back when not', function()
        local g2 = serverGlobal(function(Api)
            Api.SetEnabled(DESTROYED, true)
        end)
        local g = serverGlobal()
        local w = Stubs.env('client', { files = Stubs.sampleFiles() })
        w.ipls['sample_fountain'] = true -- the game has it
        GlobalState['disdev-ipl'] = g
        w.threads[1]()
        check(not w.ipls['sample_fountain'], 'removed while Pillbox is active')
        Stubs.bagChange('disdev-ipl', g2)
        check(w.ipls['sample_fountain'], 'given back')
    end)

    test('client: map-only interior is ready at once, North Yankton minimap while there', function()
        local g = serverGlobal(function(Api)
            Api.SetEnabled('northyankton.map.prologue', true)
        end)
        local w = client({ global = g })
        check(w.ipls['sample_prologue01'])
        w.pos = { x = 3217.0, y = -4834.0, z = 111.0 }
        eq(DisDevIpl.Watcher.tick(), DisDevIpl.Watcher.IDLE_MS)
        check(DisDevIpl.ClientApi.IsReady('northyankton.map.prologue'))
        eq(w.prologue, true)
        w.pos = { x = 0.0, y = 0.0, z = 0.0 }
        DisDevIpl.Watcher.tick()
        eq(w.prologue, false)
    end)

    test('client: client build check, too recent IPL never requested', function()
        local g = serverGlobal()
        local w = client({ global = g, build = 2802 })
        check(not w.ipls['sample_kortz_ipl'])
        local ok, reason, build = DisDevIpl.ClientApi.LoadIpl('sample_kortz_ipl')
        check(not ok and reason == 'needs_build' and build == 3889)
        check(DisDevIpl.ClientApi.LoadIpl('some_unknown_ipl'), 'unknown IPL: no build known, allowed')
        check(not DisDevIpl.ClientApi.LoadIpl('bad name'))
    end)

    test('client: watcher grid only reads the 9 cells around the player', function()
        local g = serverGlobal()
        client({ global = g })
        local W = DisDevIpl.Watcher
        local near = W.candidates(200.0, -600.0)
        local ids = {}
        for _, e in ipairs(near) do
            ids[e.id] = true
        end
        check(ids[OFFICE] and ids[PILLBOX], 'office and Pillbox are in the cells around')
        local far = {}
        for _, e in ipairs(W.candidates(-139.0, -629.0)) do
            far[e.id] = true
        end
        check(far[OFFICE] and not far[PILLBOX], 'Pillbox is 450 m away: not a cell around')
        check(not ids[BUNKER], 'bunker is far away')
        local wide = W.candidates(5000.0, 5000.0)
        eq(#wide, 1, 'only the wide interiors (radius over one cell)')
        eq(wide[1].id, 'northyankton.map.prologue')
        local inside = W.inside(-139.0, -629.0, 168.0)
        check(inside[OFFICE] and not inside[PILLBOX])
    end)

    test('client: entering applies the difference once, then nothing until a change', function()
        local g2 = serverGlobal(function(Api)
            Api.SetStyle(BUNKER, { style = 'b', tint = 5 })
        end)
        local w = client({ global = serverGlobal() })
        local it = Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02', { sample_room = 0 })
        it.sets['sample_security'] = true -- set by the game, not wanted
        local W = DisDevIpl.Watcher
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        eq(W.tick(), W.IDLE_MS)
        check(it.sets['sample_style_a'] and not it.sets['sample_security'])
        eq(it.tints['sample_style_a'], 1)
        eq(w.refreshes, 1)
        check(DisDevIpl.ClientApi.IsReady(BUNKER))
        local applied = 0
        for _, ev in ipairs(w.clientEvents) do
            if ev.name == 'disdev-ipl:applied' and ev.args[1] == BUNKER then
                applied = applied + 1
            end
        end
        eq(applied, 1)
        W.tick()
        eq(w.refreshes, 1, 'no new refresh at rest')
        -- the server changes the style: applied at once, one refresh
        Stubs.bagChange('disdev-ipl', g2)
        check(it.sets['sample_style_b'] and not it.sets['sample_style_a'])
        eq(it.tints['sample_style_b'], 5)
        eq(it.timecycles[0], Stubs.joaat('sample_tc'))
        eq(w.refreshes, 2)
        -- leaving forgets it
        w.pos = { x = 0.0, y = 0.0, z = 0.0 }
        W.tick()
        check(not DisDevIpl.ClientApi.IsReady(BUNKER))
    end)

    test('client: not ready interior polls faster, then applies', function()
        local w = client({ global = serverGlobal() })
        local it = Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02')
        it.ready = false
        local W = DisDevIpl.Watcher
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        eq(W.tick(), W.LOADING_MS)
        it.ready = true
        eq(W.tick(), W.IDLE_MS)
        check(it.sets['sample_style_a'])
    end)

    test('client: custom MLO at the same place is left untouched', function()
        local w = client({ global = serverGlobal() })
        local it = Stubs.addInterior(9, -139.54, -629.08, 167.82, 'my_custom_office_mlo')
        local W = DisDevIpl.Watcher
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        W.tick()
        check(DisDevIpl.Apply.conflicts[OFFICE])
        eq(it.ops, nil, 'no entity set touched')
        eq(w.refreshes, 0)
        check(not w.ipls['ex_dt1_02_office_02b'], 'our IPL given back')
        check(not DisDevIpl.ClientApi.GetActive(OFFICE))
    end)

    test('client: a neighbouring game interior at the coordinates is not a custom MLO (villa basement)', function()
        local w = client({ global = serverGlobal() })
        local it = Stubs.addInterior(9, -139.54, -629.08, 167.82, 'gr_grdlc_int_02')
        local W = DisDevIpl.Watcher
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        eq(W.tick(), W.LOADING_MS, 'keeps waiting for its own interior')
        check(not DisDevIpl.Apply.conflicts[OFFICE], 'no conflict')
        eq(it.ops, nil, 'nothing applied to the neighbour')
        check(w.ipls['ex_dt1_02_office_02b'], 'IPL kept')
    end)

    test('client: the interior of the entry type is preferred to a neighbour at the same place', function()
        local w = client({ global = serverGlobal() })
        local neighbour = Stubs.addInterior(3, -139.54, -629.08, 167.82, 'gr_grdlc_int_02')
        local office = Stubs.addInterior(4, -139.54, -629.08, 167.82, 'ex_int_office_02b_dlc')
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        DisDevIpl.Watcher.tick()
        eq(DisDevIpl.Watcher.ready[OFFICE], 4)
        eq(neighbour.ops, nil)
        check(office.ops and office.ops > 0, 'entity sets applied to the office')
    end)

    test('client: object tags are parsed, placed in their room near the interior and deleted on leaving', function()
        local S0 = Stubs.env('client', { files = Stubs.sampleFiles() })
        local S = DisDevIpl.Specials
        same(S.parseObject('m_door@1.5,-2,3.25,90#Main_RM'), {
            key = 'm_door@1.5,-2,3.25,90#Main_RM',
            model = 'm_door',
            x = 1.5,
            y = -2,
            z = 3.25,
            heading = 90,
            pitch = 0.0,
            roll = 0.0,
            room = 'Main_RM',
        })
        eq(S.parseObject('m_door@1,2,3,0').room, nil)
        eq(S.parseObject('m_door@1,2,3'), nil, 'heading required')
        eq(S.parseObject('m_door@1,2,3,4,5'), nil, '4 or 6 numbers')
        eq(S.parseObject('m_door@1,2,x,4'), nil)
        local gun = S.parseObject('m_gun@1,2,3,90,-75,0~1')
        eq(gun.pitch, -75)
        eq(gun.tint, 1)
        local entry = { id = 'arcade', special = { 'object:m_door@1,2,3,90#Main_RM' }, options = {}, variants = {} }
        S.onEnter(entry, 7)
        S.syncObjects(entry, 7, { options = {}, variants = {} })
        S0.threads[#S0.threads]()
        local obj = S.props.arcade.handles['m_door@1,2,3,90#Main_RM']
        check(obj, 'object created')
        eq(S0.rotations[obj], 90)
        eq(S0.forcedRooms[obj].interior, 7)
        eq(S0.forcedRooms[obj].room, Stubs.joaat('Main_RM'))
        S.onExit(entry)
        eq(S.props.arcade, nil)
        eq(S0.objects, 0, 'deleted')
    end)

    test('client: a render target registered again is linked again', function()
        local w = client({ global = serverGlobal() })
        local S = DisDevIpl.Signage
        local links = 0
        local link = LinkNamedRendertarget
        _G.LinkNamedRendertarget = function(h)
            links = links + 1
            link(h)
        end
        local def = { renderTarget = 'rt2', model = 'm2', scaleform = 'M', method = 'SET' }
        S.update({ id = 'a', signage = def }, 5, { sign = 'A' })
        S.stop('a')
        S.update({ id = 'b', signage = def }, 6, { sign = 'B' })
        eq(links, 2, 'linked after each registration, even if the old link still answers')
        S.stopAll()
        eq(w.rt.rt2, nil)
    end)

    test('client: a sign links its model only once it is loaded, then checks the link while drawing', function()
        local w = client({ global = serverGlobal() })
        local S = DisDevIpl.Signage
        local loaded, requested, released = false, 0, 0
        _G.HasModelLoaded = function()
            return loaded
        end
        _G.RequestModel = function()
            requested = requested + 1
        end
        _G.SetModelAsNoLongerNeeded = function()
            released = released + 1
        end
        _G.IsModelInCdimage = function()
            return true
        end
        -- as in the game: a link made while the model is not in memory does not hold
        local link = LinkNamedRendertarget
        _G.LinkNamedRendertarget = function(h)
            if loaded then
                link(h)
            end
        end
        local def = { renderTarget = 'late_rt', model = 'late_model', scaleform = 'M', method = 'SET' }
        local hash = Stubs.joaat('late_model')
        S.update({ id = 'late', signage = def }, 5, { sign = 'Late' })
        local state = S.active.late
        check(not state.linked and not w.rtLinked[hash], 'not linked while the model is not loaded')
        eq(requested, 1, 'model asked for')
        S.check(def, state)
        check(not state.linked)
        loaded = true
        S.check(def, state)
        check(state.linked and w.rtLinked[hash], 'linked once loaded')
        eq(state.renderId, w.rt.late_rt)
        -- the game drops the link (target released by another script): linked again at the next check
        w.rtLinked[hash] = nil
        S.check(def, state)
        check(w.rtLinked[hash], 'linked again')
        S.stop('late')
        eq(released, 1, 'the model asked for is given back')
        eq(w.rt.late_rt, nil)
    end)

    test('client: the inside check of a sign runs every 500 ms while the player is inside, never outside', function()
        local w = client({ global = serverGlobal() })
        local A = DisDevIpl.Apply
        local state, frames, checks = { stop = false }, 0, 0
        local wait = Wait
        _G.Wait = function(ms)
            wait(ms)
            if w.time > 20000 then
                state.stop = true
            end
        end
        w.playerInterior = 5
        A.whileInside(5, state, function()
            frames = frames + 1
            w.time = w.time + 16 -- one frame
            if frames >= 100 then
                w.playerInterior = 0
            end
        end, function()
            checks = checks + 1
        end)
        _G.Wait = wait
        check(state.inside == false, 'last check: outside')
        check(checks >= 1 and checks < frames, ('checks %d, frames %d'):format(checks, frames))
    end)

    test('client: player view and preview, preview removed on leaving', function()
        local w = client({ global = serverGlobal() })
        local it = Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02')
        Stubs.bagChange('disdev-ipl:view', { [BUNKER] = { style = 'b' } })
        eq(DisDevIpl.ClientApi.GetActive(BUNKER).style, 'b')
        local CApi = DisDevIpl.ClientApi
        check(not CApi.Preview(BUNKER, { style = 'zzz' }))
        check(CApi.Preview(BUNKER, { style = 'a', options = { security = true } }))
        local W = DisDevIpl.Watcher
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        W.tick()
        check(it.sets['sample_style_a'] and it.sets['sample_security'])
        w.pos = { x = 0.0, y = 0.0, z = 0.0 }
        W.tick()
        eq(DisDevIpl.Apply.previews[BUNKER], nil)
        eq(CApi.GetActive(BUNKER).style, 'b')
    end)

    test('client: the stop ends a preview at once (IPLs back to the state)', function()
        local w = client({ global = serverGlobal() })
        local Apply = DisDevIpl.Apply
        local before = DisDevIpl.Util.copy(w.ipls)
        DisDevIpl.ClientApi.Preview(BUNKER, { style = 'b' })
        Stubs.flushTimers()
        for _, fn in ipairs(w.events.onResourceStop) do
            fn('disdev-ipl')
        end
        eq(next(Apply.previews), nil)
        for name in pairs(w.ipls) do
            check(before[name], 'left behind by the preview: ' .. name)
        end
        for name in pairs(before) do
            check(w.ipls[name], 'lost at the stop: ' .. name)
        end
    end)

    test('client: OnReady waits for the interior, then runs once', function()
        local w = client({ global = serverGlobal() })
        Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02')
        local got = {}
        check(DisDevIpl.ClientApi.OnReady(BUNKER, function(h)
            got[#got + 1] = h
        end))
        check(not DisDevIpl.ClientApi.OnReady(BUNKER, 'nope'))
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        DisDevIpl.Watcher.tick()
        DisDevIpl.Watcher.tick()
        eq(#got, 1)
        eq(got[1], 7)
    end)

    test('client: calls before ready are queued', function()
        local w = Stubs.env('client', { files = Stubs.sampleFiles() })
        local ok, why = DisDevIpl.ClientApi.Preview(BUNKER, { style = 'b' })
        check(ok and why == 'queued')
        w.threads[1]()
        eq(DisDevIpl.Apply.previews[BUNKER].style, 'b')
    end)

    test('client: signs start only with a text, inside, and stop on leaving', function()
        local w = client({
            global = serverGlobal(function(Api)
                Api.SetStyle(OFFICE, { sign = 'Maze Corp' })
            end),
        })
        Stubs.addInterior(5, -139.54, -629.08, 167.82, 'ex_int_office_02b_dlc')
        local threadsBefore = #w.threads
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        DisDevIpl.Watcher.tick()
        check(DisDevIpl.Signage.active[OFFICE], 'sign started')
        eq(#w.threads, threadsBefore + 1)
        w.pos = { x = 0.0, y = 0.0, z = 0.0 }
        DisDevIpl.Watcher.tick()
        eq(DisDevIpl.Signage.active[OFFICE], nil)
    end)

    test('client: no sign without a text, and no thread at all away from interiors', function()
        local w = client({ global = serverGlobal() })
        Stubs.addInterior(5, -139.54, -629.08, 167.82, 'ex_int_office_02b_dlc')
        w.pos = { x = -139.0, y = -629.0, z = 168.0 }
        DisDevIpl.Watcher.tick()
        eq(DisDevIpl.Signage.active[OFFICE], nil)
    end)

    test('client: sign render target handed over at once on a teleport from one office to another', function()
        local w = client({ global = serverGlobal() })
        local S = DisDevIpl.Signage
        local def = { renderTarget = 'office_rt', model = 'office_rt_model', scaleform = 'M', method = 'SET' }
        local a = { id = 'office.a', signage = def }
        local b = { id = 'office.b', signage = def }
        S.update(a, 5, { sign = 'First' })
        local oldThread = w.threads[#w.threads]
        same(w.rtLog, { 'register office_rt' })
        check(w.rtLinked[Stubs.joaat('office_rt_model')], 'model linked')
        -- what the watcher does on a teleport: exit of the old office, then entry of the new one, same tick
        S.stop(a.id)
        S.update(b, 6, { sign = 'Second' })
        same(w.rtLog, { 'register office_rt', 'release office_rt', 'register office_rt' })
        eq(S.active[b.id].renderId, w.rt.office_rt, 'new sign draws on the live render id')
        -- the old thread waking up later must not release the target of the new sign
        oldThread()
        check(w.rt.office_rt, 'still registered')
        eq(#w.rtLog, 3)
        S.stopAll()
        eq(w.rt.office_rt, nil, 'released on leaving')
        eq(S.targets.office_rt, nil)
    end)

    test('client: a render target shared by two signs is released by the last one only', function()
        local w = client({ global = serverGlobal() })
        local S = DisDevIpl.Signage
        local def = { renderTarget = 'shared_rt', model = 'm', scaleform = 'M', method = 'SET' }
        S.update({ id = 'x', signage = def }, 5, { sign = 'X' })
        S.update({ id = 'y', signage = def }, 6, { sign = 'Y' })
        same(w.rtLog, { 'register shared_rt' }, 'registered once')
        S.stop('x')
        check(w.rt.shared_rt, 'kept for the other sign')
        S.stop('y')
        eq(w.rt.shared_rt, nil)
        -- registered by another resource: never released by us
        w.rt.other_rt = 99
        local other = { renderTarget = 'other_rt', model = 'm', scaleform = 'M', method = 'SET' }
        S.update({ id = 'z', signage = other }, 7, { sign = 'Z' })
        eq(S.active.z.renderId, 99)
        S.stop('z')
        eq(w.rt.other_rt, 99)
    end)

    test('client: a style change restarts the sign (the office sign style follows the decor)', function()
        local w = client({ global = serverGlobal() })
        local S = DisDevIpl.Signage
        local def = { renderTarget = 'rt', model = 'm', scaleform = 'M', method = 'SET' }
        S.update({ id = 'o', signage = def }, 5, { sign = 'A', style = 'warm' })
        local first = S.active.o
        S.update({ id = 'o', signage = def }, 5, { sign = 'A', style = 'warm' })
        check(S.active.o == first, 'same text and style: kept')
        S.update({ id = 'o', signage = def }, 5, { sign = 'A', style = 'cool' })
        check(S.active.o ~= first and first.stop, 'restarted')
        eq(S.active.o.style, 'cool')
        eq(#w.rtLog, 3)
    end)

    test('client: sign definitions follow the game scripts (am_mp_property_int)', function()
        client({ global = serverGlobal() })
        local S, SIGNS = DisDevIpl.Signage, DisDevIpl.Catalogue.SIGNAGE
        local org, club = SIGNS.organisation_name, SIGNS.biker_club_name
        check(S.validDefinition(org) and S.validDefinition(club))
        same(
            S.params(org, 'Maze Corp', 'warm'),
            { { 'literal', 'Maze Corp' }, { 'int', 3 }, { 'int', 0 }, { 'int', 0 } }
        )
        same(S.params(org, 'Maze Corp', 'polished')[2], { 'int', 8 })
        same(S.params(org, 'Maze Corp', 'rich')[2], { 'int', 0 })
        same(S.params(org, 'Maze Corp', nil)[2], { 'int', 0 }, 'no style: 0')
        same(S.params(club, 'Lost MC', 'brick'), { { 'literal', 'Lost MC' }, { 'int', 0 }, { 'int', 0 } })
        eq(org.renderTarget, 'prop_ex_office_text')
        eq(org.model, 'ex_prop_ex_office_text')
        eq(club.renderTarget, 'clubname_blackboard_01a')
        eq(club.model, 'bkr_prop_clubhouse_blackboard_01a')
        local base = { renderTarget = 'r', model = 'm', scaleform = 's', method = 'x' }
        check(S.validDefinition(base))
        base.rect = { 1, 2 }
        check(not S.validDefinition(base), 'rect needs 4 numbers')
        base.rect, base.gfxAlign = nil, { 7.5, 1 }
        check(not S.validDefinition(base), 'gfxAlign needs 2 whole numbers')
    end)

    test('client: a sign frame is drawn at the game rectangle, alignment reset after', function()
        client({ global = serverGlobal() })
        local calls = {}
        local function rec(name)
            return function(...)
                calls[#calls + 1] = { name, ... }
            end
        end
        _G.SetTextRenderId = rec('target')
        _G.SetScriptGfxDrawOrder = rec('order')
        _G.SetScriptGfxDrawBehindPausemenu = rec('behind')
        _G.SetScriptGfxAlign = rec('align')
        _G.ResetScriptGfxAlign = rec('reset')
        _G.DrawScaleformMovie = rec('draw')
        _G.GetDefaultScriptRendertargetRenderId = function()
            return 1
        end
        DisDevIpl.Signage.drawFrame(DisDevIpl.Catalogue.SIGNAGE.organisation_name, 42, 7)
        same(calls, {
            { 'target', 7 },
            { 'order', 4 },
            { 'behind', true },
            { 'align', 73, 73 },
            { 'draw', 42, 0.196, 0.245, 0.46, 0.66, 255, 255, 255, 255, 0 },
            { 'target', 1 },
            { 'reset' },
        })
        calls = {}
        DisDevIpl.Signage.drawFrame(DisDevIpl.Catalogue.SIGNAGE.biker_club_name, 43, 8)
        same(calls[4], { 'draw', 43, 0.0975, 0.105, 0.235, 0.35, 255, 255, 255, 255, 0 }, 'no alignment for the club')
        eq(#calls, 5)
    end)

    test('client: debug command refuses while the convar is off', function()
        client({ global = serverGlobal() })
        DisDevIpl.Debug.command({ 'next' })
        check(Stubs.logged('debug tool is off'))
        client({ global = serverGlobal(), convars = { disdev_ipl_debug = 'true' } })
        eq(#DisDevIpl.Debug.visitable(), 6, 'enhanced only left out on legacy')
    end)

    -- Audit fixes: grouped writes, checked values, debug access ------------------------------------------------
    test('state: a burst of calls is published once, a same value is not published nor saved', function()
        local kvp = {}
        server({ kvp = kvp })
        local Api, S = DisDevIpl.Api, DisDevIpl.State
        local rev = GlobalState['disdev-ipl'].r
        for i = 1, 40 do
            Api.SetStyle(OFFICE, { style = i % 2 == 0 and 'warm' or 'rich' })
            Api.SetStyle(BUNKER, { tint = i % 10 })
        end
        eq(GlobalState['disdev-ipl'].r, rev + 1, '80 calls in one tick = one publication')
        local writes = 0
        local save = DisDevIpl.Persist.save
        DisDevIpl.Persist.save = function(...)
            writes = writes + 1
            return save(...)
        end
        rev = GlobalState['disdev-ipl'].r
        check(Api.SetStyle(OFFICE, { style = 'warm' }))
        check(Api.SetEnabled(PILLBOX, true) and Api.SetEnabled(PILLBOX, true))
        eq(writes, 1, 'only the first SetEnabled(PILLBOX, true) is new')
        writes = 0
        check(Api.SetEnabled(PILLBOX, true))
        check(Api.ResetStyle(G9))
        eq(writes, 0, 'same values: no disk write')
        -- two separate changes: the second waits for the cool-down
        check(Api.SetStyle(OFFICE, { style = 'rich' }))
        local t0 = Stubs.w.time
        Stubs.flushTimers()
        check(Api.SetStyle(OFFICE, { style = 'warm' }))
        Stubs.flushTimers()
        check(Stubs.w.time - t0 >= S.PUBLISH_MS, 'at most one write every PUBLISH_MS')
    end)

    test('state: player views are grouped and not sent again when unchanged', function()
        local w = server()
        local Api = DisDevIpl.Api
        local sets = 0
        local P = _G.Player
        _G.Player = function(src)
            local p = P(src)
            local set = p.state.set
            p.state.set = function(...)
                sets = sets + 1
                return set(...)
            end
            return p
        end
        check(Api.SetPlayerView(1, OFFICE, { style = 'warm' }))
        check(Api.SetPlayerView(1, BUNKER, { tint = 2 }))
        Stubs.flushTimers()
        eq(sets, 1, 'two views in one tick = one write')
        check(Api.SetPlayerView(1, OFFICE, { style = 'warm' }))
        check(Api.SetPlayerView(2, OFFICE, nil))
        Stubs.flushTimers()
        eq(sets, 1, 'same view, no view to clear: nothing sent')
        eq(w.playerState[1]['disdev-ipl:view'].value[BUNKER].tint, 2)
    end)

    test('logs: received values are cut, distinct errors are bounded', function()
        server()
        local U = DisDevIpl.Util
        local long = ('x'):rep(5000)
        DisDevIpl.Api.SetStyle(long, { style = 'warm' })
        for _, l in ipairs(Stubs.w.logs) do
            check(#l < 300, 'log line cut: ' .. #l)
        end
        local before = #Stubs.w.logs
        for i = 1, U.MAX_ONCE + 50 do
            DisDevIpl.Api.SetStyle('nope.' .. i, {})
        end
        check(#Stubs.w.logs - before <= U.MAX_ONCE + 1, 'bounded')
        check(Stubs.logged('too many distinct errors'))
    end)

    test('client: a forged or stale bag value is ignored, the client keeps working', function()
        local w = client({ global = serverGlobal() })
        Stubs.bagChange('disdev-ipl', {
            r = 9,
            i = { [OFFICE] = { style = 'gold' }, ['no.such'] = { style = 'x' }, [BUNKER] = { tint = 'big' } },
            e = { [PILLBOX] = 'yes', [DESTROYED] = true },
            x = 'oops',
        })
        local A = DisDevIpl.Apply
        eq(A.global.i[OFFICE], nil, 'unknown style dropped')
        eq(A.global.i['no.such'], nil)
        eq(A.global.i[BUNKER], nil, 'wrong type dropped')
        eq(A.global.e[PILLBOX], nil)
        eq(A.global.e[DESTROYED], true)
        Stubs.bagChange('disdev-ipl:view', { [OFFICE] = { tint = -1 }, [BUNKER] = { style = 'b' } })
        eq(A.view[OFFICE], nil)
        eq(A.view[BUNKER].style, 'b')
        check(w.ipls['ex_dt1_02_office_02b'], 'default style still applied')
    end)

    test('client: several changes in one tick cost one sync', function()
        client({ global = serverGlobal() })
        local syncs = 0
        local sync = DisDevIpl.Apply.syncIpls
        DisDevIpl.Apply.syncIpls = function()
            syncs = syncs + 1
            sync()
        end
        local CApi = DisDevIpl.ClientApi
        CApi.Preview(BUNKER, { style = 'a' })
        CApi.Preview(BUNKER, { style = 'b' })
        CApi.Preview(OFFICE, { style = 'warm' })
        Stubs.flushTimers()
        eq(syncs, 1)
        check(CApi.Preview(OFFICE, { style = 'warm' }))
        Stubs.flushTimers()
        eq(syncs, 1, 'same preview: no sync')
    end)

    test('client: per-frame work only while the player is inside the interior', function()
        local w = client({ global = serverGlobal() })
        local A = DisDevIpl.Apply
        local frames, waits = 0, {}
        local state = { stop = false }
        local Wt = _G.Wait
        _G.Wait = function(ms)
            waits[#waits + 1] = ms
            Wt(ms)
            if #waits == 3 then
                w.playerInterior = 7 -- walks in
            elseif #waits >= 8 then
                state.stop = true
            end
        end
        A.whileInside(7, state, function()
            frames = frames + 1
        end)
        _G.Wait = Wt
        eq(waits[1], A.INSIDE_CHECK_MS, 'outside: sleeps')
        check(frames > 0, 'inside: draws')
        eq(waits[#waits], 0, 'inside: every frame')
    end)

    test('client: applied event only on entry or when something changed', function()
        local g2 = serverGlobal(function(Api)
            Api.SetStyle(OFFICE, { style = 'warm' })
        end)
        local w = client({ global = serverGlobal() })
        Stubs.addInterior(7, 938.31, -3196.11, -100.0, 'gr_grdlc_int_02', { sample_room = 0 })
        local W = DisDevIpl.Watcher
        w.pos = { x = 938.0, y = -3196.0, z = -100.0 }
        W.tick()
        local function count()
            local n = 0
            for _, ev in ipairs(w.clientEvents) do
                if ev.name == 'disdev-ipl:applied' and ev.args[1] == BUNKER then
                    n = n + 1
                end
            end
            return n
        end
        eq(count(), 1)
        -- another interior changes: this one is applied again but nothing differs
        Stubs.bagChange('disdev-ipl', g2)
        check(w.ipls['ex_dt1_02_office_01a'], 'the change was applied')
        eq(count(), 1, 'no event for nothing')
    end)

    test('debug: needs the convar and the ACE checked by the server', function()
        local w = server({ convars = { disdev_ipl_debug = 'true' }, aces = { [1] = 'command.ipldebug' } })
        check(Stubs.logged('debug tool is on'))
        eq(w.playerState[1]['disdev-ipl:debug'].value, true)
        eq(w.playerState[2]['disdev-ipl:debug'].value, false)
        server()
        check(not Stubs.logged('debug tool is on'), 'no warning when off')
        client({ global = serverGlobal(), convars = { disdev_ipl_debug = 'true' } })
        DisDevIpl.Debug.command({ 'next' })
        check(Stubs.logged('you need the ACE command.ipldebug'))
        LocalPlayer.state['disdev-ipl:debug'] = true
        check(DisDevIpl.Debug.allowed())
    end)

    test('debug: the stop during a teleport puts the player back, unfrozen and the screen on', function()
        local w = client({ global = serverGlobal() })
        local pos, frozen, black = vector3(10.0, 20.0, 30.0), false, false
        _G.PlayerPedId = function()
            return 1
        end
        _G.GetEntityCoords = function()
            return pos
        end
        _G.GetEntityHeading = function()
            return 90.0
        end
        _G.SetEntityHeading = function() end
        _G.SetEntityCoordsNoOffset = function(_, x, y, z)
            pos = vector3(x, y, z)
        end
        _G.FreezeEntityPosition = function(_, on)
            frozen = on
        end
        _G.DoScreenFadeOut = function()
            black = true
        end
        _G.DoScreenFadeIn = function()
            black = false
        end
        _G.IsScreenFadedOut = function()
            return black
        end
        _G.RequestCollisionAtCoord = function() end
        _G.HasCollisionLoadedAroundEntity = function()
            return false
        end
        _G.Wait = coroutine.yield
        w.threads = {}
        local entry = DisDevIpl.Util.copy(DisDevIpl.Catalogue.byId[BUNKER])
        entry.entry = nil
        DisDevIpl.Debug.teleport(entry)
        local thread = coroutine.create(w.threads[1])
        check(coroutine.resume(thread))
        check(frozen and black and pos.x ~= 10.0, 'the teleport is waiting for the place')
        for _, fn in ipairs(w.events.onResourceStop) do
            fn('disdev-ipl')
        end
        check(not frozen and not black, 'the player can move and see')
        eq(pos.x, 10.0, 'back where he was')
    end)

    test('debug: the dump lists the objects created for a place', function()
        client({ global = serverGlobal() })
        _G.DoesEntityExist = function()
            return false
        end
        local entry = DisDevIpl.Catalogue.byId[BUNKER]
        DisDevIpl.Specials.props[BUNKER] = { wanted = {}, handles = { ['prop@1,2,3,0'] = 77 }, pending = {} }
        DisDevIpl.Watcher.inside = function()
            return { [BUNKER] = entry }
        end
        for _, name in ipairs({ 'IsValidInterior', 'IsInteriorReady', 'IsInteriorDisabled', 'IsInteriorCapped' }) do
            _G[name] = function()
                return true
            end
        end
        _G.PlayerPedId = function()
            return 1
        end
        _G.GetEntityCoords = function()
            return setmetatable({ x = 0.0, y = 0.0, z = 0.0 }, {
                __sub = function()
                    return { 1 }
                end,
            })
        end
        _G.GetEntityHeading = function()
            return 0.0
        end
        _G.GetRoomKeyFromEntity = function()
            return 0
        end
        local text = table.concat(DisDevIpl.Dump.collect(), '\n')
        check(text:find('objects created: 77(exists=false', 1, true), text)
    end)

    test('debug: find prints the hideModel and object tags of the closest object of a model', function()
        client({ global = serverGlobal(), convars = { disdev_ipl_debug = 'true' } })
        local asked
        _G.IsModelInCdimage = function(hash)
            return hash == GetHashKey('prop_door_01')
        end
        _G.PlayerPedId = function()
            return 1
        end
        _G.GetEntityCoords = function(e)
            return e == 1 and vector3(10.0, 20.0, 30.0) or vector3(11.5, 21.25, 30.5)
        end
        _G.GetEntityHeading = function()
            return 90.0
        end
        _G.GetClosestObjectOfType = function(_, _, _, r, hash)
            asked = r
            return hash == GetHashKey('prop_door_01') and 7 or 0
        end
        eq(
            DisDevIpl.Debug.findLine('prop_door_01', '5'),
            '"hideModel:prop_door_01@11.500,21.250,30.500"  "object:prop_door_01@11.500,21.250,30.500,90.0"'
        )
        eq(asked, 5.0)
        DisDevIpl.Debug.findLine('prop_door_01', '9999')
        eq(asked, DisDevIpl.Debug.FIND_MAX_RADIUS, 'radius clamped')
        check(DisDevIpl.Debug.findLine('nope'):find('not in this game build', 1, true))
    end)

    test('debug: /ipldebug reads the ACE again at each use (admin group given after joining)', function()
        local w = server({ convars = { disdev_ipl_debug = 'true' } })
        eq(w.playerState[1]['disdev-ipl:debug'].value, false, 'no ACE when joining')
        w.aces[1] = 'command.ipldebug' -- the framework adds the admin principal later
        w.clientEvents = {}
        w.commands.ipldebug.fn(1, { 'tp', ('x'):rep(500), '5', 'extra' })
        eq(w.playerState[1]['disdev-ipl:debug'].value, true)
        local ev = w.clientEvents[1]
        eq(ev.name, 'disdev-ipl:debug')
        eq(ev.target, 1)
        eq(ev.args[1], true)
        eq(#ev.args[2], 3, 'three arguments at most')
        eq(#ev.args[2][2], 64, 'argument clipped')
        check(w.commands.ipldebug.restricted == false, 'every player may ask; the server decides')
        -- without the ACE: refused, and the client says so
        w.clientEvents = {}
        w.commands.ipldebug.fn(2, { 'next' })
        eq(w.clientEvents[1].args[1], false)
        client({ global = serverGlobal(), convars = { disdev_ipl_debug = 'true' } })
        w = Stubs.w
        w.netEvents['disdev-ipl:debug'](false, { 'next' })
        check(Stubs.logged('you need the ACE command.ipldebug'))
    end)

    test('command: a player gets long answers in packets of 50 lines', function()
        local w = server()
        local lines = #DisDevIpl.Commands.run({ 'list' })
        w.commands.ipl.fn(1, { 'list' })
        local events = 0
        for _, ev in ipairs(w.clientEvents) do
            if ev.name == 'disdev-ipl:reply' then
                events = events + 1
            end
        end
        eq(events, math.ceil(lines / 50))
    end)

    -- Code rules -------------------------------------------------------------------------------------------------
    test('code: one client to server event (the menu request), no framework call, no require', function()
        -- only exception: the debug dump (client/dump.lua -> server/dump.lua, access checked again on the server)
        local debugDump = { ['client/dump.lua'] = true, ['server/dump.lua'] = true }
        local forbidden = {
            'TriggerLatentServerEvent',
            'ESX%.',
            'QBCore%.',
            'exports%.es_extended',
            'qbx_core',
            'require%s*%(',
        }
        local blocks = { 'shared_scripts', 'server_scripts', 'client_scripts' }
        for _, block in ipairs(blocks) do
            for _, file in ipairs(Stubs.manifestFiles(block)) do
                local text = Stubs.readFile(Stubs.resource .. '/' .. file)
                for _, p in ipairs(forbidden) do
                    check(
                        not text:find(p) or (debugDump[file] and p == 'TriggerLatentServerEvent'),
                        file .. ' uses ' .. p
                    )
                end
                for name in text:gmatch("TriggerServerEvent%(%s*'([^']+)'") do
                    check(file == 'client/menu.lua' and name == 'disdev-ipl:menu:request', file .. ' sends ' .. name)
                end
                for name in text:gmatch("RegisterNetEvent%(%s*'([^']+)'") do
                    if block == 'server_scripts' and not debugDump[file] then
                        eq(name, 'disdev-ipl:menu:request', file .. ' listens to a client event')
                    end
                end
            end
        end
    end)
end
