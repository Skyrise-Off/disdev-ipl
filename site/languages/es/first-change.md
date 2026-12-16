---
title: "Tu primer cambio"
icon: "target"
nav_order: 4
permalink: "/es/first-change.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Tu primer cambio

Ejemplo: cambiar el estilo de la discoteca, en el juego o en un archivo.

## 1. En el juego

Escribe `/ipl` en el juego, busca «Discoteca» y elige un estilo. El cambio se aplica al instante para todos los jugadores y se conserva tras un reinicio. La parte «Código» te da la línea de tu elección.

## 2. En config.lua

Abre `disdev-ipl/config.lua` y añade esta línea:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Aplicarlo

Reinicia el recurso con `restart disdev-ipl` en la consola del servidor. Un cambio hecho en el menú o con un comando prevalece sobre `config.lua` hasta que pulses «Restablecer».

{: .note }
A continuación: la página de cada lugar enumera todo lo que puedes cambiar, con una línea para copiar.
