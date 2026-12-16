---
title: "Home"
nav_order: 1
permalink: "/nl/"
cards_kinds:
  - title: "Basisgame en verhaal"
    url: "/nl/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Kaartcorrecties, winkels, ziekenhuizen, de huizen van het verhaal en North Yankton."
    badge: "62 interiors"
  - title: "Woningen"
    url: "/nl/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Appartementen, High Life-flats, penthouses, huizen op palen en schuilplaatsen."
    badge: "31 interiors"
  - title: "Jachten"
    url: "/nl/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Elk privéjacht van GTA Online, met zijn stijlen en inrichting."
    badge: "42 interiors"
  - title: "Kantoren en bureaus"
    url: "/nl/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "CEO-kantoren, bureaus, magazijnen en de plekken van de Money Fronts-update."
    badge: "26 interiors"
  - title: "Criminele bedrijven"
    url: "/nl/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Clubhuizen, garages, bunkers, hangars, werkplaatsen en labs."
    badge: "51 interiors"
  - title: "Overvallen en bases"
    url: "/nl/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Planningskamers van overvallen, de Doomsday-faciliteit, de casinokluis, Cayo Perico en het Kortz Center."
    badge: "48 interiors"
  - title: "Clubs, arena en casino"
    url: "/nl/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Nachtclubs, de arena van Arena War en het Diamond Casino."
    badge: "10 interiors"
cards:
  - title: "Installatie"
    url: "/nl/installation.html"
    placeholder: "basics"
    text: "Twee minuten: één map, één regel in server.cfg."
  - title: "Menu in de game"
    url: "/nl/menu.html"
    placeholder: "tool"
    text: "Het menu /ipl: wijzig elke plek in de game, met afbeeldingen."
  - title: "Developer-API"
    url: "/nl/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Server- en client-exports, elk met een Lua-voorbeeld."
  - title: "Debugtool"
    url: "/nl/debug-tool.html"
    placeholder: "tutorial"
    text: "Plekken in de game controleren: dump, ingangspunt, teleport."
  - title: "Interiors"
    url: "/nl/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Elke interior met id, coördinaten, stijlen en entity sets."
    badge: "270"
  - title: "Overstappen van bob74_ipl"
    url: "/nl/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Welke disdev-ipl-id elk bob74_ipl-object vervangt."
  - title: "Configuratie"
    url: "/nl/configuration.html"
    placeholder: "resource"
    text: "Optioneel: groepen plekken, stijlen en plekken die met rust blijven."
  - title: "Consolecommando"
    url: "/nl/console-command.html"
    placeholder: "library"
    text: "Wijzig elke plek vanuit de serverconsole."
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Elke interior en kaartstatus van GTA V en GTA Online in één gratis FiveM-resource. Voeg hem toe en elke interior van de normale wereld wordt geladen met een nette standaardstijl. Eén server-API verandert de stijl van elke interior, en alle spelers zien hetzelfde.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/nl/installation.html' | relative_url }}">Installatie</a><a class="btn btn-outline" href="{{ '/nl/interiors/' | relative_url }}">Interiors</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interiors</li><li><b>31</b>families</li><li><b>14</b>talen</li><li><b>MIT</b>licentie</li></ul>
</div>

{: .warning }
Nog niet getest in de game. Versie 1.0.0 is niet uitgebracht: de catalogus en de code slagen voor de offline tests, de controle in de game volgt vóór de eerste release.

- **270 interiors** in 31 families, van de basisgame tot The Kortz Center Heist (game-build 3889).
- **Standalone**: werkt met ESX, QBCore, Qbox, elk ander framework of zonder. Geen database, geen dependency.
- **Door de server gesynchroniseerd**: spelers die later joinen zien dezelfde stijlen; weergaven per speler voor housing-scripts.
- **Gratis en open source** onder de MIT License, bruikbaar in betaalde scripts.

## Bladeren per soort plek

Zeven soorten plekken, van de basisgame tot de nieuwste GTA Online-update. Open er een om de families te zien, daarna elke plek met id, stijlen en code om te kopiëren.

{% include cards.html items=page.cards_kinds %}

## Documentatie

{% include cards.html items=page.cards %}

## Installeren in 2 minuten

Zet de map `disdev-ipl` in je map `resources`, en daarna in `server.cfg` (nadat je `ensure bob74_ipl` of een andere IPL-loader hebt verwijderd):

```cfg
ensure disdev-ipl
```

