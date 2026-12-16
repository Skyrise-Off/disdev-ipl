---
title: "API för utvecklare"
icon: "code"
nav_order: 8
permalink: "/sv/api.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API för utvecklare

Alla exports anropas med `exports['disdev-ipl']:Name(...)`. Interiörs-id:n, stilar, varianter och alternativ finns på varje interiörsida i [katalogen](interiors/index.md); tabellen med val beskrivs i [Konfiguration](configuration.md#choices).

- **Serverexports** bestämmer för alla spelare: synkas med state bags, finns kvar efter en omstart (om inte `persist = false`).
- **Klientexports** är lokala för en spelare: förhandsvisning, beredskap, valfri IPL.
- **Startordningen spelar ingen roll**: ett anrop som görs innan disdev-ipl är redo sparas och körs så fort den är redo (det returnerar `true, 'queued'`).
- **Varje anrop kontrolleras**: ett ogiltigt anrop ändrar ingenting och returnerar `false` med en orsak. Ingen klient kan ändra det delade tillståndet: det finns inget nätverksevent från klienterna.

## Serverexports

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Sätter val för alla spelare. `choices` slås ihop med det som redan är satt. `opts.persist = false` behåller ändringen bara till nästa omstart.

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

Returnerar de gällande valen (alla fält ifyllda, standardvärden sammanslagna), eller `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Tar bort valen som satts av API:et eller konsolen för den här interiören: tillbaka till `config.lua`, sedan till katalogens standard.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled och IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Laddar (`true`) eller laddar ur (`false`) en interiör för alla spelare. Interiörer som delar samma plats (`exclusiveWith`) laddar ur varandra. `IsEnabled` är `true` bara om interiören är aktiverad och tillgänglig på den här builden. Rum som spelet alltid har på kartan har ingen brytare (`switchable` är `false` i `GetInterior`): `SetEnabled(id, false)` svarar `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Val som bara en spelare ser (till exempel ägaren av en lägenhet och de gäster du också ger vyn). `nil` som val rensar vyn. Vyerna tas bort när spelaren lämnar servern.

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

`filter` är valfritt: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Varje post: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Arkadhall (`casinoheist.arcade.main`): spåkvinnemaskinen som döljer trappan till källaren, stängd (`false`) eller öppen (`true`, fabriksvärdet), lika för alla spelare och sparad som en konsoländring (`opts.persist = false`: till nästa omstart). Genväg för `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Koppla den till dina egna regler (ägaren av arkadhallen, jobb, föremål...): DisDev IPL bestämmer aldrig vem som får öppna den.

```lua
-- din resurs, serversidan: ägaren öppnar den hemliga gången
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

Hela katalogposten och dess tillstånd: fälten i `ListInteriors` plus `coords` (vector3), `entry` (vector4 eller nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` och `choices` (gällande val).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Orsaker

| Orsak | Betydelse |
|---|---|
| `unknown_interior` | Id:t finns inte i katalogen. |
| `invalid_choice` | Ett värde är inte tillåtet; `detail` är meddelandet med de möjliga värdena. Inget tillämpades. |
| `needs_build` | Interiören kräver en nyare spelbuild; `detail` är den builden. |
| `enhanced_only` | Interiören finns bara i GTA V Enhanced. |
| `disabled` | Interiören finns i `Config.Disabled`. |
| `not_switchable` | Platsen är alltid en del av kartan, inget skulle ändras; `detail` är id för platsen den hör till, om det finns en (ett rum på ön Cayo Perico). |
| `invalid_player` | `SetPlayerView` fick en spelare som inte är ansluten. |
| `too_many_views` | För många vyer för den här spelaren. |
| `not_ready` | För många anrop väntar medan disdev-ipl startar. |

### Serverevent

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Klientexports

### Preview och EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Visar val bara för den här spelaren, en kort stund (en inredningsbutik). Förhandsvisningen tas bort när spelaren lämnar interiören, eller med `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Valen som tillämpats för den här spelaren, eller `nil, 'not_active'` om interiören inte är laddad.

### IsReady och OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` anropar `cb(interiorHandle)` en gång, när interiören är laddad och inställd (direkt om den redan är det). Använd den för att placera dina egna objekt.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

Katalog-id:t för den hanterade interiören på de här koordinaterna, eller `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl och UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Vilken IPL som helst i spelet, med en buildkontroll när dess build är känd. Lokalt för den här spelaren. IPL-namnen finns listade på [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors och GetInterior

Samma som på servern, med tillgängligheten kontrollerad mot den här spelarens spel, plus `conflict` (en egen MLO hittades på den här platsen) och, i `GetInterior`, `ready`.

### Klientevent

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
