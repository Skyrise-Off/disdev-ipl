---
title: "Forside"
nav_order: 1
permalink: "/da/"
cards_kinds:
  - title: "Grundspil og historie"
    url: "/da/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Kortrettelser, butikker, hospitaler, historiens huse og North Yankton."
    badge: "62 interiører"
  - title: "Boliger"
    url: "/da/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Lejligheder, High Life-lejligheder, penthouses, pælehuse og skjulesteder."
    badge: "31 interiører"
  - title: "Lystyachter"
    url: "/da/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Hver privat yacht i GTA Online, med dens stilarter og indretning."
    badge: "42 interiører"
  - title: "Kontorer og bureauer"
    url: "/da/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "Direktørkontorer, bureauer, lagre og stederne fra opdateringen Money Fronts."
    badge: "26 interiører"
  - title: "Kriminelle forretninger"
    url: "/da/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Klubhuse, garager, bunkere, hangarer, værksteder og laboratorier."
    badge: "51 interiører"
  - title: "Røverier og baser"
    url: "/da/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Planlægningsrum til røverier, Doomsday-anlægget, kasinoets boks, Cayo Perico og Kortz Center."
    badge: "48 interiører"
  - title: "Klubber, arena og kasino"
    url: "/da/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Natklubber, arenaen fra Arena War og Diamond Casino."
    badge: "10 interiører"
cards:
  - title: "Installation"
    url: "/da/installation.html"
    placeholder: "basics"
    text: "To minutter: én mappe, én linje i server.cfg."
  - title: "Menu i spillet"
    url: "/da/menu.html"
    placeholder: "tool"
    text: "Menuen /ipl: ændr ethvert sted i spillet, med billeder."
  - title: "API til udviklere"
    url: "/da/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Server- og klient-exports, med et Lua-eksempel til hver."
  - title: "Fejlfindingsværktøj"
    url: "/da/debug-tool.html"
    placeholder: "tutorial"
    text: "Kontroller steder i spillet: dump, indgangspunkt, teleport."
  - title: "Interiører"
    url: "/da/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Hver interiør med id, koordinater, stilarter og entity sets."
    badge: "270"
  - title: "Skift fra bob74_ipl"
    url: "/da/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Hvilket disdev-ipl-id der erstatter hvert bob74_ipl-objekt."
  - title: "Konfiguration"
    url: "/da/configuration.html"
    placeholder: "resource"
    text: "Valgfrit: grupper af steder, stilarter og steder, der skal lades i fred."
  - title: "Konsolkommando"
    url: "/da/console-command.html"
    placeholder: "library"
    text: "Ændr ethvert sted fra serverkonsollen."
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Alle interiører og kortstadier fra GTA V og GTA Online i én gratis FiveM-ressource. Tilføj den, så indlæses hver interiør i den normale verden med en ren standardstil. Ét server-API ændrer stilen på enhver interiør, og alle spillere ser det samme.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/da/installation.html' | relative_url }}">Installation</a><a class="btn btn-outline" href="{{ '/da/interiors/' | relative_url }}">Interiører</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interiører</li><li><b>31</b>familier</li><li><b>14</b>sprog</li><li><b>MIT</b>licens</li></ul>
</div>

{: .warning }
Ikke testet i spillet endnu. Version 1.0.0 er ikke udgivet: kataloget og koden består testene offline, kontrollen i spillet sker før den første release.

- **270 interiører** i 31 familier, fra basisspillet til The Kortz Center Heist (spilbuild 3889).
- **Selvstændig**: virker med ESX, QBCore, Qbox, ethvert andet framework eller ingen. Ingen database, ingen afhængighed.
- **Synkroniseret af serveren**: spillere der joiner senere, ser de samme stilarter; visninger pr. spiller til boligscripts.
- **Gratis og open source** under MIT-licensen, kan bruges i betalte scripts.

## Gennemse efter type sted

Syv typer steder, fra grundspillet til den nyeste opdatering af GTA Online. Åbn en for at se dens familier, derefter hvert sted med id, stilarter og kode til at kopiere.

{% include cards.html items=page.cards_kinds %}

## Dokumentation

{% include cards.html items=page.cards %}

## Installer på 2 minutter

Læg mappen `disdev-ipl` i din `resources`-mappe, og derefter i `server.cfg` (efter at have fjernet `ensure bob74_ipl` eller en anden IPL-loader):

