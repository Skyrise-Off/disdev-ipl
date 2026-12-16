---
title: "Főoldal"
nav_order: 1
permalink: "/hu/"
cards_kinds:
  - title: "Alapjáték és történet"
    url: "/hu/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Térképjavítások, boltok, kórházak, a történetmód házai és North Yankton."
    badge: "62 belső tér"
  - title: "Lakások"
    url: "/hu/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Apartmanok, High Life lakások, penthouse-ok, cölöpházak és búvóhelyek."
    badge: "31 belső tér"
  - title: "Jachtok"
    url: "/hu/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "A GTA Online minden magánjachtja a stílusaival és felszereltségével."
    badge: "42 belső tér"
  - title: "Irodák és ügynökségek"
    url: "/hu/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "CEO-irodák, ügynökségek, raktárak és a Money Fronts frissítés helyei."
    badge: "26 belső tér"
  - title: "Bűnözői vállalkozások"
    url: "/hu/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Motorosklubok, garázsok, bunkerek, hangárok, műhelyek és laborok."
    badge: "51 belső tér"
  - title: "Rablások és bázisok"
    url: "/hu/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Rablástervező szobák, a Doomsday létesítmény, a kaszinó trezorja, Cayo Perico és a Kortz Center."
    badge: "48 belső tér"
  - title: "Klubok, aréna és kaszinó"
    url: "/hu/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Éjszakai klubok, az Arena War aréna és a Diamond Casino."
    badge: "10 belső tér"
cards:
  - title: "Telepítés"
    url: "/hu/installation.html"
    placeholder: "basics"
    text: "Két perc: egy mappa, egy sor a server.cfg-ben."
  - title: "Játékon belüli menü"
    url: "/hu/menu.html"
    placeholder: "tool"
    text: "Az /ipl menü: módosíts bármely helyet a játékban, képekkel."
  - title: "Fejlesztői API"
    url: "/hu/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Szerver- és kliensexportok, mindegyikhez egy Lua-példával."
  - title: "Hibakereső eszköz"
    url: "/hu/debug-tool.html"
    placeholder: "tutorial"
    text: "Helyek ellenőrzése a játékban: dump, belépési pont, teleportálás."
  - title: "Belső terek"
    url: "/hu/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Minden belső tér azonosítóval, koordinátákkal, stílusokkal és entity setekkel."
    badge: "270"
  - title: "Áttérés a bob74_ipl-ről"
    url: "/hu/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Melyik disdev-ipl azonosító váltja ki az egyes bob74_ipl objektumokat."
  - title: "Beállítás"
    url: "/hu/configuration.html"
    placeholder: "resource"
    text: "Választható: helycsoportok, stílusok és a békén hagyandó helyek."
  - title: "Konzolparancs"
    url: "/hu/console-command.html"
    placeholder: "library"
    text: "Módosíts bármely helyet a szerver konzoljáról."
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>A GTA V és a GTA Online minden belső tere és térképállapota egyetlen ingyenes FiveM erőforrásban. Add hozzá, és a normál világ minden belső tere letöltődik egy tiszta alapstílussal. Egy szerver-API bármelyik belső tér stílusát megváltoztatja, és minden játékos ugyanazt látja.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/hu/installation.html' | relative_url }}">Telepítés</a><a class="btn btn-outline" href="{{ '/hu/interiors/' | relative_url }}">Belső terek</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>belső tér</li><li><b>31</b>család</li><li><b>14</b>nyelv</li><li><b>MIT</b>licenc</li></ul>
</div>

{: .warning }
Játékban még nem tesztelve. Az 1.0.0 verzió még nem jelent meg: a katalógus és a kód átmegy az offline teszteken, a játékbeli ellenőrzés az első kiadás előtt történik.

- **270 belső tér** 31 családban, az alapjátéktól a The Kortz Center Heist-ig (játék build 3889).
- **Önálló**: működik ESX-szel, QBCore-ral, Qbox-szal, bármely más frameworkkel vagy anélkül. Nincs adatbázis, nincs függőség.
- **A szerver szinkronizálja**: a később csatlakozó játékosok ugyanazokat a stílusokat látják; játékosonkénti nézetek lakásscriptekhez.
- **Ingyenes és nyílt forráskódú** az MIT licenc alatt, fizetős scriptekben is használható.

## Böngészés a helyek fajtája szerint

Hétféle hely, az alapjátéktól a GTA Online legújabb frissítéséig. Nyisd meg valamelyiket a családjaiért, majd az egyes helyekért azonosítóval, stílusokkal és másolható kóddal.

{% include cards.html items=page.cards_kinds %}

## Dokumentáció

{% include cards.html items=page.cards %}

## Telepítés 2 perc alatt

Tedd a `disdev-ipl` mappát a `resources` mappádba, majd a `server.cfg`-be (miután eltávolítottad az `ensure bob74_ipl` sort vagy bármely más IPL-betöltőt):

```cfg
ensure disdev-ipl
```

Részletek: [Telepítés](installation.md).

## Miért a DisDev IPL a bob74_ipl helyett

