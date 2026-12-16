---
title: "Fejlesztői API"
icon: "code"
nav_order: 8
permalink: "/hu/api.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Fejlesztői API

Minden exportot így hívunk: `exports['disdev-ipl']:Name(...)`. A belső terek azonosítói, stílusai, változatai és opciói a [katalógus](interiors/index.md) minden belsőtér-oldalán megtalálhatók; a választástáblát a [Beállítás](configuration.md#choices) írja le.

- **A szerverexportok** minden játékos nevében döntenek: state bagekkel szinkronizáltak, újraindítás után is megmaradnak (kivéve ha `persist = false`).
- **A kliensexportok** egy játékosra nézve helyiek: előnézet, készenlét, bármely IPL.
- **Az indítási sorrend nem számít**: a disdev-ipl készenléte előtti hívást eltárolja, és azonnal lefuttatja, amint kész (`true, 'queued'` értéket ad vissza).
- **Minden hívás ellenőrzött**: az érvénytelen hívás nem változtat semmit, és `false` értéket ad vissza egy okkal. Egyetlen kliens sem módosíthatja a megosztott állapotot: a kliensektől nincs hálózati event.

## Szerverexportok

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Választásokat állít be minden játékosnak. A `choices` összefésülődik a már beállítottakkal. Az `opts.persist = false` a módosítást csak a következő újraindításig tartja meg.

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

Visszaadja a tényleges választásokat (minden mező kitöltve, az alapértékek összefésülve), vagy `nil, reason` értéket.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Törli az API vagy a konzol által ehhez a belső térhez beállított választásokat: vissza a `config.lua`-hoz, majd a katalógus alapértékéhez.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled és IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Betölt (`true`) vagy eltávolít (`false`) egy belső teret minden játékosnak. Az ugyanazon a helyen osztozó belső terek (`exclusiveWith`) kiváltják egymást. Az `IsEnabled` csak akkor `true`, ha a belső tér engedélyezett és elérhető ezen a buildon. Azoknak a helyiségeknek, amelyek a játékban mindig a térképen vannak, nincs kapcsolójuk (a `GetInterior` válaszában a `switchable` értéke `false`): a `SetEnabled(id, false)` válasza `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Csak egy játékos által látott választások (például egy lakás tulajdonosa és a vendégek, akiknek szintén megadod a nézetet). A `nil` választás törli a nézetet. A nézetek törlődnek, amikor a játékos kilép.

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

A `filter` opcionális: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Minden elem: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Árkádterem (`casinoheist.arcade.main`): a jósnőgép, amely a pincébe vezető lépcsőt takarja, zárva (`false`) vagy nyitva (`true`, a gyári érték), minden játékosnak ugyanúgy, és konzolos módosításként megőrizve (`opts.persist = false`: a következő újraindításig). A `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })` rövidítése. Kösd a saját szabályaidhoz (az árkád tulajdonosa, munka, tárgy...): a DisDev IPL soha nem dönti el, ki nyithatja ki.

```lua
-- a te erőforrásod, szerveroldalon: a tulajdonos kinyitja a titkos átjárót
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

A teljes katalógusbejegyzés és az állapota: a `ListInteriors` mezői, plusz `coords` (vector3), `entry` (vector4 vagy nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` és `choices` (tényleges választások).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Okok

| Ok | Jelentés |
|---|---|
| `unknown_interior` | Az azonosító nincs a katalógusban. |
| `invalid_choice` | Egy érték nem megengedett; a `detail` az üzenet a lehetséges értékekkel. Semmi sem érvényesült. |
| `needs_build` | A belső térhez újabb játék build kell; a `detail` ez a build. |
| `enhanced_only` | A belső tér csak a GTA V Enhanced-en létezik. |
| `disabled` | A belső tér a `Config.Disabled` listában van. |
| `not_switchable` | A hely mindig a térkép része, semmi sem változna; a `detail` annak a helynek az azonosítója, amelyhez tartozik, ha van ilyen (a Cayo Perico-sziget egyik helyisége). |
| `invalid_player` | A `SetPlayerView` olyan játékost kapott, aki nincs csatlakozva. |
| `too_many_views` | Túl sok nézet ehhez a játékoshoz. |
| `not_ready` | Túl sok hívás vár, miközben a disdev-ipl indul. |

### Szerver event

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Kliensexportok

### Preview és EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

A választásokat csak ennek a játékosnak mutatja, egy időre (egy berendezési bolt). Az előnézet törlődik, amikor a játékos elhagyja a belső teret, vagy az `EndPreview` hívással.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Az ennek a játékosnak alkalmazott választások, vagy `nil, 'not_active'`, ha a belső tér nincs betöltve.

### IsReady és OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

Az `OnReady` egyszer hívja meg a `cb(interiorHandle)` függvényt, amikor a belső tér betöltődött és beállt (azonnal, ha már így van). Használd a saját objektumaid elhelyezéséhez.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

Az ezeken a koordinátákon lévő kezelt belső tér katalógusazonosítója, vagy `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl és UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

A játék bármely IPL-je, buildellenőrzéssel, ha a buildje ismert. Helyi ennek a játékosnak. Az IPL-nevek a [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/) oldalon vannak felsorolva.

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors és GetInterior

Ugyanaz, mint a szerveren, az elérhetőség ennek a játékosnak a játékán ellenőrizve, plusz `conflict` (ezen a helyen egyedi MLO-t találtak) és a `GetInterior`-ban a `ready`.

### Kliens event

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
