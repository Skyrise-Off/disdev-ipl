---
title: "Start"
nav_order: 1
permalink: "/sv/"
cards_kinds:
  - title: "Grundspel och story"
    url: "/sv/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Kartkorrigeringar, butiker, sjukhus, storylägets hus och North Yankton."
    badge: "62 interiörer"
  - title: "Bostäder"
    url: "/sv/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Lägenheter, High Life-lägenheter, penthouses, stelthus och gömställen."
    badge: "31 interiörer"
  - title: "Yachter"
    url: "/sv/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Varje privat yacht i GTA Online, med sina stilar och sin inredning."
    badge: "42 interiörer"
  - title: "Kontor och byråer"
    url: "/sv/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "VD-kontor, byråer, lager och platserna från uppdateringen Money Fronts."
    badge: "26 interiörer"
  - title: "Kriminella verksamheter"
    url: "/sv/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Klubbhus, garage, bunkrar, hangarer, verkstäder och labb."
    badge: "51 interiörer"
  - title: "Rån och baser"
    url: "/sv/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Planeringsrum för rån, Doomsday-anläggningen, kasinots valv, Cayo Perico och Kortz Center."
    badge: "48 interiörer"
  - title: "Klubbar, arena och kasino"
    url: "/sv/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Nattklubbar, arenan i Arena War och Diamond Casino."
    badge: "10 interiörer"
cards:
  - title: "Installation"
    url: "/sv/installation.html"
    placeholder: "basics"
    text: "Två minuter: en mapp, en rad i server.cfg."
  - title: "Meny i spelet"
    url: "/sv/menu.html"
    placeholder: "tool"
    text: "Menyn /ipl: ändra vilken plats som helst i spelet, med bilder."
  - title: "API för utvecklare"
    url: "/sv/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Server- och klientexports, med ett Lua-exempel för varje."
  - title: "Felsökningsverktyg"
    url: "/sv/debug-tool.html"
    placeholder: "tutorial"
    text: "Kontrollera platser i spelet: dump, ingångspunkt, teleport."
  - title: "Interiörer"
    url: "/sv/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Varje interiör med id, koordinater, stilar och entity sets."
    badge: "270"
  - title: "Byt från bob74_ipl"
    url: "/sv/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Vilket disdev-ipl-id som ersätter varje bob74_ipl-objekt."
  - title: "Konfiguration"
    url: "/sv/configuration.html"
    placeholder: "resource"
    text: "Valfritt: grupper av platser, stilar och platser som lämnas ifred."
  - title: "Konsolkommando"
    url: "/sv/console-command.html"
    placeholder: "library"
    text: "Ändra vilken plats som helst från serverkonsolen."
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Alla interiörer och kartlägen i GTA V och GTA Online i en gratis FiveM-resurs. Lägg till den så laddas varje interiör i den vanliga världen med en ren standardstil. Ett server-API ändrar stilen på vilken interiör som helst, och alla spelare ser samma sak.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/sv/installation.html' | relative_url }}">Installation</a><a class="btn btn-outline" href="{{ '/sv/interiors/' | relative_url }}">Interiörer</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interiörer</li><li><b>31</b>familjer</li><li><b>14</b>språk</li><li><b>MIT</b>licens</li></ul>
</div>

{: .warning }
Inte testad i spelet ännu. Version 1.0.0 är inte släppt: katalogen och koden klarar testerna offline, kontrollen i spelet görs före första releasen.

- **270 interiörer** i 31 familjer, från basspelet till The Kortz Center Heist (spelbuild 3889).
- **Fristående**: fungerar med ESX, QBCore, Qbox, vilket annat ramverk som helst eller inget. Ingen databas, inget beroende.
- **Synkad av servern**: spelare som ansluter senare ser samma stilar; vyer per spelare för bostadsscript.
- **Gratis och öppen källkod** under MIT-licensen, kan användas i betalscript.

## Bläddra efter typ av plats

Sju typer av platser, från grundspelet till den senaste uppdateringen av GTA Online. Öppna en för att se dess familjer, sedan varje plats med id, stilar och kod att kopiera.

{% include cards.html items=page.cards_kinds %}

## Dokumentation

{% include cards.html items=page.cards %}

## Installera på 2 minuter

