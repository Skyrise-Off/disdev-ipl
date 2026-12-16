---
title: "Installation"
nav_order: 2
permalink: "/da/installation.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Installation

{: .warning }
Ikke testet i spillet endnu. Trinnene beskriver version 1.0.0, som endnu ikke er udgivet.

## Krav

- En FiveM-server (FXServer). Intet framework, ingen database og ingen anden ressource er nødvendig.
- Hvilke interiører du får, afhænger af spilbuilden på din server, som sættes med `sv_enforceGameBuild` i `server.cfg`. Hver interiørside angiver sin laveste build; build 3889 giver hele kataloget. Se [FiveM-serverkommandoer](https://docs.fivem.net/docs/server-manual/server-commands/).

## Trin

1. Download den nyeste release på [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Kopiér mappen `disdev-ipl` (den der indeholder `fxmanifest.lua`) til din `resources`-mappe.
3. Stop enhver anden IPL-loader: fjern eller kommenter `ensure bob74_ipl` ud (to IPL-loadere kæmper om de samme interiører).
4. Tilføj denne linje til `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Start serveren. Konsollen skriver én opsummeringslinje, for eksempel:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   På en lavere build fortæller linjen, hvor mange interiører der kræver en nyere build, for eksempel `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Der er ikke mere at gøre: hver interiør i den normale verden indlæses med sin standardstil. Tallene ovenfor er eksempler; dine afhænger af din build.

## Kontrol

Skriv `ipl info` i serverkonsollen: version, spilbuild, antal aktive interiører, sprunget-over interiører med årsag og andre IPL-ressourcer, der kører. Se [Konsolkommando](console-command.md).

## Giv kommandoen til dit personale

Serverkonsollen kan altid bruge `ipl`. For at lade en gruppe spillere bruge den fra F8-konsollen tilføjer du en ACE-regel i `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Opdatering

Erstat mappen `disdev-ipl` med den nye, og genstart den. Valg foretaget med konsolkommandoen eller API'et gemmes i ressourcens KVP og bevares (se `Config.Persist` i [Konfiguration](configuration.md)).

## Afinstallation

Skriv `ipl reset all` i serverkonsollen for at fjerne de gemte valg, og fjern derefter `ensure disdev-ipl`.
