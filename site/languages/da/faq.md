---
title: "Ofte stillede spørgsmål"
icon: "book"
nav_order: 11
permalink: "/da/faq.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Ofte stillede spørgsmål

## Virker det med ESX, QBCore eller Qbox?

Ja. disdev-ipl kalder intet framework og intet inventory. Det virker ens med ethvert framework, eller ingen.

## Er det testet i spillet?

Delvist. Menuen og steder fra flere familier er kontrolleret i spillet, ikke hvert sted. Kataloget og koden består også testene offline. Når en interiør er kontrolleret enkeltvis, viser dens side den build.

## Kan jeg beholde bob74_ipl?

Nej, kør kun én IPL-loader: to loadere kæmper om de samme interiører. disdev-ipl skriver en advarsel, når bob74_ipl (eller en anden kendt IPL-ressource) er startet. Se [Skift fra bob74_ipl](migrate-from-bob74.md).

## Min server har en egen MLO på samme sted som en interiør

Når kataloget kender interiørens archetype, sammenligner hver klient den med interiøren fundet på stedet og lader en anden være urørt. Mange indgange har endnu ikke deres archetype registreret (deres side siger det): for dem skal du tilføje id'et til `Config.Disabled`. Se [Konfiguration](configuration.md).

## En interiør mangler på min server

Skriv `ipl info` i serverkonsollen: sprunget-over interiører vises med årsag. Den mest almindelige er spilbuilden: hæv `sv_enforceGameBuild` til den laveste build, der vises på interiørens side.

## Indeholder det filer fra spillet?

Nej. Hver IPL, interiør og entity set indlæses via navn fra spillerens eget spil. Navne på IPL'er og entity sets er fakta om spillet.

## Hvad koster det på klienten?

Ressourcen er designet til 0,00 ms i hvile: entity sets, farvetoner og skilte anvendes kun, når en spiller kommer nær en interiør. Det er ikke målt i spillet endnu.

## Kan en spiller ændre det, andre ser?

Nej. Kun serveren skriver den delte tilstand (det virker med `sv_stateBagStrictMode true`), og der er ingen netværksevent fra klienterne. En spiller kan altid ændre det, deres eget spil viser, hvilket ikke påvirker andre.

## Hvordan indlæser jeg Cayo Perico eller North Yankton?

Sæt `Config.Groups.cayoperico = true` eller `Config.Groups.northyankton = true` i `config.lua`. Begge er slået fra som standard, fordi de ændrer kortet langt ud over én interiør.

## Hvordan fortryder jeg alle ændringer foretaget med konsollen?

Skriv `ipl reset all` i serverkonsollen.

## Virker det på GTA V Enhanced?

Ressourcen registrerer Enhanced og springer indhold kun til Enhanced over på Legacy. Enhanced kører kun på den nyeste build, så hele kataloget er tilgængeligt der. Det er ikke testet på Enhanced endnu.

## Kan jeg bruge det i et betalt script?

Ja. MIT-licensen tillader det; behold licensmeddelelsen. Dit script kan kontrollere `GetResourceState('disdev-ipl') == 'started'`, før det kalder exports.

## Hvor får jeg hjælp?

På [DisDev Discord](https://discord.gg/DrSNm7w7tP) (åbn en ticket), eller med en issue på [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
