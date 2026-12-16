---
title: "Úvod"
nav_order: 1
permalink: "/cs/"
cards_kinds:
  - title: "Základní hra a příběh"
    url: "/cs/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Opravy mapy, obchody, nemocnice, domy příběhového režimu a North Yankton."
    badge: "62 interiérů"
  - title: "Bydlení"
    url: "/cs/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Byty, byty High Life, penthousy, domy na kůlech a úkryty."
    badge: "31 interiérů"
  - title: "Jachty"
    url: "/cs/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Každá soukromá jachta z GTA Online s jejími styly a vybavením."
    badge: "42 interiérů"
  - title: "Kanceláře a agentury"
    url: "/cs/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "Kanceláře CEO, agentury, sklady a místa z aktualizace Money Fronts."
    badge: "26 interiérů"
  - title: "Zločinecké podniky"
    url: "/cs/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Kluby motorkářů, garáže, bunkry, hangáry, dílny a laboratoře."
    badge: "51 interiérů"
  - title: "Loupeže a základny"
    url: "/cs/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Plánovací místnosti loupeží, zařízení Doomsday, trezor kasina, Cayo Perico a Kortz Center."
    badge: "48 interiérů"
  - title: "Kluby, aréna a kasino"
    url: "/cs/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Noční kluby, aréna z Arena War a Diamond Casino."
    badge: "10 interiérů"
cards:
  - title: "Instalace"
    url: "/cs/installation.html"
    placeholder: "basics"
    text: "Dvě minuty: jedna složka, jeden řádek v server.cfg."
  - title: "Menu ve hře"
    url: "/cs/menu.html"
    placeholder: "tool"
    text: "Menu /ipl: měň libovolné místo ve hře, s obrázky."
  - title: "API pro vývojáře"
    url: "/cs/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Exporty serveru a klienta, ke každému příklad v Lua."
  - title: "Ladicí nástroj"
    url: "/cs/debug-tool.html"
    placeholder: "tutorial"
    text: "Kontrola míst ve hře: výpis, vstupní bod, teleport."
  - title: "Interiéry"
    url: "/cs/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Každý interiér s id, souřadnicemi, styly a entity sety."
    badge: "270"
  - title: "Přechod z bob74_ipl"
    url: "/cs/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Které id z disdev-ipl nahrazuje každý objekt z bob74_ipl."
  - title: "Konfigurace"
    url: "/cs/configuration.html"
    placeholder: "resource"
    text: "Volitelné: skupiny míst, styly a místa, kterých se nedotknout."
  - title: "Příkaz konzole"
    url: "/cs/console-command.html"
    placeholder: "library"
    text: "Měň libovolné místo z konzole serveru."
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Každý interiér a každý stav mapy z GTA V a GTA Online v jednom bezplatném resourcu pro FiveM. Přidej ho a každý interiér běžného světa se načte s čistým výchozím stylem. Jedno API serveru změní styl libovolného interiéru a každý hráč vidí totéž.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/cs/installation.html' | relative_url }}">Instalace</a><a class="btn btn-outline" href="{{ '/cs/interiors/' | relative_url }}">Interiéry</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interiérů</li><li><b>31</b>rodin</li><li><b>14</b>jazyků</li><li><b>MIT</b>licence</li></ul>
</div>

{: .warning }
Ještě netestováno ve hře. Verze 1.0.0 není vydána: katalog a kód projdou offline testy, kontrola ve hře přijde před prvním vydáním.

- **270 interiérů** v 31 rodinách, od základní hry po The Kortz Center Heist (build hry 3889).
- **Samostatný**: funguje s ESX, QBCore, Qbox, jiným frameworkem i bez něj. Bez databáze, bez závislostí.
- **Synchronizovaný serverem**: hráči, kteří se připojí později, vidí stejné styly; pohledy pro jednotlivé hráče pro skripty bydlení.
- **Zdarma a open source** pod licencí MIT, použitelný i v placených skriptech.

## Procházet podle druhu místa

Sedm druhů míst, od základní hry po nejnovější aktualizaci GTA Online. Otevři jeden a uvidíš jeho rodiny, pak každé místo s id, styly a kódem ke zkopírování.

{% include cards.html items=page.cards_kinds %}

## Dokumentace

{% include cards.html items=page.cards %}

## Instalace za 2 minuty

Dej složku `disdev-ipl` do složky `resources`, potom v `server.cfg` (po odstranění `ensure bob74_ipl` nebo jiného loaderu IPL):

