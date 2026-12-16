---
title: "Instalación"
nav_order: 2
permalink: "/es/installation.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Instalación

{: .warning }
Aún no probado en el juego. Estos pasos describen la versión 1.0.0, que todavía no se ha publicado.

## Requisitos

- Un servidor FiveM (FXServer). No hace falta ningún framework, base de datos ni otro recurso.
- Los interiores disponibles dependen de la build del juego de tu servidor, definida con `sv_enforceGameBuild` en `server.cfg`. La página de cada interior indica su build mínima; la build 3889 da el catálogo completo. Consulta los [comandos de servidor de FiveM](https://docs.fivem.net/docs/server-manual/server-commands/).

## Pasos

1. Descarga la última versión en [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Copia la carpeta `disdev-ipl` (la que contiene `fxmanifest.lua`) en tu carpeta `resources`.
3. Detén cualquier otro cargador de IPL: elimina o comenta `ensure bob74_ipl` (dos cargadores de IPL se pelean por los mismos interiores).
4. Añade esta línea a `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Inicia el servidor. La consola muestra una línea de resumen, por ejemplo:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   En una build inferior, la línea indica cuántos interiores necesitan una build más reciente, por ejemplo `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

No hay nada más que hacer: cada interior del mundo normal se carga con su estilo por defecto. Las cifras de arriba son ejemplos; las tuyas dependen de tu build.

## Comprobación

Escribe `ipl info` en la consola del servidor: versión, build del juego, número de interiores activos, interiores omitidos con el motivo y otros recursos de IPL en ejecución. Consulta [Comando de consola](console-command.md).

## Dar el comando a tu staff

La consola del servidor siempre puede usar `ipl`. Para que un grupo de jugadores lo use desde la consola F8, añade una regla ACE a `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Actualizar

Sustituye la carpeta `disdev-ipl` por la nueva y reinicia el recurso. Las opciones elegidas con el comando de consola o la API se guardan en el KVP del recurso y se conservan (consulta `Config.Persist` en [Configuración](configuration.md)).

## Desinstalar

Escribe `ipl reset all` en la consola del servidor para borrar las opciones guardadas y después quita `ensure disdev-ipl`.
