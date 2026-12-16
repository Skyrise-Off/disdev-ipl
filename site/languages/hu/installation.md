---
title: "Telepítés"
nav_order: 2
permalink: "/hu/installation.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Telepítés

{: .warning }
Játékban még nem tesztelve. A lépések az 1.0.0 verziót írják le, amely még nem jelent meg.

## Követelmények

- Egy FiveM szerver (FXServer). Nincs szükség frameworkre, adatbázisra vagy másik erőforrásra.
- Hogy mely belső tereket kapod, a szervered játék buildjétől függ, amelyet a `server.cfg`-ben a `sv_enforceGameBuild` állít be. Minden belsőtér-oldal megadja a minimális buildjét; a 3889-es build a teljes katalógust adja. Lásd a [FiveM szerverparancsokat](https://docs.fivem.net/docs/server-manual/server-commands/).

## Lépések

1. Töltsd le a legfrissebb kiadást a [GitHubról](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Másold a `disdev-ipl` mappát (amelyik a `fxmanifest.lua`-t tartalmazza) a `resources` mappádba.
3. Állíts le minden más IPL-betöltőt: töröld vagy kommentezd ki az `ensure bob74_ipl` sort (két IPL-betöltő ugyanazokért a belső terekért küzd).
4. Add hozzá ezt a sort a `server.cfg`-hez:

   ```cfg
   ensure disdev-ipl
   ```

5. Indítsd el a szervert. A konzol egy összegző sort ír, például:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Alacsonyabb buildnél a sor megmondja, hány belső térhez kell újabb build, például `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Más dolgod nincs: a normál világ minden belső tere az alapstílusával töltődik be. A fenti számok példák; a tieid a buildedtől függnek.

## Ellenőrzés

Írd be a szerverkonzolba: `ipl info`: verzió, játék build, az aktív belső terek száma, a kihagyott belső terek az okkal, és a futó többi IPL-erőforrás. Lásd a [Konzolparancs](console-command.md) oldalt.

## Add át a parancsot a csapatodnak

A szerverkonzol mindig használhatja az `ipl` parancsot. Hogy egy játékoscsoport is használhassa az F8 konzolból, adj hozzá egy ACE-szabályt a `server.cfg`-hez:

```cfg
add_ace group.admin command.ipl allow
```

## Frissítés

Cseréld le a `disdev-ipl` mappát az újra, és indítsd újra az erőforrást. A konzolparanccsal vagy az API-val tett választások az erőforrás KVP-jében tárolódnak, és megmaradnak (lásd a `Config.Persist` opciót a [Beállítás](configuration.md) oldalon).

## Eltávolítás

Írd be a szerverkonzolba: `ipl reset all`, hogy törlődjenek a tárolt választások, majd töröld az `ensure disdev-ipl` sort.
