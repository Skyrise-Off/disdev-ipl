---
title: "Az első módosításod"
icon: "target"
nav_order: 4
permalink: "/hu/first-change.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Az első módosításod

Példa: az éjszakai klub stílusának módosítása a játékban vagy egy fájlban.

## 1. A játékban

Írd be a játékban a `/ipl` parancsot, keresd meg az „Éjszakai klub” helyet, és válassz stílust. A módosítás azonnal érvényes minden játékosnak, és újraindítás után is megmarad. A „Kód” rész megadja a választásodhoz tartozó sort.

## 2. A config.lua fájlban

Nyisd meg a `disdev-ipl/config.lua` fájlt, és add hozzá ezt a sort:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Alkalmazás

Indítsd újra az erőforrást a szerverkonzolon a `restart disdev-ipl` paranccsal. A menüből vagy paranccsal végzett módosítás erősebb a `config.lua` fájlnál, amíg meg nem nyomod a „Visszaállítás” gombot.

{: .note }
Következő lépés: minden hely oldala felsorolja, mit módosíthatsz, egy másolható sorral.
