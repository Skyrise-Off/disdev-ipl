---
title: "API pro vývojáře"
icon: "code"
nav_order: 6
permalink: "/cs/api.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API pro vývojáře

Všechny exporty se volají přes `exports['disdev-ipl']:Name(...)`. Id interiérů, styly, varianty a volby jsou na stránce každého interiéru v [katalogu](interiors/index.md); tabulka voleb je popsána v [Konfiguraci](configuration.md#choices).

- **Exporty serveru** rozhodují pro každého hráče: synchronizují se přes state bagy, uchovají se po restartu (pokud není `persist = false`).
- **Exporty klienta** jsou lokální pro jednoho hráče: náhled, připravenost, libovolný IPL.
- **Pořadí startu nehraje roli**: volání provedené před připraveností disdev-ipl se uchová a spustí, jakmile bude připraven (vrátí `true, 'queued'`).
- **Každé volání se kontroluje**: neplatné volání nic nezmění a vrátí `false` s důvodem. Žádný klient nemůže měnit sdílený stav: z klientů nevede žádný síťový event.

## Exporty serveru

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Nastaví volby pro každého hráče. `choices` se sloučí s tím, co už je nastaveno. `opts.persist = false` zachová změnu jen do příštího restartu.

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

Vrátí platné volby (každé pole vyplněné, výchozí hodnoty sloučené) nebo `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Odstraní volby nastavené přes API nebo konzoli pro tento interiér: návrat na `config.lua`, potom na výchozí hodnotu katalogu.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled a IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Načte (`true`) nebo uvolní (`false`) interiér pro každého hráče. Interiéry, které sdílejí stejné místo (`exclusiveWith`), se navzájem uvolňují. `IsEnabled` je `true` jen tehdy, když je interiér zapnutý a na tomto buildu dostupný. Místnosti, které hra vždy má na mapě, nemají přepínač (`switchable` je v `GetInterior` `false`): `SetEnabled(id, false)` vrátí `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Volby, které vidí jen jeden hráč (například majitel bytu a hosté, kterým pohled také dáš). Volby `nil` pohled zruší. Pohledy se odstraní, když hráč odejde.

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

`filter` je nepovinný: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Každá položka: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Herna (`casinoheist.arcade.main`): automat věštkyně, který skrývá schodiště do suterénu, zavřený (`false`) nebo otevřený (`true`, tovární hodnota), stejný pro všechny hráče a uložený jako změna z konzole (`opts.persist = false`: do příštího restartu). Zkratka pro `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Napoj ho na vlastní pravidla (majitel herny, práce, předmět...): DisDev IPL nikdy nerozhoduje, kdo ho smí otevřít.

```lua
-- tvůj resource, na straně serveru: majitel otevře tajnou chodbu
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

Celý záznam katalogu a jeho stav: pole z `ListInteriors` plus `coords` (vector3), `entry` (vector4 nebo nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` a `choices` (platné volby).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Důvody

| Důvod | Význam |
|---|---|
| `unknown_interior` | Id není v katalogu. |
| `invalid_choice` | Hodnota není povolena; `detail` je zpráva s možnými hodnotami. Nic se nepoužilo. |
| `needs_build` | Interiér potřebuje novější build hry; `detail` je tento build. |
| `enhanced_only` | Interiér existuje jen v GTA V Enhanced. |
| `disabled` | Interiér je v `Config.Disabled`. |
| `not_switchable` | Místo je vždy součástí mapy, nic by se nezměnilo; `detail` je id místa, ke kterému patří, pokud nějaké je (místnost ostrova Cayo Perico). |
| `invalid_player` | `SetPlayerView` dostal hráče, který není připojen. |
| `too_many_views` | Příliš mnoho pohledů pro tohoto hráče. |
| `not_ready` | Příliš mnoho volání čeká, zatímco disdev-ipl startuje. |

### Event serveru

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Exporty klienta

### Preview a EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Ukáže volby jen tomuto hráči, na chvíli (obchod s dekoracemi). Náhled se odstraní, když hráč interiér opustí, nebo přes `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Volby použité pro tohoto hráče, nebo `nil, 'not_active'`, pokud interiér není načten.

### IsReady a OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` zavolá `cb(interiorHandle)` jednou, když je interiér načten a nastaven (okamžitě, pokud už je). Použij ho k umístění vlastních objektů.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

Id z katalogu spravovaného interiéru na těchto souřadnicích, nebo `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl a UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Libovolný IPL hry, s kontrolou buildu, pokud je jeho build znám. Lokální pro tohoto hráče. Názvy IPL jsou uvedeny v [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors a GetInterior

Stejné jako na serveru, s dostupností ověřenou vůči hře tohoto hráče, plus `conflict` (na tomto místě bylo nalezeno vlastní MLO) a v `GetInterior` také `ready`.

### Event klienta

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
