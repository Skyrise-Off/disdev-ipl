---
title: "FAQ"
icon: "book"
nav_order: 11
permalink: "/nl/faq.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FAQ

## Werkt het met ESX, QBCore of Qbox?

Ja. disdev-ipl roept geen framework en geen inventory aan. Het werkt met elk framework hetzelfde, of zonder.

## Is het getest in de game?

Deels. Het menu en plekken uit meerdere families zijn in de game gecontroleerd, niet elke plek. De catalogus en de code slagen ook voor de offline tests. Is een interior apart gecontroleerd, dan toont zijn pagina de build.

## Kan ik bob74_ipl houden?

Nee, draai maar één IPL-loader: twee loaders vechten om dezelfde interiors. disdev-ipl toont een waarschuwing als bob74_ipl (of een andere bekende IPL-resource) is gestart. Zie [Overstappen van bob74_ipl](migrate-from-bob74.md).

## Mijn server heeft een eigen MLO op dezelfde plek als een interior

Als de catalogus het archetype van de interior kent, vergelijkt elke client het met de interior die op die plek wordt gevonden en laat een afwijkende ongemoeid. Bij veel invoeren is het archetype nog niet vastgelegd (hun pagina zegt dat): voeg daarvoor de id toe aan `Config.Disabled`. Zie [Configuratie](configuration.md).

## Er ontbreekt een interior op mijn server

Typ `ipl info` in de serverconsole: overgeslagen interiors worden met de reden getoond. De meest voorkomende is de game-build: verhoog `sv_enforceGameBuild` naar de minimale build die op de interior-pagina staat.

## Bevat het bestanden van de game?

Nee. Elke IPL, interior en entity set wordt op naam geladen uit de eigen game van de speler. Namen van IPLs en entity sets zijn feiten uit de game.

## Wat kost het op de client?

De resource is ontworpen voor 0.00 ms in rust: entity sets, tinten en borden worden alleen toegepast als een speler in de buurt van een interior komt. Het is nog niet in de game gemeten.

## Kan een speler veranderen wat anderen zien?

Nee. Alleen de server schrijft de gedeelde status (het werkt met `sv_stateBagStrictMode true`), en er is geen netwerkevent vanuit de clients. Een speler kan altijd veranderen wat zijn eigen game toont, wat niemand anders raakt.

## Hoe laad ik Cayo Perico of North Yankton?

Zet `Config.Groups.cayoperico = true` of `Config.Groups.northyankton = true` in `config.lua`. Beide staan standaard uit omdat ze de kaart veel verder dan één interior veranderen.

## Hoe maak ik elke wijziging met de console ongedaan?

Typ `ipl reset all` in de serverconsole.

## Werkt het op GTA V Enhanced?

De resource herkent Enhanced en slaat inhoud alleen voor Enhanced over op Legacy. Enhanced draait alleen op de nieuwste build, dus daar is de volledige catalogus beschikbaar. Het is nog niet getest op Enhanced.

## Kan ik het in een betaald script gebruiken?

Ja. De MIT License staat het toe; behoud de licentievermelding. Je script kan `GetResourceState('disdev-ipl') == 'started'` controleren voordat het de exports aanroept.

## Waar krijg ik hulp?

Op de [DisDev Discord](https://discord.gg/DrSNm7w7tP) (open een ticket), of met een issue op [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
