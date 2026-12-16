---
title: "API pentru dezvoltatori"
icon: "code"
nav_order: 8
permalink: "/ro/api.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API pentru dezvoltatori

Toate export-urile se apelează cu `exports['disdev-ipl']:Name(...)`. Id-urile interioarelor, stilurile, variantele și opțiunile sunt pe pagina fiecărui interior din [catalog](interiors/index.md); tabelul de alegeri este descris în [Configurare](configuration.md#choices).

- **Export-urile de server** decid pentru toți jucătorii: sincronizate prin state bag-uri, păstrate după repornire (dacă nu este `persist = false`).
- **Export-urile de client** sunt locale unui singur jucător: previzualizare, stare de pregătire, orice IPL.
- **Ordinea de pornire nu contează**: un apel făcut înainte ca disdev-ipl să fie gata este păstrat și rulează imediat ce acesta este gata (returnează `true, 'queued'`).
- **Fiecare apel este verificat**: un apel invalid nu schimbă nimic și returnează `false` cu un motiv. Niciun client nu poate schimba starea partajată: nu există niciun network event dinspre clienți.

## Export-uri de server

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Setează alegerile pentru toți jucătorii. `choices` este îmbinat peste ce este deja setat. `opts.persist = false` păstrează modificarea doar până la următoarea repornire.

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

Returnează alegerile efective (toate câmpurile completate, valorile implicite îmbinate) sau `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Șterge alegerile setate prin API sau consolă pentru acest interior: revine la `config.lua`, apoi la valoarea implicită din catalog.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled și IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Încarcă (`true`) sau descarcă (`false`) un interior pentru toți jucătorii. Interioarele care împart același loc (`exclusiveWith`) se descarcă reciproc. `IsEnabled` este `true` doar dacă interiorul este activat și disponibil pe acest build. Încăperile pe care jocul le are mereu pe hartă nu au comutator (`switchable` este `false` în `GetInterior`): `SetEnabled(id, false)` răspunde `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Alegeri văzute doar de un jucător (de exemplu proprietarul unui apartament și invitații cărora le dai și tu vederea). Alegerile `nil` șterg vederea. Vederile sunt eliminate când jucătorul pleacă.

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

`filter` este opțional: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Fiecare element: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Sala de jocuri (`casinoheist.arcade.main`): aparatul ghicitoarei care ascunde scara spre subsol, închis (`false`) sau deschis (`true`, valoarea din fabrică), la fel pentru toți jucătorii și păstrat ca o schimbare din consolă (`opts.persist = false`: până la următoarea repornire). Scurtătură pentru `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Leagă-l de propriile reguli (proprietarul sălii, job, obiect...): DisDev IPL nu decide niciodată cine îl poate deschide.

```lua
-- resursa ta, pe server: proprietarul deschide pasajul secret
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

Intrarea completă din catalog și starea ei: câmpurile din `ListInteriors` plus `coords` (vector3), `entry` (vector4 sau nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` și `choices` (alegerile efective).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Motive

| Motiv | Semnificație |
|---|---|
| `unknown_interior` | Id-ul nu este în catalog. |
| `invalid_choice` | O valoare nu este permisă; `detail` este mesajul cu valorile posibile. Nu s-a aplicat nimic. |
| `needs_build` | Interiorul are nevoie de un build de joc mai nou; `detail` este acel build. |
| `enhanced_only` | Interiorul există doar pe GTA V Enhanced. |
| `disabled` | Interiorul este în `Config.Disabled`. |
| `not_switchable` | Locul face mereu parte din hartă, nimic nu s-ar schimba; `detail` este id-ul locului de care ține, dacă există (o încăpere de pe insula Cayo Perico). |
| `invalid_player` | `SetPlayerView` a primit un jucător care nu este conectat. |
| `too_many_views` | Prea multe vederi pentru acest jucător. |
| `not_ready` | Prea multe apeluri în așteptare cât timp pornește disdev-ipl. |

### Event de server

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Export-uri de client

### Preview și EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Arată alegerile doar acestui jucător, pentru scurt timp (un magazin de decorațiuni). Previzualizarea este eliminată când jucătorul iese din interior sau cu `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Alegerile aplicate pentru acest jucător sau `nil, 'not_active'` dacă interiorul nu este încărcat.

### IsReady și OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` apelează `cb(interiorHandle)` o singură dată, când interiorul este încărcat și setat (imediat dacă este deja). Folosește-l ca să îți pui propriile obiecte.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

Id-ul din catalog al interiorului gestionat de la aceste coordonate, sau `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl și UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Orice IPL al jocului, cu verificarea build-ului când acesta este cunoscut. Local pentru acest jucător. Numele IPL-urilor sunt listate pe [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors și GetInterior

La fel ca pe server, cu disponibilitatea verificată față de jocul acestui jucător, plus `conflict` (a fost găsit un MLO custom în acest loc) și, în `GetInterior`, `ready`.

### Event de client

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