```cfg
ensure disdev-ipl
```

Podrobnosti: [Instalace](installation.md).

## Proč DisDev IPL místo bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) od Bob74 je historický loader IPL pro FiveM a reference, kterou jsme prostudovali místo po místě. DisDev IPL zachovává to, co dělá, a přidává následující. Čísla spočítaná v našem katalogu a v bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Jak jsme počítali |
|---|---:|---:|---|
| **Místa** | 172 | **270** (+98) | Položky našeho katalogu; u bob74_ipl ty, jejichž zdroje uvádějí soubor bob74_ipl (otevřené pull requesty nepočítány). |
| **Entity sety** | 870 | **1292** (+422) | Různé názvy entity setů našeho katalogu; u bob74_ipl ty, které jsou zapsané i v jeho souborech Lua. |
| **Názvy IPL** | 369 | **629** (+260) | Různé názvy IPL našeho katalogu; u bob74_ipl ty, které jsou zapsané i v jeho souborech Lua. |
| **Jachty** | 2 | **44** (+42) | Místa se slovem „yacht“ v id; u bob74_ipl ta, která načítá. |
| **Stavy světa z příběhu** | 0 | **12** (+12) | Místa <code>world.state.*</code> (stavy mapy nastavené příběhovými misemi); u bob74_ipl ta, která načítá. |

### Co DisDev IPL přidává

- **Menu ve hře `/ipl`**: každé místo s obrázky ze hry (galerie), panel na místě pro úpravy a kód ke zkopírování do vlastního skriptu.
- **Nastavení ukládá server**: co zvolíš v menu, konzoli nebo API, zůstane i po restartu, bez úpravy souborů.
- **Více míst**: soukromé jachty, Terrorbyte, Avenger, ponorka, silo a IAA z Doomsday, sídlo na Cayo Perico, aréna a dílna Arena War, zázemí loupeže v Diamond Casinu, automaty v herně, stavy světa z příběhu.
- **Zdroje ze hry u každého místa**: každá položka uvádí, odkud jsou její data (soubory a skripty hry), a automatické kontroly (formát katalogu, místa, offline testy) běží při každé změně.
- **Možnosti jen ve správném stylu**: možnost, kterou hra má jen v některých stylech, se nabízí jen v nich.
- **Teleport na podlahu**: změřený vstupní bod, jinak podlaha nalezená pod místem.
- **Zdokumentované exporty**: 9 serverových a 10 klientských exportů, jedna podoba pro všechna místa, každý s podpisem a příkladem na stránce [API pro vývojáře](api.md).
- **Ladicí nástroje**: `/ipldebug` s `dump` (stav každého místa kolem tebe), `entry` (změření vstupního bodu), `find` (nejbližší objekt mapy daného modelu) a `pictures`.
- **Web s dokumentací ve 14 jazycích**; menu ve hře v angličtině a francouzštině.

### Přechod z bob74_ipl za 2 minuty

V `server.cfg` odstraň `ensure bob74_ipl` a přidej `ensure disdev-ipl`: každé místo běžného světa se načte s výchozím stylem, nic dalšího není třeba. Objekty bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) nemají kopii se stejným názvem: každý odpovídá id z katalogu a `SetStyle(id, choices)` nahrazuje jeho volání stylu. [Stránka přechodu](migrate-from-bob74.md) uvádí id každého objektu.

## Odkazy

- Zdrojový kód a vydání: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Pomoc a novinky: [Discord](https://discord.gg/DrSNm7w7tP) (otevři ticket)
- Podpoř bezplatné resourcy: [Patreon](https://www.patreon.com/disdevoff)
- Další data o GTA V pro vývojáře: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Upozornění

DisDev IPL není spojen s Rockstar Games ani Take-Two Interactive, není jimi schválen, sponzorován ani podporován. Neobsahuje žádný soubor hry: každý IPL, interiér a entity set se načítá podle názvu z vlastní hry hráče. Obrázky se na tomto webu nikdy neukládají; odkazy vedou na GTA Wiki.

<p class="dd-note-small">Ilustrace banneru a karet byly vytvořeny pomocí AI (ChatGPT): nejsou to grafiky Rockstaru. Obrázky jsou odkazovány z GTA Wiki (její texty jsou pod CC BY-SA 3.0) a nikdy se neukládají na tento web. Patří společnosti Rockstar Games.</p>
