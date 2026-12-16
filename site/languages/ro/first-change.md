---
title: "Prima ta modificare"
icon: "target"
nav_order: 4
permalink: "/ro/first-change.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Prima ta modificare

Exemplu: schimbarea stilului clubului de noapte, în joc sau într-un fișier.

## 1. În joc

Scrie `/ipl` în joc, caută „Club de noapte” și alege un stil. Schimbarea se aplică imediat pentru toți jucătorii și rămâne după o repornire. Partea „Cod” îți dă linia alegerii tale.

## 2. În config.lua

Deschide `disdev-ipl/config.lua` și adaugă această linie:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Aplică

Repornește resursa cu `restart disdev-ipl` în consola serverului. O schimbare făcută din meniu sau cu o comandă rămâne mai puternică decât `config.lua` până apeși „Resetare”.

{: .note }
Mai departe: pagina fiecărui loc listează tot ce poți schimba, cu o linie de copiat.
