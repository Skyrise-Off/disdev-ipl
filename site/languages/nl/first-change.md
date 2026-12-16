---
title: "Je eerste wijziging"
icon: "target"
nav_order: 4
permalink: "/nl/first-change.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Je eerste wijziging

Voorbeeld: de stijl van de nachtclub wijzigen, in het spel of in een bestand.

## 1. In het spel

Typ `/ipl` in het spel, zoek "Nachtclub" en kies een stijl. De wijziging geldt direct voor alle spelers en blijft na een herstart behouden. Het onderdeel "Code" geeft de regel van je keuze.

## 2. In het bestand config.lua

Open `disdev-ipl/config.lua` en voeg deze regel toe:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Toepassen

Herstart de resource met `restart disdev-ipl` in de serverconsole. Een wijziging via het menu of met een commando blijft sterker dan `config.lua` tot je op "Resetten" drukt.

{: .note }
Hierna: de pagina van elke plek toont alles wat je kunt wijzigen, met een regel om te kopiëren.
