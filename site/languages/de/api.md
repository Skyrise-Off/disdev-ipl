---
title: "Entwickler-API"
icon: "code"
nav_order: 8
permalink: "/de/api.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Entwickler-API

Alle Exports werden mit `exports['disdev-ipl']:Name(...)` aufgerufen. Interior-IDs, Stile, Varianten und Optionen stehen auf jeder Interior-Seite des [Katalogs](interiors/index.md); die Tabelle der Auswahlen ist in [Konfiguration](configuration.md#choices) beschrieben.

- **Server-Exports** entscheiden für alle Spieler: per State Bags synchronisiert, nach einem Neustart erhalten (außer bei `persist = false`).
- **Client-Exports** gelten lokal für einen Spieler: Vorschau, Bereitschaft, beliebiges IPL.
- **Die Startreihenfolge ist egal**: Ein Aufruf vor der Bereitschaft von disdev-ipl wird gemerkt und ausgeführt, sobald es bereit ist (er gibt `true, 'queued'` zurück).
- **Jeder Aufruf wird geprüft**: Ein ungültiger Aufruf ändert nichts und gibt `false` mit einem Grund zurück. Kein Client kann den geteilten Zustand ändern: Es gibt kein Netzwerk-Event von den Clients.

## Server-Exports

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Setzt Auswahlen für alle Spieler. `choices` wird über das bereits Gesetzte gemischt. `opts.persist = false` behält die Änderung nur bis zum nächsten Neustart.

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

Gibt die wirksamen Auswahlen zurück (jedes Feld gefüllt, Standards eingemischt) oder `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Entfernt die per API oder Konsole gesetzten Auswahlen für dieses Interior: zurück zu `config.lua`, dann zum Standard des Katalogs.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled und IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Lädt (`true`) oder entlädt (`false`) ein Interior für alle Spieler. Interiors am selben Ort (`exclusiveWith`) entladen sich gegenseitig. `IsEnabled` ist nur `true`, wenn das Interior aktiviert und in diesem Build verfügbar ist. Räume, die das Spiel immer auf der Karte hat, haben keinen Schalter (`switchable` ist in `GetInterior` `false`): `SetEnabled(id, false)` antwortet `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Auswahlen, die nur ein Spieler sieht (zum Beispiel der Besitzer eines Apartments und die Gäste, denen du die Ansicht ebenfalls gibst). `nil` als `choices` löscht die Ansicht. Ansichten werden entfernt, wenn der Spieler geht.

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

`filter` ist optional: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Jeder Eintrag: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Arcade (`casinoheist.arcade.main`): der Wahrsagerautomat, der die Treppe zum Keller verdeckt, geschlossen (`false`) oder offen (`true`, der Werkswert), für alle Spieler gleich und wie eine Konsolenänderung gespeichert (`opts.persist = false`: bis zum nächsten Neustart). Kurzform von `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Verbinde es mit deinen eigenen Regeln (Besitzer der Arcade, Job, Item...): DisDev IPL entscheidet nie, wer ihn öffnen darf.

```lua
-- deine Ressource, serverseitig: der Besitzer öffnet den Geheimgang
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

Der vollständige Katalogeintrag und sein Zustand: die Felder von `ListInteriors` plus `coords` (vector3), `entry` (vector4 oder nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` und `choices` (wirksame Auswahlen).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Reasons

| Reason | Bedeutung |
|---|---|
| `unknown_interior` | Die ID steht nicht im Katalog. |
| `invalid_choice` | Ein Wert ist nicht erlaubt; `detail` ist die Meldung mit den möglichen Werten. Nichts wurde angewendet. |
| `needs_build` | Das Interior braucht einen neueren Spiel-Build; `detail` ist dieser Build. |
| `enhanced_only` | Das Interior gibt es nur in GTA V Enhanced. |
| `disabled` | Das Interior steht in `Config.Disabled`. |
| `not_switchable` | Der Ort gehört immer zur Karte, es würde sich nichts ändern; `detail` ist die ID des Ortes, zu dem er gehört, falls vorhanden (ein Raum der Insel Cayo Perico). |
| `invalid_player` | `SetPlayerView` bekam einen Spieler, der nicht verbunden ist. |
| `too_many_views` | Zu viele Ansichten für diesen Spieler. |
| `not_ready` | Zu viele wartende Aufrufe, während disdev-ipl startet. |

### Server-Event

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Client-Exports

### Preview und EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Zeigt Auswahlen nur diesem Spieler, für einen Moment (ein Einrichtungsladen). Die Vorschau wird entfernt, wenn der Spieler das Interior verlässt, oder mit `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Die für diesen Spieler angewendeten Auswahlen oder `nil, 'not_active'`, wenn das Interior nicht geladen ist.

### IsReady und OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` ruft `cb(interiorHandle)` einmal auf, wenn das Interior geladen und eingestellt ist (sofort, wenn es das schon ist). Nutze es, um eigene Objekte zu platzieren.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

Die Katalog-ID des verwalteten Interiors an diesen Koordinaten oder `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl und UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Jedes IPL des Spiels, mit Build-Prüfung, wenn sein Build bekannt ist. Lokal für diesen Spieler. Die IPL-Namen sind auf [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/) aufgelistet.

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors und GetInterior

Dasselbe wie auf dem Server, mit Verfügbarkeitsprüfung gegen das Spiel dieses Spielers, plus `conflict` (an diesem Ort wurde ein eigenes MLO gefunden) und, in `GetInterior`, `ready`.

### Client-Event

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
