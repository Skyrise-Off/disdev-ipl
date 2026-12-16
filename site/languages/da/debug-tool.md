---
title: "Fejlfindingsværktøj"
icon: "target"
nav_order: 7
permalink: "/da/debug-tool.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Fejlfindingsværktøj

Et lille værktøj i spillet til at kontrollere interiører: hvilken interiør du er i, hvilke entity sets der er aktive, og en teleport fra en interiør i kataloget til den næste. Det er slået fra som standard og koster intet, mens det er slået fra: kommandoen svarer kun, at det er slået fra, og ingen tråd kører.

## Slå det til

I `server.cfg`, eller i serverkonsollen (`setr` sender værdien til spillerne):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Slå det fra igen med `setr disdev_ipl_debug false`. Lad det være slået fra på en live server: enhver spiller ville kunne bruge teleporten.

## Kommandoer

| Kommando | Hvad den gør |
|---|---|
| `/ipldebug` | Viser eller skjuler panelet. |
| `/ipldebug next` | Teleporterer til den næste interiør i kataloget, der er tilgængelig på din build. |
| `/ipldebug prev` | Teleporterer til den forrige. |
| `/ipldebug tp <id>` | Teleporterer til én interiør, for eksempel `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Udskriver `entry`-linjen for stedet, du står i, med din position og retning, så dets indgangspunkt kan gemmes. |
| `/ipldebug find <model> [radius]` | Udskriver i F8-konsollen tags `hideModel:` og `object:` for det nærmeste kortobjekt af den model (radius 30 m som standard, højst 200 m). Kun objekter (døre, props), ikke faste bygninger. |
| `/ipldebug dump` | Sender til serverkonsollen tilstanden for hvert sted omkring dig, som spillet ser det: interiører, entity sets, IPL'er, timecycles, objekter. |
| `/ipldebug pictures [family]` | Kontrollerer hvert billede i menuen og åbner derefter en fremviser. Skrevet igen: lukker den. |

Teleporten går til stedets målte indgangspunkt; ellers til et kandidatpunkt fra spilfilerne, når der er et gulv under det; ellers til et gulv fundet ved dets koordinater.

## Panelet

- spilbuild og platform (Legacy eller Enhanced);
- `outside` med din position, eller interiørens handle og dens navnehash;
- katalog-id og navn, eller `not in the catalogue`;
- den forventede archetype, med `DIFFERENT (custom MLO?)`, når interiøren fundet her ikke er spillets;
- de entity sets i denne interiør, der er aktive nu;
- den nuværende stil og farvetone, og om interiøren er klar.

## Rapportér et problem

Har du fundet et hul i gulvet, en tom eller mørk interiør eller en forkert standardstil? Åbn en issue på [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) med id'et, din spilbuild og det, panelet viser.
