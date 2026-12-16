---
title: "Debugtool"
icon: "target"
nav_order: 9
permalink: "/nl/debug-tool.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Debugtool

Een kleine tool in de game om interiors te controleren: in welke interior je bent, welke entity sets actief zijn, en een teleport van de ene interior van de catalogus naar de volgende. Hij staat standaard uit en kost niets zolang hij uit staat: het commando antwoordt alleen dat hij uit staat, en er draait geen thread.

## Aanzetten

In `server.cfg`, of in de serverconsole (`setr` stuurt de waarde naar de spelers):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Zet hem weer uit met `setr disdev_ipl_debug false`. Laat hem uit op een live server: elke speler zou de teleport kunnen gebruiken.

## Commando's

| Commando | Wat het doet |
|---|---|
| `/ipldebug` | Toont of verbergt het paneel. |
| `/ipldebug next` | Teleporteert naar de volgende interior van de catalogus die beschikbaar is in jouw build. |
| `/ipldebug prev` | Teleporteert naar de vorige. |
| `/ipldebug tp <id>` | Teleporteert naar één interior, bijvoorbeeld `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Toont de `entry`-regel van de plek waar je staat, met je positie en richting, om het ingangspunt vast te leggen. |
| `/ipldebug find <model> [radius]` | Toont in de F8-console de tags `hideModel:` en `object:` van het dichtstbijzijnde kaartobject van dat model (straal standaard 30 m, hoogstens 200 m). Alleen objecten (deuren, props), geen vaste gebouwen. |
| `/ipldebug dump` | Stuurt naar de serverconsole de staat van elke plek om je heen zoals het spel die ziet: interieurs, entity sets, IPL's, timecycles, objecten. |
| `/ipldebug pictures [family]` | Controleert elke afbeelding van het menu en opent dan een viewer. Opnieuw getypt: sluit hem. |

De teleport gaat naar het gemeten ingangspunt van de plek; anders naar een kandidaatpunt uit de spelbestanden als er een vloer onder is; anders naar een vloer op zijn coördinaten.

## Het paneel

- game-build en platform (Legacy of Enhanced);
- `outside` met je positie, of de interior-handle en zijn naamhash;
- de catalogus-id en naam, of `not in the catalogue`;
- het verwachte archetype, met `DIFFERENT (custom MLO?)` als de hier gevonden interior niet die van de game is;
- de entity sets van deze interior die nu actief zijn;
- de huidige stijl en tint, en of de interior gereed is.

## Een probleem melden

Een gat in de vloer gevonden, een lege of donkere interior, of een verkeerde standaardstijl? Open een issue op [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) met de id, je game-build en wat het paneel toont.
