---
title: "Installation"
nav_order: 2
permalink: "/sv/installation.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Installation

{: .warning }
Inte testad i spelet ännu. Stegen beskriver version 1.0.0, som inte är släppt ännu.

## Krav

- En FiveM-server (FXServer). Inget ramverk, ingen databas och ingen annan resurs behövs.
- Vilka interiörer du får beror på spelbuilden på din server, som sätts med `sv_enforceGameBuild` i `server.cfg`. Varje interiörsida anger sin lägsta build; build 3889 ger hela katalogen. Se [FiveM-serverkommandon](https://docs.fivem.net/docs/server-manual/server-commands/).

## Steg

1. Ladda ner den senaste releasen på [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Kopiera mappen `disdev-ipl` (den som innehåller `fxmanifest.lua`) till din `resources`-mapp.
3. Stoppa alla andra IPL-laddare: ta bort eller kommentera ut `ensure bob74_ipl` (två IPL-laddare bråkar om samma interiörer).
4. Lägg till den här raden i `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Starta servern. Konsolen skriver en sammanfattningsrad, till exempel:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   På en lägre build anger raden hur många interiörer som kräver en nyare build, till exempel `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Inget mer behöver göras: varje interiör i den vanliga världen laddas med sin standardstil. Siffrorna ovan är exempel; dina beror på din build.

## Kontroll

Skriv `ipl info` i serverkonsolen: version, spelbuild, antal aktiva interiörer, överhoppade interiörer med orsak och andra IPL-resurser som körs. Se [Konsolkommando](console-command.md).

## Ge kommandot till din personal

Serverkonsolen kan alltid använda `ipl`. För att låta en grupp spelare använda det från F8-konsolen lägger du till en ACE-regel i `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Uppdatera

Ersätt mappen `disdev-ipl` med den nya och starta om resursen. Val som gjorts med konsolkommandot eller API:et sparas i resursens KVP och finns kvar (se `Config.Persist` i [Konfiguration](configuration.md)).

## Avinstallera

Skriv `ipl reset all` i serverkonsolen för att ta bort de sparade valen, och ta sedan bort `ensure disdev-ipl`.
