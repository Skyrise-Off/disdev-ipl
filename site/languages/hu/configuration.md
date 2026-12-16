---
title: "Beállítás"
icon: "tool"
nav_order: 4
permalink: "/hu/configuration.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Beállítás

Nincs mit beállítani: a `config.lua` fájllal, ahogy szállítjuk, a normál világ minden belső tere az alapstílusával töltődik be. A fájl rövid és kommentezett; csak akkor módosítsd, ha mást szeretnél.

## A config.lua opciói

| Opció | Típus | Alapérték | Mit csinál |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Térképjavítások és az alapjáték helyei (Pillbox hospital, FIB lobby, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | A játék buildjében meglévő összes GTA Online belső tér (irodák, klubházak, bunkerek, éjszakai klubok...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, messze a térképtől (jelenetekhez). |
| `Config.Groups.cayoperico` | boolean | `false` | A Cayo Perico sziget (megváltoztatja az óceánt, a minitérképet és a körülötte lévő pedeket). |
| `Config.Interiors` | table `id = choices` | `{}` | Egy belső tér stílusa, árnyalata, változatai, opciói vagy felirata. Induláskor ellenőrzött: a hibás érték egyértelmű üzenetet ír, és a gyári érték marad. |
| `Config.Disabled` | azonosítók listája | `{}` | Soha nem módosított belső terek. Az ugyanazon a helyen lévő egyedi MLO-t magától is felismeri, ha a katalógus ismeri az archetype-ot. |
| `Config.Persist` | boolean | `true` | A konzolparanccsal vagy az API-val tett választások megőrzése újraindítás után (az erőforrás KVP-je, SQL nélkül). |
| `Config.Signage` | boolean | `true` | A nevek (szervezet, klub) megjelenítése a játék erre szolgáló képernyőin. |

Minden belső tér egy csoporthoz tartozik; a [katalógusban](interiors/index.md) az oldala megadja a csoportot.

## Példa

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Egy helyszín cseréje a saját MLO-dra: kapcsold ki ezt a helyszínt (az azonosítóját a `Config.Disabled` listába). A DisDev IPL azt tölti be, amit a játék a normál állapotában, a Pillbox kórház belsejét is.

## Választások {#choices}

Ugyanezt a választástáblát használja a `Config.Interiors`, a konzolparancs és az API. Minden mező opcionális; a neveket a belső tér oldala adja.

| Mező | Forma | Példa |
|---|---|---|
| `style` | a belső tér egyik stílusának értéke | `style = 'rich'` |
| `tint` | egész szám 0-tól a fő árnyalat maximumáig | `tint = 3` |
| `tints` | `{ group = number }` több árnyalatcsoportos belső terekhez | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` ha nincs | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | legfeljebb 32 karakteres szöveg, felirattal rendelkező belső terekhez | `sign = 'My Company'` |

Az egyetlen hibás értéket tartalmazó választást teljes egészében elutasítja: semmi sem érvényesül, és a konzol felsorolja a lehetséges értékeket.

## Elsőbbség

A legerősebbtől a leggyengébbig: helyi előnézet (`Preview`) > játékosnézet (`SetPlayerView`) > globális állapot (API vagy konzol, újraindítás után is megmarad) > `Config.Interiors` > a katalógus alapértéke.

Tehát a konzollal beállított stílus erősebb a `config.lua`-nál, amíg be nem írod: `ipl reset <id>`.

## Hibakereső eszköz

```cfg
setr disdev_ipl_debug true
```

Bekapcsolja a `/ipldebug` parancsot teszteléshez (alapból kikapcsolva). Lásd a [Hibakereső eszköz](debug-tool.md) oldalt. Más convar nincs.
