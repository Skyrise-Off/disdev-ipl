---
title: "API dla deweloperów"
icon: "code"
nav_order: 8
permalink: "/pl/api.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API dla deweloperów

Wszystkie eksporty wywołuje się przez `exports['disdev-ipl']:Name(...)`. Id wnętrz, style, warianty i opcje są na stronie każdego wnętrza w [katalogu](interiors/index.md); tabela wyborów jest opisana w [Konfiguracji](configuration.md#choices).

- **Eksporty serwera** decydują dla każdego gracza: synchronizowane przez state bags, zachowane po restarcie (chyba że `persist = false`).
- **Eksporty klienta** są lokalne dla jednego gracza: podgląd, gotowość, dowolny IPL.
- **Kolejność startu nie ma znaczenia**: wywołanie wykonane przed gotowością disdev-ipl jest zapamiętane i uruchomione, gdy tylko będzie gotowy (zwraca `true, 'queued'`).
- **Każde wywołanie jest sprawdzane**: nieprawidłowe wywołanie niczego nie zmienia i zwraca `false` z powodem. Żaden klient nie może zmienić wspólnego stanu: klienci nie mają żadnego eventu sieciowego.

## Eksporty serwera

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Ustawia wybory dla każdego gracza. `choices` jest scalane z tym, co już ustawiono. `opts.persist = false` zachowuje zmianę tylko do następnego restartu.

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

Zwraca obowiązujące wybory (każde pole wypełnione, wartości domyślne scalone) albo `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Usuwa wybory ustawione przez API lub konsolę dla tego wnętrza: powrót do `config.lua`, potem do wartości domyślnej katalogu.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled i IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Ładuje (`true`) lub wyładowuje (`false`) wnętrze dla każdego gracza. Wnętrza dzielące to samo miejsce (`exclusiveWith`) wzajemnie się wyładowują. `IsEnabled` zwraca `true` tylko wtedy, gdy wnętrze jest włączone i dostępne na tym buildzie. Pomieszczenia, które gra zawsze ma na mapie, nie mają przełącznika (`switchable` ma wartość `false` w `GetInterior`): `SetEnabled(id, false)` zwraca `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Wybory widoczne tylko dla jednego gracza (na przykład dla właściciela mieszkania i gości, którym też dajesz ten widok). Wybory `nil` czyszczą widok. Widoki są usuwane, gdy gracz wychodzi.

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

`filter` jest opcjonalny: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Każdy element: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Salon gier (`casinoheist.arcade.main`): automat wróżki, który zasłania schody do piwnicy, zamknięty (`false`) lub otwarty (`true`, wartość fabryczna), taki sam dla wszystkich graczy i zapisywany jak zmiana z konsoli (`opts.persist = false`: do następnego restartu). Skrót dla `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Podłącz go do własnych zasad (właściciel salonu, praca, przedmiot...): DisDev IPL nigdy nie decyduje, kto może go otworzyć.

```lua
-- twój zasób, po stronie serwera: właściciel otwiera tajne przejście
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

Pełny wpis katalogu i jego stan: pola z `ListInteriors` plus `coords` (vector3), `entry` (vector4 lub nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` i `choices` (obowiązujące wybory).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Powody

| Powód | Znaczenie |
|---|---|
| `unknown_interior` | Id nie ma w katalogu. |
| `invalid_choice` | Wartość jest niedozwolona; `detail` to komunikat z możliwymi wartościami. Nic nie zostało zastosowane. |
| `needs_build` | Wnętrze wymaga nowszego buildu gry; `detail` to ten build. |
| `enhanced_only` | Wnętrze istnieje tylko w GTA V Enhanced. |
| `disabled` | Wnętrze jest w `Config.Disabled`. |
| `not_switchable` | Miejsce zawsze jest częścią mapy, nic by się nie zmieniło; `detail` to id miejsca, do którego należy, jeśli takie jest (pomieszczenie wyspy Cayo Perico). |
| `invalid_player` | `SetPlayerView` dostało gracza, który nie jest połączony. |
| `too_many_views` | Zbyt wiele widoków dla tego gracza. |
| `not_ready` | Zbyt wiele wywołań czeka, gdy disdev-ipl się uruchamia. |

### Event serwera

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Eksporty klienta

### Preview i EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Pokazuje wybory tylko temu graczowi, na chwilę (sklep z dekoracjami). Podgląd jest usuwany, gdy gracz opuści wnętrze, albo przez `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Wybory zastosowane dla tego gracza albo `nil, 'not_active'`, jeśli wnętrze nie jest załadowane.

### IsReady i OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` wywołuje `cb(interiorHandle)` raz, gdy wnętrze jest załadowane i ustawione (od razu, jeśli już jest). Użyj go do umieszczenia własnych obiektów.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

Id z katalogu zarządzanego wnętrza pod tymi współrzędnymi albo `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl i UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Dowolny IPL gry, ze sprawdzeniem buildu, gdy jego build jest znany. Lokalne dla tego gracza. Nazwy IPL są wymienione w [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors i GetInterior

Tak samo jak na serwerze, z dostępnością sprawdzaną względem gry tego gracza, plus `conflict` (w tym miejscu znaleziono własne MLO) oraz, w `GetInterior`, `ready`.

### Event klienta

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
