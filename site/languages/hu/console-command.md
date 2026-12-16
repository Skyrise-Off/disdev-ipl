---
title: "Konzolparancs"
icon: "list-details"
nav_order: 5
permalink: "/hu/console-command.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konzolparancs `ipl`

Egy szerverparancs bármelyik belső teret megváltoztatja minden játékosnak. A módosítások újraindítás után is megmaradnak (`Config.Persist`). Minden parancs ellenőrzi az értékeit, és egy sorral válaszol: siker, vagy a hiba a lehetséges értékekkel.

Ki használhatja: a szerverkonzol mindig; a játékosok csak az `command.ipl` ACE-vel (a választ az F8 konzoljukban kapják):

```cfg
add_ace group.admin command.ipl allow
```

## Parancsok

| Parancs | Mit csinál |
|---|---|
| `ipl info` | Verzió, játék build, Legacy vagy Enhanced, az aktív belső terek száma, a kihagyott belső terek az okkal, a futó többi IPL-erőforrás, katalógushibák. |
| `ipl list [family]` | Minden belső tér azonosítója az állapotával (`on`, `off` vagy a kihagyás oka) és a jelenlegi stílusával. |
| `ipl style <id> <style>` | Beállítja a stílust. |
| `ipl tint <id> <n>` | Beállítja a fő árnyalatot. |
| `ipl tint <id> <group> <n>` | Beállít egy árnyalatcsoportot. |
| `ipl variant <id> <group> <value>` | Beállít egy változatot; `none` ha nincs érték. |
| `ipl option <id> <option> on` | Bekapcsol egy opciót (`off` a kikapcsoláshoz). |
| `ipl enable <id>` / `ipl disable <id>` | Betölt vagy eltávolít egy belső teret. |
| `ipl reset <id>` | Visszaállít egy belső teret az alapértékére (`config.lua`, majd a katalógus). |
| `ipl reset all` | Töröl minden, a konzollal vagy az API-val tett módosítást. |

Az azonosítók, stílusok, csoportok és opciók a [katalógus](interiors/index.md) minden belsőtér-oldalán megtalálhatók.

## Példák

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Válaszok

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Ha csak az `ipl` parancsot írod be, vagy egy parancsot hiányzó értékkel, kiírja a használati sort.
