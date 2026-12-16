---
title: "API per sviluppatori"
icon: "code"
nav_order: 8
permalink: "/it/api.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API per sviluppatori

Tutti gli export si chiamano con `exports['disdev-ipl']:Name(...)`. Id degli interni, stili, varianti e opzioni sono nella pagina di ogni interno del [catalogo](interiors/index.md); la tabella delle scelte è descritta in [Configurazione](configuration.md#choices).

- **Gli export server** decidono per tutti i giocatori: sincronizzati dagli state bag, mantenuti dopo un riavvio (salvo `persist = false`).
- **Gli export client** sono locali a un giocatore: anteprima, stato pronto, qualsiasi IPL.
- **L'ordine di avvio non conta**: una chiamata fatta prima che disdev-ipl sia pronto viene conservata ed eseguita appena lo è (restituisce `true, 'queued'`).
- **Ogni chiamata viene controllata**: una chiamata non valida non cambia nulla e restituisce `false` con un motivo. Nessun client può modificare lo stato condiviso: non esiste nessun evento di rete dai client.

## Export server

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Imposta delle scelte per tutti i giocatori. `choices` viene unito a ciò che è già impostato. `opts.persist = false` mantiene la modifica solo fino al prossimo riavvio.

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

Restituisce le scelte effettive (tutti i campi compilati, predefiniti uniti), oppure `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Rimuove le scelte impostate dall'API o dalla console per questo interno: si torna a `config.lua`, poi al predefinito del catalogo.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled e IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Carica (`true`) o scarica (`false`) un interno per tutti i giocatori. Gli interni che condividono lo stesso luogo (`exclusiveWith`) si scaricano a vicenda. `IsEnabled` è `true` solo se l'interno è attivato e disponibile su questa build. Le stanze che il gioco ha sempre sulla mappa non hanno un interruttore (`switchable` è `false` in `GetInterior`): `SetEnabled(id, false)` risponde `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Scelte viste da un solo giocatore (per esempio il proprietario di un appartamento e gli ospiti a cui dai la stessa vista). Con `choices` a `nil` la vista viene cancellata. Le viste vengono rimosse quando il giocatore esce.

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

`filter` è facoltativo: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Ogni elemento: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Sala giochi (`casinoheist.arcade.main`): la macchina della chiromante che nasconde la scala per il seminterrato, chiusa (`false`) o aperta (`true`, il valore di fabbrica), uguale per tutti i giocatori e conservata come una modifica della console (`opts.persist = false`: fino al prossimo riavvio). Scorciatoia di `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Collegala alle tue regole (proprietario della sala, lavoro, oggetto...): DisDev IPL non decide mai chi può aprirla.

```lua
-- la tua risorsa, lato server: il proprietario apre il passaggio segreto
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

La voce completa del catalogo e il suo stato: i campi di `ListInteriors` più `coords` (vector3), `entry` (vector4 o nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` e `choices` (scelte effettive).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Motivi

| Motivo | Significato |
|---|---|
| `unknown_interior` | L'id non è nel catalogo. |
| `invalid_choice` | Un valore non è consentito; `detail` è il messaggio con i valori possibili. Non è stato applicato nulla. |
| `needs_build` | L'interno richiede una build del gioco più recente; `detail` è quella build. |
| `enhanced_only` | L'interno esiste solo su GTA V Enhanced. |
| `disabled` | L'interno è in `Config.Disabled`. |
| `not_switchable` | Il luogo fa sempre parte della mappa, non cambierebbe nulla; `detail` è l'id del luogo con cui viene, se esiste (una stanza dell'isola di Cayo Perico). |
| `invalid_player` | `SetPlayerView` ha ricevuto un giocatore non connesso. |
| `too_many_views` | Troppe viste per questo giocatore. |
| `not_ready` | Troppe chiamate in attesa mentre disdev-ipl si avvia. |

### Evento server

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Export client

### Preview e EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Mostra delle scelte solo a questo giocatore, per un momento (un negozio di decorazioni). L'anteprima viene rimossa quando il giocatore lascia l'interno, o con `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Le scelte applicate per questo giocatore, oppure `nil, 'not_active'` se l'interno non è caricato.

### IsReady e OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` chiama `cb(interiorHandle)` una sola volta, quando l'interno è caricato e impostato (subito se lo è già). Usalo per posizionare i tuoi oggetti.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

L'id del catalogo dell'interno gestito a queste coordinate, oppure `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl e UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Qualsiasi IPL del gioco, con un controllo della build quando è nota. Locale a questo giocatore. I nomi degli IPL sono elencati su [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors e GetInterior

Come sul server, con la disponibilità controllata sul gioco di questo giocatore, più `conflict` (in questo luogo è stato trovato un MLO personalizzato) e, in `GetInterior`, `ready`.

### Evento client

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
