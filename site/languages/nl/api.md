---
title: "Developer-API"
icon: "code"
nav_order: 8
permalink: "/nl/api.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Developer-API

Alle exports worden aangeroepen met `exports['disdev-ipl']:Name(...)`. Interior-id's, stijlen, varianten en opties staan op elke interior-pagina van de [catalogus](interiors/index.md); de tabel met keuzes wordt beschreven in [Configuratie](configuration.md#choices).

- **Server-exports** beslissen voor alle spelers: gesynchroniseerd met state bags, bewaard na een herstart (tenzij `persist = false`).
- **Client-exports** zijn lokaal voor één speler: preview, gereedheid, elke IPL.
- **De startvolgorde maakt niet uit**: een aanroep voordat disdev-ipl gereed is wordt onthouden en uitgevoerd zodra het gereed is (hij geeft `true, 'queued'` terug).
- **Elke aanroep wordt gecontroleerd**: een ongeldige aanroep verandert niets en geeft `false` terug met een reden. Geen enkele client kan de gedeelde status wijzigen: er is geen netwerkevent vanuit de clients.

## Server-exports

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Stelt keuzes in voor alle spelers. `choices` wordt samengevoegd met wat al is ingesteld. `opts.persist = false` houdt de wijziging alleen tot de volgende herstart.

```lua
local ok, reason, detail = exports['disdev-ipl']:SetStyle('executive.office.arcadius', {
    style = 'rich',
    options = { booze = true, cash_01 = true },
})
if not ok then print(reason, detail) end
```

### GetStyle

```lua
choices, reason = exports['disdev-ipl']:GetStyle(id)
```

Geeft de geldende keuzes terug (elk veld gevuld, standaardwaarden samengevoegd), of `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Verwijdert de keuzes die via de API of de console voor deze interior zijn ingesteld: terug naar `config.lua`, daarna naar de standaard van de catalogus.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled en IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Laadt (`true`) of ontlaadt (`false`) een interior voor alle spelers. Interiors op dezelfde plek (`exclusiveWith`) ontladen elkaar. `IsEnabled` is alleen `true` als de interior aan staat en beschikbaar is in deze build. Ruimtes die de game altijd op de kaart heeft, hebben geen schakelaar (`switchable` is `false` in `GetInterior`): `SetEnabled(id, false)` antwoordt `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Keuzes die maar één speler ziet (bijvoorbeeld de eigenaar van een appartement en de gasten aan wie je de weergave ook geeft). `nil` als `choices` wist de weergave. Weergaven worden verwijderd als de speler weggaat.

```lua
-- the owner and a guest see the same decoration
for _, playerId in ipairs({ owner, guest }) do
    exports['disdev-ipl']:SetPlayerView(playerId, 'apartment.penthouse.eclipse1', { style = 'regal' })
end
-- back to the shared style
exports['disdev-ipl']:SetPlayerView(guest, 'apartment.penthouse.eclipse1', nil)
```

### ListInteriors

```lua
list = exports['disdev-ipl']:ListInteriors(filter)
```

`filter` is optioneel: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Elk item: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Arcade (`casinoheist.arcade.main`): de waarzegster-automaat die de trap naar de kelder verbergt, dicht (`false`) of open (`true`, de fabriekswaarde), gelijk voor alle spelers en bewaard zoals een consolewijziging (`opts.persist = false`: tot de volgende herstart). Snelkoppeling van `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Koppel het aan je eigen regels (eigenaar van de arcade, baan, item...): DisDev IPL beslist nooit wie hem mag openen.

```lua
-- je resource, serverzijde: de eigenaar opent de geheime doorgang
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

De volledige catalogusinvoer en zijn status: de velden van `ListInteriors` plus `coords` (vector3), `entry` (vector4 of nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` en `choices` (geldende keuzes).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Reasons

| Reason | Betekenis |
|---|---|
| `unknown_interior` | De id staat niet in de catalogus. |
| `invalid_choice` | Een waarde is niet toegestaan; `detail` is de melding met de mogelijke waarden. Er is niets toegepast. |
| `needs_build` | De interior heeft een nieuwere game-build nodig; `detail` is die build. |
| `enhanced_only` | De interior bestaat alleen op GTA V Enhanced. |
| `disabled` | De interior staat in `Config.Disabled`. |
| `not_switchable` | De plek hoort altijd bij de kaart, er zou niets veranderen; `detail` is de id van de plek waar hij bij hoort, als die er is (een ruimte van het eiland Cayo Perico). |
| `invalid_player` | `SetPlayerView` kreeg een speler die niet verbonden is. |
| `too_many_views` | Te veel weergaven voor deze speler. |
| `not_ready` | Te veel wachtende aanroepen terwijl disdev-ipl start. |

### Server-event

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Client-exports

### Preview en EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Toont keuzes alleen aan deze speler, voor even (een inrichtingswinkel). De preview wordt verwijderd als de speler de interior verlaat, of met `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

De keuzes die voor deze speler zijn toegepast, of `nil, 'not_active'` als de interior niet is geladen.

### IsReady en OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` roept `cb(interiorHandle)` één keer aan, wanneer de interior is geladen en ingesteld (meteen als hij dat al is). Gebruik het om je eigen objecten te plaatsen.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

De catalogus-id van de beheerde interior op deze coördinaten, of `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl en UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Elke IPL van de game, met een buildcontrole als de build bekend is. Lokaal voor deze speler. De IPL-namen staan op [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors en GetInterior

Hetzelfde als op de server, met de beschikbaarheid gecontroleerd tegen de game van deze speler, plus `conflict` (op deze plek is een eigen MLO gevonden) en, bij `GetInterior`, `ready`.

### Client-event

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
