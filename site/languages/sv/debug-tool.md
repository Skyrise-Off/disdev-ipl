---
title: "Felsökningsverktyg"
icon: "target"
nav_order: 9
permalink: "/sv/debug-tool.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Felsökningsverktyg

Ett litet verktyg i spelet för att kontrollera interiörer: vilken interiör du befinner dig i, vilka entity sets som är aktiva och en teleport från en interiör i katalogen till nästa. Det är avstängt som standard och kostar ingenting när det är av: kommandot svarar bara att det är av, och ingen tråd körs.

## Slå på det

I `server.cfg`, eller i serverkonsolen (`setr` skickar värdet till spelarna):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Slå av det igen med `setr disdev_ipl_debug false`. Låt det vara avstängt på en live-server: varje spelare skulle kunna använda teleporten.

## Kommandon

| Kommando | Vad det gör |
|---|---|
| `/ipldebug` | Visar eller döljer panelen. |
| `/ipldebug next` | Teleporterar till nästa interiör i katalogen som är tillgänglig på din build. |
| `/ipldebug prev` | Teleporterar till den föregående. |
| `/ipldebug tp <id>` | Teleporterar till en viss interiör, till exempel `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Skriver ut `entry`-raden för platsen du står i, med din position och riktning, för att spara dess ingångspunkt. |
| `/ipldebug find <model> [radius]` | Skriver ut i F8-konsolen taggarna `hideModel:` och `object:` för närmaste kartobjekt av den modellen (radie 30 m som standard, högst 200 m). Bara objekt (dörrar, props), inte fasta byggnader. |
| `/ipldebug dump` | Skickar till serverkonsolen läget för varje plats runt dig så som spelet ser det: interiörer, entity sets, IPL:er, timecycles, objekt. |
| `/ipldebug pictures [family]` | Kontrollerar varje bild i menyn och öppnar sedan en visare. Skrivet igen: stänger den. |

Teleporten går till platsens uppmätta ingångspunkt; annars till en kandidatpunkt från spelfilerna när det finns ett golv under den; annars till ett golv som hittas vid dess koordinater.

## Panelen

- spelbuild och plattform (Legacy eller Enhanced);
- `outside` med din position, eller interiörens handle och dess namnhash;
- katalog-id och namn, eller `not in the catalogue`;
- den förväntade archetypen, med `DIFFERENT (custom MLO?)` när interiören som hittas här inte är spelets;
- de entity sets i den här interiören som är aktiva just nu;
- aktuell stil och nyans, och om interiören är redo.

## Rapportera ett problem

Hittat ett hål i golvet, en tom eller mörk interiör eller en felaktig standardstil? Öppna en issue på [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) med id:t, din spelbuild och vad panelen visar.
