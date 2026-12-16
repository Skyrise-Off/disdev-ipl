---
title: "Herramienta de depuración"
icon: "target"
nav_order: 7
permalink: "/es/debug-tool.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Herramienta de depuración

Una pequeña herramienta en el juego para comprobar interiores: en qué interior estás, qué entity sets están activos y un teletransporte de un interior del catálogo al siguiente. Está desactivada por defecto y no cuesta nada mientras lo está: el comando solo responde que está desactivada y no se ejecuta ningún hilo.

## Activarla

En `server.cfg`, o en la consola del servidor (`setr` envía el valor a los jugadores):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Desactívala de nuevo con `setr disdev_ipl_debug false`. Mantenla desactivada en un servidor en producción: cualquier jugador podría usar el teletransporte.

## Comandos

| Comando | Qué hace |
|---|---|
| `/ipldebug` | Muestra u oculta el panel. |
| `/ipldebug next` | Te teletransporta al siguiente interior del catálogo disponible en tu build. |
| `/ipldebug prev` | Te teletransporta al anterior. |
| `/ipldebug tp <id>` | Te teletransporta a un interior, por ejemplo `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Muestra la línea `entry` del lugar en el que estás, con tu posición y orientación, para registrar su punto de entrada. |
| `/ipldebug find <model> [radius]` | Muestra en la consola F8 las etiquetas `hideModel:` y `object:` del objeto del mapa más cercano de ese modelo (radio de 30 m por defecto, 200 m como máximo). Solo objetos (puertas, props), no edificios fijos. |
| `/ipldebug dump` | Envía a la consola del servidor el estado de cada lugar a tu alrededor tal como lo ve el juego: interiores, entity sets, IPL, timecycles, objetos. |
| `/ipldebug pictures [family]` | Comprueba cada imagen del menú y luego abre un visor. Escrito de nuevo: lo cierra. |

El teletransporte lleva al punto de entrada medido del lugar; si no, a un punto candidato de los archivos del juego cuando hay suelo debajo; si no, a un suelo encontrado en sus coordenadas.

## El panel

- build del juego y plataforma (Legacy o Enhanced);
- `outside` con tu posición, o el handle del interior y el hash de su nombre;
- el id y el nombre del catálogo, o `not in the catalogue`;
- el arquetipo esperado, con `DIFFERENT (custom MLO?)` cuando el interior encontrado aquí no es el del juego;
- los entity sets de este interior que están activos ahora;
- el estilo y el tinte actuales, y si el interior está listo.

## Informar de un problema

¿Has encontrado un agujero en el suelo, un interior vacío u oscuro, o un estilo por defecto incorrecto? Abre un issue en [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) con el id, tu build del juego y lo que muestra el panel.
