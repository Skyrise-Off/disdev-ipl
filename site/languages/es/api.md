---
title: "API para desarrolladores"
icon: "code"
nav_order: 8
permalink: "/es/api.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API para desarrolladores

Todos los exports se llaman con `exports['disdev-ipl']:Name(...)`. Los ids de interior, estilos, variantes y opciones están en la página de cada interior del [catálogo](interiors/index.md); la tabla de opciones elegibles se describe en [Configuración](configuration.md#choices).

- **Los exports de servidor** deciden para todos los jugadores: se sincronizan con state bags y se conservan tras un reinicio (salvo con `persist = false`).
- **Los exports de cliente** son locales a un jugador: vista previa, estado de preparación, cualquier IPL.
- **El orden de inicio no importa**: una llamada hecha antes de que disdev-ipl esté listo se guarda y se ejecuta en cuanto lo está (devuelve `true, 'queued'`).
- **Cada llamada se comprueba**: una llamada no válida no cambia nada y devuelve `false` con un motivo. Ningún cliente puede cambiar el estado compartido: los clientes no tienen ningún evento de red.

## Exports de servidor

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Define opciones para todos los jugadores. `choices` se combina con lo que ya está definido. `opts.persist = false` mantiene el cambio solo hasta el próximo reinicio.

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

Devuelve las opciones efectivas (todos los campos rellenados, con los valores por defecto combinados), o `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Elimina las opciones definidas por la API o la consola para este interior: vuelve a `config.lua` y después al valor por defecto del catálogo.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled y IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Carga (`true`) o descarga (`false`) un interior para todos los jugadores. Los interiores que comparten el mismo lugar (`exclusiveWith`) se descargan entre sí. `IsEnabled` es `true` solo si el interior está activado y disponible en esta build. Las salas que el juego siempre tiene en el mapa no tienen interruptor (`switchable` es `false` en `GetInterior`): `SetEnabled(id, false)` responde `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Opciones que ve un solo jugador (por ejemplo, el dueño de un apartamento y los invitados a los que también das la vista). Si `choices` es `nil`, se borra la vista. Las vistas se eliminan cuando el jugador se va.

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

`filter` es opcional: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Cada elemento: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Arcade (`casinoheist.arcade.main`): la máquina de la adivina que oculta la escalera al sótano, cerrada (`false`) o abierta (`true`, el valor de fábrica), igual para todos los jugadores y conservada como un cambio de la consola (`opts.persist = false`: hasta el próximo reinicio). Atajo de `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Conéctalo a tus propias reglas (dueño del arcade, trabajo, objeto...): DisDev IPL nunca decide quién puede abrirlo.

```lua
-- tu recurso, lado servidor: el dueño abre el pasadizo secreto
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

La entrada completa del catálogo y su estado: los campos de `ListInteriors` más `coords` (vector3), `entry` (vector4 o nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` y `choices` (opciones efectivas).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Motivos

| Motivo | Significado |
|---|---|
| `unknown_interior` | El id no está en el catálogo. |
| `invalid_choice` | Un valor no está permitido; `detail` es el mensaje con los valores posibles. No se aplicó nada. |
| `needs_build` | El interior necesita una build del juego más reciente; `detail` es esa build. |
| `enhanced_only` | El interior solo existe en GTA V Enhanced. |
| `disabled` | El interior está en `Config.Disabled`. |
| `not_switchable` | El lugar siempre forma parte del mapa, nada cambiaría; `detail` es el id del lugar con el que viene, si lo hay (una sala de la isla de Cayo Perico). |
| `invalid_player` | `SetPlayerView` recibió un jugador que no está conectado. |
| `too_many_views` | Demasiadas vistas para este jugador. |
| `not_ready` | Demasiadas llamadas en espera mientras disdev-ipl se inicia. |

### Evento de servidor

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Exports de cliente

### Preview y EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Muestra opciones solo a este jugador, durante un momento (una tienda de decoración). La vista previa se elimina cuando el jugador sale del interior, o con `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Las opciones aplicadas para este jugador, o `nil, 'not_active'` si el interior no está cargado.

### IsReady y OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` llama a `cb(interiorHandle)` una sola vez, cuando el interior está cargado y configurado (de inmediato si ya lo está). Úsalo para colocar tus propios objetos.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

El id de catálogo del interior gestionado en esas coordenadas, o `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl y UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Cualquier IPL del juego, con comprobación de build cuando se conoce su build. Local a este jugador. Los nombres de IPL están en [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors y GetInterior

Igual que en el servidor, con la disponibilidad comprobada contra el juego de este jugador, más `conflict` (se encontró un MLO personalizado en este lugar) y, en `GetInterior`, `ready`.

### Evento de cliente

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
