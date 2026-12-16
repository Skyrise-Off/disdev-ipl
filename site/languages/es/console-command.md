---
title: "Comando de consola"
icon: "list-details"
nav_order: 7
permalink: "/es/console-command.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Comando de consola `ipl`

Un comando de servidor cambia cualquier interior para todos los jugadores. Los cambios se conservan tras un reinicio (`Config.Persist`). Cada comando comprueba sus valores y responde en una línea: el éxito, o el error con los valores posibles.

Quién puede usarlo: la consola del servidor siempre; los jugadores solo con el ACE `command.ipl` (reciben la respuesta en su consola F8):

```cfg
add_ace group.admin command.ipl allow
```

## Comandos

| Comando | Qué hace |
|---|---|
| `ipl info` | Versión, build del juego, Legacy o Enhanced, número de interiores activos, interiores omitidos con el motivo, otros recursos de IPL en ejecución, errores del catálogo. |
| `ipl list [family]` | Cada id de interior con su estado (`on`, `off` o el motivo por el que se omite) y su estilo actual. |
| `ipl style <id> <style>` | Define el estilo. |
| `ipl tint <id> <n>` | Define el tinte principal. |
| `ipl tint <id> <group> <n>` | Define un grupo de tinte. |
| `ipl variant <id> <group> <value>` | Define una variante; `none` para ningún valor. |
| `ipl option <id> <option> on` | Activa una opción (`off` para desactivarla). |
| `ipl enable <id>` / `ipl disable <id>` | Carga o descarga un interior. |
| `ipl reset <id>` | Devuelve un interior a su valor por defecto (`config.lua` y luego el catálogo). |
| `ipl reset all` | Elimina todos los cambios hechos con la consola o la API. |

Los ids, estilos, grupos y opciones están en la página de cada interior del [catálogo](interiors/index.md).

## Ejemplos

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Respuestas

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Si escribes `ipl` solo, o un comando al que le falta un valor, se muestra la línea de uso.
