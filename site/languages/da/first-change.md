---
title: "Din første ændring"
icon: "target"
nav_order: 4
permalink: "/da/first-change.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Din første ændring

Eksempel: ændr natklubbens stil, i spillet eller i en fil.

## 1. I spillet

Skriv `/ipl` i spillet, søg efter »Natklub«, og vælg en stil. Ændringen gælder med det samme for alle spillere og bevares efter en genstart. Delen »Kode« giver dig linjen for dit valg.

## 2. I config.lua

Åbn `disdev-ipl/config.lua`, og tilføj denne linje:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Anvend

Genstart ressourcen med `restart disdev-ipl` i serverkonsollen. En ændring lavet i menuen eller med en kommando er stærkere end `config.lua`, indtil du trykker på »Nulstil«.

{: .note }
Næste: siden for hvert sted viser alt, du kan ændre, med en linje til at kopiere.
