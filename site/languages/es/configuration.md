---
title: "Configuración"
icon: "tool"
nav_order: 6
permalink: "/es/configuration.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Configuración

No hay nada que configurar: con el archivo `config.lua` tal como se entrega, cada interior del mundo normal se carga con su estilo por defecto. El archivo es corto y está comentado; cámbialo solo si quieres otra cosa.

## Opciones de config.lua

| Opción | Tipo | Por defecto | Qué hace |
|---|---|---|---|
| `Config.Groups.world` | booleano | `true` | Correcciones del mapa y lugares del juego base (hospital Pillbox, vestíbulo del FIB, Vanilla Unicorn...). |
| `Config.Groups.online` | booleano | `true` | Todos los interiores de GTA Online que tiene tu build del juego (oficinas, sedes de club, búnkeres, discotecas...). |
| `Config.Groups.northyankton` | booleano | `false` | North Yankton, lejos del mapa (para escenas). |
| `Config.Groups.cayoperico` | booleano | `false` | La isla de Cayo Perico (cambia el océano, el minimapa y los peds de alrededor). |
| `Config.Interiors` | tabla `id = choices` | `{}` | Estilo, tinte, variantes, opciones o cartel de un interior. Se comprueba al iniciar: un valor incorrecto muestra un mensaje claro y se mantiene el valor de fábrica. |
| `Config.Disabled` | lista de ids | `{}` | Interiores que nunca se tocan. Un MLO personalizado en el mismo lugar ya se detecta solo cuando el catálogo conoce el arquetipo. |
| `Config.Persist` | booleano | `true` | Conserva tras un reinicio las opciones elegidas con el comando de consola o la API (KVP del recurso, sin SQL). |
| `Config.Signage` | booleano | `true` | Muestra los nombres (organización, club) en las pantallas que el juego tiene para ellos. |

Cada interior pertenece a un grupo; su página en el [catálogo](interiors/index.md) indica el grupo.

## Ejemplo

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Sustituir un lugar por tu MLO: desactiva este lugar (su id en `Config.Disabled`). DisDev IPL carga lo que el juego carga en su estado normal, incluido el interior del hospital Pillbox.

## Opciones elegibles {#choices}

La misma tabla de opciones se usa en `Config.Interiors`, en el comando de consola y en la API. Todos los campos son opcionales; los nombres salen de la página del interior.

| Campo | Forma | Ejemplo |
|---|---|---|
| `style` | un valor de los estilos del interior | `style = 'rich'` |
| `tint` | número entero de 0 al máximo del tinte principal | `tint = 3` |
| `tints` | `{ group = number }` para interiores con varios grupos de tinte | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` para ninguna | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | texto de 32 caracteres como máximo, para interiores con cartel | `sign = 'My Company'` |

Una elección con un solo valor incorrecto se rechaza por completo: no se aplica nada y la consola muestra los valores posibles.

## Prioridad

De la más fuerte a la más débil: vista previa local (`Preview`) > vista de jugador (`SetPlayerView`) > estado global (API o consola, conservado tras un reinicio) > `Config.Interiors` > valor por defecto del catálogo.

Así, un estilo definido con la consola sigue siendo más fuerte que `config.lua` hasta que escribas `ipl reset <id>`.

## Herramienta de depuración

```cfg
setr disdev_ipl_debug true
```

Activa el comando `/ipldebug` para hacer pruebas (desactivado por defecto). Consulta [Herramienta de depuración](debug-tool.md). No hay ningún otro convar.