A [bob74_ipl](https://github.com/Bob74/bob74_ipl) Bob74 munkája, a FiveM történelmi IPL-betöltője, és az a referencia, amelyet helyszínről helyszínre tanulmányoztunk. A DisDev IPL megtartja, amit csinál, és az alábbiakat adja hozzá. A számokat a katalógusunkban és a bob74_ipl 2.7.1 verziójában számoltuk (2026-12-15).

|  | bob74_ipl | DisDev IPL | Hogyan számoltunk |
|---|---:|---:|---|
| **Helyszínek** | 172 | **270** (+98) | A katalógusunk bejegyzései; a bob74_ipl esetén azok, amelyek forrásai egy bob74_ipl fájlt neveznek meg (nyitott pull requestek nélkül). |
| **Entity setek** | 870 | **1292** (+422) | A katalógusunk különböző entity set nevei; a bob74_ipl esetén azok, amelyek a Lua fájljaiban is szerepelnek. |
| **IPL nevek** | 369 | **629** (+260) | A katalógusunk különböző IPL nevei; a bob74_ipl esetén azok, amelyek a Lua fájljaiban is szerepelnek. |
| **Jachtok** | 2 | **44** (+42) | Helyszínek, amelyek azonosítójában szerepel a „yacht”; a bob74_ipl esetén azok, amelyeket betölt. |
| **A történet világállapotai** | 0 | **12** (+12) | <code>world.state.*</code> helyszínek (a történet küldetései által beállított térképállapotok); a bob74_ipl esetén azok, amelyeket betölt. |

### Amit a DisDev IPL hozzáad

- **Játékon belüli menü `/ipl`**: minden helyszín a játék képeivel (galéria), egy helyszíni panel a módosításhoz és a saját scriptbe másolható kód.
- **A szerver által mentett beállítások**: amit a menüben, a konzolban vagy az API-val választasz, újraindítás után is megmarad, fájlszerkesztés nélkül.
- **Több helyszín**: magánjachtok, Terrorbyte, Avenger, a Doomsday tengeralattjárója, silója és IAA-ja, a Cayo Perico-i birtok, az Arena War arénája és műhelye, a Diamond Casino-rablás hátsó részei, árkádgépek, a történet világállapotai.
- **Játékforrások minden helyszínhez**: minden bejegyzés megnevezi, honnan származnak az adatai (a játék fájljai és scriptjei), és automatikus ellenőrzések (katalógusformátum, helyszínek, offline tesztek) futnak minden változtatáskor.
- **Opciók csak a megfelelő stílusban**: egy opciót, amely a játékban csak néhány stílusban létezik, csak azokban kínálunk.
- **Teleport padlóra**: a mért belépési pont, egyébként a helyszín alatt talált padló.
- **Dokumentált exportok**: 9 szerver- és 10 kliensexport, egyetlen forma minden helyszínhez, mindegyik aláírással és példával a [Fejlesztői API](api.md) oldalon.
- **Hibakereső eszközök**: `/ipldebug` a `dump` (minden környező helyszín állapota), `entry` (belépési pont mérése), `find` (egy modell legközelebbi térképobjektuma) és `pictures` parancsokkal.
- **Dokumentációs oldal 14 nyelven**; a játékon belüli menü angolul és franciául.

### Átállás a bob74_ipl-ről 2 perc alatt

A `server.cfg` fájlban töröld az `ensure bob74_ipl` sort, és add hozzá az `ensure disdev-ipl` sort: a normál világ minden helyszíne az alapértelmezett stílusával töltődik be, más teendő nincs. A bob74_ipl objektumainak (`exports.bob74_ipl:GetXxxObject()`) nincs azonos nevű másolata: mindegyik egy katalógusazonosítónak felel meg, és a `SetStyle(id, choices)` váltja fel a stílushívásait. Az [átállási oldal](migrate-from-bob74.md) megadja minden objektum azonosítóját.

## Hivatkozások

- Forráskód és kiadások: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Segítség és hírek: [Discord](https://discord.gg/DrSNm7w7tP) (nyiss egy ticketet)
- Támogasd az ingyenes erőforrásokat: [Patreon](https://www.patreon.com/disdevoff)
- További GTA V adatok fejlesztőknek: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Megjegyzés

A DisDev IPL nincs kapcsolatban a Rockstar Games-szel vagy a Take-Two Interactive-val, és nem tőlük származik, nem általuk jóváhagyott, szponzorált vagy támogatott. A játék egyetlen fájlját sem tartalmazza: minden IPL, belső tér és entity set név alapján töltődik be a játékos saját játékából. A képeket ez az oldal soha nem tárolja; a hivatkozások a GTA Wikire mutatnak.

<p class="dd-note-small">A banner és a kártyák illusztrációit mesterséges intelligencia (ChatGPT) készítette: nem Rockstar-grafikák. A képek a GTA Wikiről vannak hivatkozva (a szövegei CC BY-SA 3.0 alatt állnak), és soha nem tároljuk őket ezen az oldalon. A Rockstar Games tulajdonában vannak.</p>
