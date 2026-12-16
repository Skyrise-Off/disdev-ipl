---
title: "Játékon belüli menü"
nav_order: 3
permalink: "/hu/menu.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Játékon belüli menü `/ipl`

{: .warning }
A menüt és több család helyeit ellenőriztük játékban, de nem mind a 270 helyet.

Írd be a játékban, hogy `/ipl`, és megnyílik a menü. Felsorolja a katalógus minden helyét a játék képeivel, és lehetővé teszi a módosításukat. Amit kiválasztasz, az minden játékosra érvényes, és újraindítás után is megmarad (`Config.Persist`). A menü angolul és franciául van meg, és a játék nyelvét követi.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>A menü böngészős teszt-megjelenítésben: a játék képei csak a játékban léteznek, itt helyőrzők.</figcaption></figure>

{: .note }
Ki használhatja: az `command.ipl` ACE-vel rendelkező játékosok, ugyanazzal, amely az F8 konzolban a [konzolparancsot](console-command.md) is megnyitja.

## Mit tehetsz

- **Hely keresése**: válassz egy családot a bal oldalon, vagy írj a keresőmezőbe. A „Modified” szűrő azokat a helyeket listázza, amelyek eltérnek a `config.lua` beállításuktól.
- **Látni választás előtt**: minden stílus, változat és opció a játék weboldalának egy képét mutatja, ha a játéknak van ilyen.
- **Módosítás**: kapcsolj be vagy ki egy helyet, válassz stílust, árnyalatot, változatot vagy opciót, vagy írd be a táblán látható nevet. A módosítás azonnal érvényes minden játékosra.
- **Néhány helynél nincs kapcsoló**: ezek a helyiségek a játékban mindig a térképen vannak, ezért a menü csak a beállításaikat mutatja. Ha egy helyiség a hely kikapcsolása után is megmarad, vagy egy másik hely betöltve tartja egy részét, a menü ezt jelzi.
- **Visszavonás**: „Undo” módosítás után, „Reset” egy helyhez, „Reset all” az összes helyhez.
- **Szerkesztés a helyszínen**: ha egy helyen állsz, az „Edit on the spot” kis panelt nyit a képernyő szélén. Sétálhatsz tovább; az F3 billentyű (a FiveM billentyűbeállításaiban módosítható) vált az egér és a játék között.
- **Kód másolása**: a „Code” rész a választásaidat `config.lua` sorokként, szerverszkriptként vagy kliensszkript natívokként írja ki, beilleszthető formában.
- **Odamenni**: elteleportálja a helyre, csak azoknak az adminoknak, akik használhatják a [hibakereső eszközt](debug-tool.md).