Lägg mappen `disdev-ipl` i din `resources`-mapp, och sedan i `server.cfg` (efter att du tagit bort `ensure bob74_ipl` eller någon annan IPL-laddare):

```cfg
ensure disdev-ipl
```

Detaljer: [Installation](installation.md).

## Varför DisDev IPL i stället för bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) av Bob74 är FiveM:s historiska IPL-laddare och referensen vi har studerat plats för plats. DisDev IPL behåller det den gör och lägger till följande. Siffror räknade i vår katalog och i bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Hur vi räknade |
|---|---:|---:|---|
| **Platser** | 172 | **270** (+98) | Poster i vår katalog; för bob74_ipl de vars källor nämner en fil i bob74_ipl (öppna pull requests räknas inte). |
| **Entity sets** | 870 | **1292** (+422) | Olika entity set-namn i vår katalog; för bob74_ipl de som också står i dess Lua-filer. |
| **IPL-namn** | 369 | **629** (+260) | Olika IPL-namn i vår katalog; för bob74_ipl de som också står i dess Lua-filer. |
| **Yachter** | 2 | **44** (+42) | Platser med "yacht" i sitt id; för bob74_ipl de som den laddar. |
| **Världslägen i berättelsen** | 0 | **12** (+12) | Platser <code>world.state.*</code> (kartlägen som berättelsens uppdrag sätter); för bob74_ipl de som den laddar. |

### Vad DisDev IPL lägger till

- **Meny i spelet `/ipl`**: varje plats med bilder från spelet (galleri), en panel på plats för att ändra den och koden att kopiera till ditt eget skript.
- **Inställningar sparade av servern**: det du väljer i menyn, konsolen eller API:t finns kvar efter en omstart, utan att redigera någon fil.
- **Fler platser**: privata yachter, Terrorbyte, Avenger, ubåt, silo och IAA från Doomsday, området på Cayo Perico, arena och verkstad från Arena War, bakre delarna av Diamond Casino-kuppen, arkadmaskiner, världslägen i berättelsen.
- **Spelkällor för varje plats**: varje post anger var dess data kommer ifrån (spelfiler och skript), och automatiska kontroller (katalogformat, platser, offlinetester) körs vid varje ändring.
- **Alternativ bara i rätt stil**: ett alternativ som spelet bara har i vissa stilar erbjuds bara i dem.
- **Teleport till ett golv**: den uppmätta ingångspunkten, annars ett golv som hittas under platsen.
- **Dokumenterade exports**: 9 server- och 10 klientexports, en form för alla platser, var och en med signatur och exempel på sidan [Utvecklar-API](api.md).
- **Felsökningsverktyg**: `/ipldebug` med `dump` (läget för varje plats runt dig), `entry` (mät en ingångspunkt), `find` (närmaste kartobjekt av en modell) och `pictures`.
- **Dokumentationswebbplats på 14 språk**; menyn i spelet på engelska och franska.

### Byt från bob74_ipl på 2 minuter

Ta bort `ensure bob74_ipl` i `server.cfg` och lägg till `ensure disdev-ipl`: varje plats i den vanliga världen laddas med sin standardstil, inget annat behövs. Objekten i bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) har ingen kopia med samma namn: vart och ett motsvarar ett katalog-id, och `SetStyle(id, choices)` ersätter dess stilanrop. [Bytessidan](migrate-from-bob74.md) anger id för varje objekt.

## Länkar

- Källkod och releaser: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Hjälp och nyheter: [Discord](https://discord.gg/DrSNm7w7tP) (öppna en ticket)
- Stöd de gratis resurserna: [Patreon](https://www.patreon.com/disdevoff)
- Mer GTA V-data för utvecklare: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Meddelande

DisDev IPL är inte knuten till, godkänd av, sponsrad av eller stödd av Rockstar Games eller Take-Two Interactive. Den innehåller inga filer från spelet: varje IPL, interiör och entity set laddas via namn från spelarens eget spel. Bilder lagras aldrig på den här webbplatsen; länkarna pekar till GTA Wiki.

<p class="dd-note-small">Illustrationerna på bannern och korten har genererats med AI (ChatGPT): de är inte Rockstars bildmaterial. Bilderna länkas från GTA Wiki (dess texter har CC BY-SA 3.0) och lagras aldrig på den här webbplatsen. De tillhör Rockstar Games.</p>
