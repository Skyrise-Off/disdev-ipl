---
title: "GYIK"
icon: "book"
nav_order: 10
permalink: "/hu/faq.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# GYIK

## Működik ESX-szel, QBCore-ral vagy Qbox-szal?

Igen. A disdev-ipl nem hív meg semmilyen frameworköt és inventoryt. Bármelyik frameworkkel, vagy anélkül is ugyanúgy működik.

## Tesztelték játékban?

Részben. A menüt és több család helyeit ellenőriztük játékban, de nem minden helyet. A katalógus és a kód az offline teszteken is átmegy. Ha egy belső teret külön ellenőriztünk, az oldala mutatja a buildet.

## Megtarthatom a bob74_ipl-t?

Nem, csak egy IPL-betöltőt futtass: két betöltő ugyanazokért a belső terekért küzd. A disdev-ipl figyelmeztetést ír, ha a bob74_ipl (vagy más ismert IPL-erőforrás) el van indítva. Lásd az [Áttérés a bob74_ipl-ről](migrate-from-bob74.md) oldalt.

## A szerveremen egy egyedi MLO van ugyanazon a helyen, mint egy belső tér

Ha a katalógus ismeri a belső tér archetype-ját, minden kliens összehasonlítja az adott helyen talált belső térrel, és a különbözőt érintetlenül hagyja. Sok bejegyzésnél az archetype még nincs rögzítve (az oldaluk jelzi): ezeknél add az azonosítót a `Config.Disabled`-hez. Lásd a [Beállítás](configuration.md) oldalt.

## Hiányzik egy belső tér a szerveremről

Írd be a szerverkonzolba: `ipl info`: a kihagyott belső terek az okkal együtt szerepelnek. A leggyakoribb ok a játék build: emeld a `sv_enforceGameBuild` értékét a belső tér oldalán megadott minimális buildre.

## Tartalmaz a játékból fájlokat?

Nem. Minden IPL, belső tér és entity set név alapján töltődik be a játékos saját játékából. Az IPL- és entity set-nevek a játék adatai.

## Mibe kerül a kliensen?

Az erőforrást 0,00 ms-ra tervezték üresjáratban: az entity setek, árnyalatok és feliratok csak akkor érvényesülnek, amikor a játékos egy belső tér közelébe ér. Játékban még nem mérték.

## Megváltoztathatja egy játékos, amit mások látnak?

Nem. Csak a szerver írja a megosztott állapotot (működik `sv_stateBagStrictMode true` mellett), és a kliensektől nincs hálózati event. A játékos mindig megváltoztathatja, amit a saját játéka mutat, ez senki másra nincs hatással.

## Hogyan töltöm be a Cayo Periót vagy North Yanktont?

Állítsd be a `Config.Groups.cayoperico = true` vagy a `Config.Groups.northyankton = true` értéket a `config.lua`-ban. Mindkettő alapból ki van kapcsolva, mert a térképet egyetlen belső téren jóval túl változtatják meg.

## Hogyan vonom vissza a konzollal tett összes módosítást?

Írd be a szerverkonzolba: `ipl reset all`.

## Működik GTA V Enhanced-en?

Az erőforrás felismeri az Enhanced-et, és Legacyn kihagyja a csak Enhanced tartalmat. Az Enhanced csak a legújabb buildon fut, így ott a teljes katalógus elérhető. Enhanced-en még nem tesztelték.

## Használhatom fizetős scriptben?

Igen. Az MIT licenc megengedi; tartsd meg a licencközleményt. A scripted az exportok meghívása előtt ellenőrizheti: `GetResourceState('disdev-ipl') == 'started'`.

## Hol kapok segítséget?

A [DisDev Discordon](https://discord.gg/DrSNm7w7tP) (nyiss egy ticketet), vagy egy issue-val a [GitHubon](https://github.com/Skyrise-Off/disdev-ipl/issues).