Details: [Installatie](installation.md).

## Waarom DisDev IPL in plaats van bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), van Bob74, is de historische IPL-loader van FiveM en de referentie die we plek voor plek hebben bestudeerd. DisDev IPL behoudt wat het doet en voegt het volgende toe. Cijfers geteld in onze catalogus en in bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Hoe geteld |
|---|---:|---:|---|
| **Plekken** | 172 | **270** (+98) | Items van onze catalogus; voor bob74_ipl de items waarvan de bronnen een bestand van bob74_ipl noemen (open pull requests niet meegeteld). |
| **Entity sets** | 870 | **1292** (+422) | Verschillende entity-setnamen van onze catalogus; voor bob74_ipl de namen die ook in zijn Lua-bestanden staan. |
| **IPL-namen** | 369 | **629** (+260) | Verschillende IPL-namen van onze catalogus; voor bob74_ipl de namen die ook in zijn Lua-bestanden staan. |
| **Jachten** | 2 | **44** (+42) | Plekken met "yacht" in hun id; voor bob74_ipl de plekken die het laadt. |
| **Wereldstaten van het verhaal** | 0 | **12** (+12) | Plekken <code>world.state.*</code> (kaartstaten van de verhaalmissies); voor bob74_ipl de plekken die het laadt. |

### Wat DisDev IPL toevoegt

- **Menu in het spel `/ipl`**: elke plek met afbeeldingen uit het spel (galerij), een paneel ter plekke om het te wijzigen en de code om in je eigen script te plakken.
- **Instellingen bewaard door de server**: wat je kiest in het menu, de console of de API blijft na een herstart, zonder een bestand te bewerken.
- **Meer plekken**: privéjachten, Terrorbyte, Avenger, onderzeeër, silo en IAA van Doomsday, het complex op Cayo Perico, arena en werkplaats van Arena War, de achterruimtes van de Diamond Casino-overval, arcadekasten, wereldstaten van het verhaal.
- **Spelbronnen voor elke plek**: elk item noemt waar zijn gegevens vandaan komen (spelbestanden en -scripts), en automatische controles (catalogusformaat, plekken, offline tests) draaien bij elke wijziging.
- **Opties alleen in de juiste stijl**: een optie die het spel alleen in sommige stijlen heeft, wordt alleen in die stijlen aangeboden.
- **Teleport op een vloer**: het gemeten ingangspunt, anders een vloer onder de plek.
- **Gedocumenteerde exports**: 9 server- en 10 client-exports, één vorm voor alle plekken, elk met signatuur en voorbeeld op de pagina [Ontwikkelaars-API](api.md).
- **Debugtools**: `/ipldebug` met `dump` (staat van elke plek om je heen), `entry` (een ingangspunt meten), `find` (dichtstbijzijnde kaartobject van een model) en `pictures`.
- **Documentatiesite in 14 talen**; menu in het spel in het Engels en Frans.

### In 2 minuten overstappen van bob74_ipl

Verwijder in `server.cfg` `ensure bob74_ipl` en voeg `ensure disdev-ipl` toe: elke plek van de normale wereld wordt met zijn standaardstijl geladen, verder niets te doen. De objecten van bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) hebben geen kopie met dezelfde naam: elk komt overeen met een catalogus-id, en `SetStyle(id, choices)` vervangt de stijlaanroepen. De [overstappagina](migrate-from-bob74.md) geeft het id van elk object.

## Links

- Broncode en releases: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Hulp en nieuws: [Discord](https://discord.gg/DrSNm7w7tP) (open een ticket)
- Steun de gratis resources: [Patreon](https://www.patreon.com/disdevoff)
- Meer GTA V-data voor developers: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Let op

DisDev IPL is niet gelieerd aan Rockstar Games of Take-Two Interactive en wordt door hen niet goedgekeurd, gesponsord of ondersteund. Het bevat geen enkel bestand van de game: elke IPL, interior en entity set wordt op naam geladen uit de eigen game van de speler. Afbeeldingen worden nooit op deze site opgeslagen; links verwijzen naar de GTA Wiki.

<p class="dd-note-small">De illustraties van de banner en de kaarten zijn met AI (ChatGPT) gemaakt: het is geen artwork van Rockstar. Afbeeldingen worden gelinkt vanaf de GTA Wiki (de teksten vallen onder CC BY-SA 3.0) en nooit op deze site opgeslagen. Ze behoren aan Rockstar Games.</p>