```cfg
ensure disdev-ipl
```

Detaljer: [Installation](installation.md).

## Hvorfor DisDev IPL i stedet for bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) af Bob74 er FiveM's historiske IPL-loader og den reference, vi har studeret sted for sted. DisDev IPL beholder det, den gør, og tilføjer følgende. Tal talt i vores katalog og i bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Sådan talte vi |
|---|---:|---:|---|
| **Steder** | 172 | **270** (+98) | Poster i vores katalog; for bob74_ipl dem, hvis kilder nævner en fil i bob74_ipl (åbne pull requests ikke talt med). |
| **Entity sets** | 870 | **1292** (+422) | Forskellige entity set-navne i vores katalog; for bob74_ipl dem, der også står i dens Lua-filer. |
| **IPL-navne** | 369 | **629** (+260) | Forskellige IPL-navne i vores katalog; for bob74_ipl dem, der også står i dens Lua-filer. |
| **Yachter** | 2 | **44** (+42) | Steder med "yacht" i deres id; for bob74_ipl dem, den indlæser. |
| **Verdenstilstande i historien** | 0 | **12** (+12) | Steder <code>world.state.*</code> (korttilstande sat af historiens missioner); for bob74_ipl dem, den indlæser. |

### Hvad DisDev IPL tilføjer

- **Menu i spillet `/ipl`**: hvert sted med billeder fra spillet (galleri), et panel på stedet til at ændre det og koden til at kopiere ind i dit eget script.
- **Indstillinger gemt af serveren**: det, du vælger i menuen, konsollen eller API'et, bevares efter en genstart uden at redigere nogen fil.
- **Flere steder**: private yachter, Terrorbyte, Avenger, ubåd, silo og IAA fra Doomsday, komplekset på Cayo Perico, arena og værksted fra Arena War, de bageste områder af Diamond Casino-kuppet, arkademaskiner, verdenstilstande i historien.
- **Spilkilder for hvert sted**: hver post nævner, hvor dens data kommer fra (spilfiler og scripts), og automatiske kontroller (katalogformat, steder, offlinetests) kører ved hver ændring.
- **Muligheder kun i den rigtige stil**: en mulighed, som spillet kun har i nogle stilarter, tilbydes kun i dem.
- **Teleport til et gulv**: det målte indgangspunkt, ellers et gulv fundet under stedet.
- **Dokumenterede exports**: 9 server- og 10 klientexports, én form for alle steder, hver med signatur og eksempel på siden [Udvikler-API](api.md).
- **Fejlfindingsværktøjer**: `/ipldebug` med `dump` (tilstanden for hvert sted omkring dig), `entry` (mål et indgangspunkt), `find` (nærmeste kortobjekt af en model) og `pictures`.
- **Dokumentationssite på 14 sprog**; menu i spillet på engelsk og fransk.

### Skift fra bob74_ipl på 2 minutter

Fjern `ensure bob74_ipl` i `server.cfg`, og tilføj `ensure disdev-ipl`: hvert sted i den normale verden indlæses med sin standardstil, intet andet at gøre. Objekterne i bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) har ingen kopi med samme navn: hvert svarer til et katalog-id, og `SetStyle(id, choices)` erstatter dets stilkald. [Skiftesiden](migrate-from-bob74.md) giver id for hvert objekt.

## Links

- Kildekode og releases: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Hjælp og nyheder: [Discord](https://discord.gg/DrSNm7w7tP) (åbn en ticket)
- Støt de gratis ressourcer: [Patreon](https://www.patreon.com/disdevoff)
- Flere GTA V-data til udviklere: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Bemærkning

DisDev IPL er ikke tilknyttet, godkendt, sponsoreret eller støttet af Rockstar Games eller Take-Two Interactive. Den indeholder ingen filer fra spillet: hver IPL, interiør og entity set indlæses via navn fra spillerens eget spil. Billeder gemmes aldrig på dette site; links peger til GTA Wiki.

<p class="dd-note-small">Illustrationerne på banneret og kortene er genereret med AI (ChatGPT): de er ikke Rockstars grafik. Billederne er linket fra GTA Wiki (dets tekster har CC BY-SA 3.0) og gemmes aldrig på dette websted. De tilhører Rockstar Games.</p>
