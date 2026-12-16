---
title: "API til udviklere"
icon: "code"
nav_order: 6
permalink: "/da/api.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API til udviklere

Alle exports kaldes med `exports['disdev-ipl']:Name(...)`. Interiør-id'er, stilarter, varianter og indstillinger står på hver interiørside i [kataloget](interiors/index.md); tabellen med valg er beskrevet i [Konfiguration](configuration.md#choices).

- **Serverexports** bestemmer for alle spillere: synkroniseres med state bags, bevares efter en genstart (medmindre `persist = false`).
- **Klientexports** er lokale for én spiller: forhåndsvisning, klarhed, enhver IPL.
- **Startrækkefølgen er ligegyldig**: et kald foretaget før disdev-ipl er klar, gemmes og køres, så snart den er klar (det returnerer `true, 'queued'`).
- **Hvert kald kontrolleres**: et ugyldigt kald ændrer intet og returnerer `false` med en årsag. Ingen klient kan ændre den delte tilstand: der er ingen netværksevent fra klienterne.

## Serverexports

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Sætter valg for alle spillere. `choices` flettes oven på det, der allerede er sat. `opts.persist = false` beholder ændringen kun til næste genstart.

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

Returnerer de gældende valg (alle felter udfyldt, standardværdier flettet ind), eller `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Fjerner de valg, som API'et eller konsollen har sat for denne interiør: tilbage til `config.lua`, derefter til katalogets standard.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled og IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Indlæser (`true`) eller frigiver (`false`) en interiør for alle spillere. Interiører, der deler samme sted (`exclusiveWith`), frigiver hinanden. `IsEnabled` er kun `true`, hvis interiøren er aktiveret og tilgængelig på denne build. Rum, som spillet altid har på kortet, har ingen kontakt (`switchable` er `false` i `GetInterior`): `SetEnabled(id, false)` svarer `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Valg, som kun én spiller ser (for eksempel ejeren af en lejlighed og de gæster, du også giver visningen). `nil` som valg rydder visningen. Visninger fjernes, når spilleren forlader serveren.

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

`filter` er valgfrit: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Hvert element: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Arkadehal (`casinoheist.arcade.main`): spåkonemaskinen, der skjuler trappen til kælderen, lukket (`false`) eller åben (`true`, fabriksværdien), ens for alle spillere og gemt som en konsolændring (`opts.persist = false`: indtil næste genstart). Genvej til `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Kobl den til dine egne regler (ejeren af arkadehallen, job, genstand...): DisDev IPL bestemmer aldrig, hvem der må åbne den.

```lua
-- din ressource, serversiden: ejeren åbner den hemmelige gang
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

Hele katalogindgangen og dens tilstand: felterne fra `ListInteriors` plus `coords` (vector3), `entry` (vector4 eller nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` og `choices` (gældende valg).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Årsager

| Årsag | Betydning |
|---|---|
| `unknown_interior` | Id'et findes ikke i kataloget. |
| `invalid_choice` | En værdi er ikke tilladt; `detail` er beskeden med de mulige værdier. Intet blev anvendt. |
| `needs_build` | Interiøren kræver en nyere spilbuild; `detail` er den build. |
| `enhanced_only` | Interiøren findes kun i GTA V Enhanced. |
| `disabled` | Interiøren står i `Config.Disabled`. |
| `not_switchable` | Stedet er altid en del af kortet, intet ville ændre sig; `detail` er id'et på det sted, det hører til, hvis der er et (et rum på øen Cayo Perico). |
| `invalid_player` | `SetPlayerView` fik en spiller, som ikke er forbundet. |
| `too_many_views` | For mange visninger for denne spiller. |
| `not_ready` | For mange kald venter, mens disdev-ipl starter. |

### Serverevent

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Klientexports

### Preview og EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Viser valg kun for denne spiller, et øjeblik (en indretningsbutik). Forhåndsvisningen fjernes, når spilleren forlader interiøren, eller med `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

De valg, der er anvendt for denne spiller, eller `nil, 'not_active'`, hvis interiøren ikke er indlæst.

### IsReady og OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` kalder `cb(interiorHandle)` én gang, når interiøren er indlæst og sat op (med det samme, hvis den allerede er det). Brug den til at placere dine egne objekter.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

Katalog-id'et for den administrerede interiør ved disse koordinater, eller `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl og UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Enhver IPL i spillet, med en buildkontrol, når dens build er kendt. Lokalt for denne spiller. IPL-navnene er listet på [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors og GetInterior

Det samme som på serveren, med tilgængeligheden kontrolleret mod denne spillers spil, plus `conflict` (en egen MLO blev fundet på dette sted) og, i `GetInterior`, `ready`.

### Klientevent

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
