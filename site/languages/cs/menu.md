---
title: "Menu ve hře"
nav_order: 3
permalink: "/cs/menu.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menu ve hře `/ipl`

{: .warning }
Menu a místa z několika rodin byly ověřeny ve hře, ne všech 270.

Napiš ve hře `/ipl` a otevře se menu. Vypíše každé místo katalogu s obrázky ze hry a umožní ti ho změnit. Co zvolíš, platí pro všechny hráče a zůstane i po restartu (`Config.Persist`). Menu je v angličtině a francouzštině a řídí se jazykem hry.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Menu v testovacím vykreslení v prohlížeči: obrázky ze hry existují jen ve hře, tady jsou zástupné.</figcaption></figure>

{: .note }
Kdo ho může používat: hráči s ACE `command.ipl`, stejným, který dává přístup k [příkazu konzole](console-command.md) v konzoli F8.

## Co můžeš dělat

- **Najít místo**: vlevo vyber rodinu nebo piš do vyhledávacího pole. Filtr „Modified“ vypíše místa, která se liší od nastavení v `config.lua`.
- **Vidět před výběrem**: každý styl, varianta a volba ukáže obrázek z webu hry, pokud ho hra má.
- **Změnit**: zapni nebo vypni místo, vyber styl, odstín, variantu nebo volbu, případně napiš jméno zobrazené na cedulích. Změna platí hned pro všechny hráče.
- **Některá místa nemají přepínač**: hra má tyto místnosti na mapě vždy, menu proto ukazuje jen jejich možnosti. Když místnost po vypnutí svého místa zůstane, nebo když jiné místo drží její část načtenou, menu to řekne.
- **Vrátit zpět**: „Undo“ po změně, „Reset“ pro jedno místo, „Reset all“ pro všechna místa.
- **Upravit na místě**: když stojíš v místě, „Edit on the spot“ otevře malý panel na kraji obrazovky. Dál chodíš; klávesa F3 (změnitelná v nastavení kláves FiveM) přepíná mezi myší a hrou.
- **Zkopírovat kód**: část „Code“ zapíše tvé volby jako řádky pro `config.lua`, jako serverový skript nebo jako natives pro klientský skript, připravené k vložení.
- **Jít tam**: přenese tě na místo, jen pro adminy, kteří mohou používat [ladicí nástroj](debug-tool.md).
