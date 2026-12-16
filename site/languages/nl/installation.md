---
title: "Installatie"
nav_order: 2
permalink: "/nl/installation.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Installatie

{: .warning }
Nog niet getest in de game. Deze stappen beschrijven versie 1.0.0, die nog niet is uitgebracht.

## Vereisten

- Een FiveM-server (FXServer). Geen framework, geen database en geen andere resource nodig.
- Welke interiors je krijgt hangt af van de game-build van je server, ingesteld met `sv_enforceGameBuild` in `server.cfg`. Elke interior-pagina geeft de minimale build; build 3889 geeft de volledige catalogus. Zie de [FiveM-servercommando's](https://docs.fivem.net/docs/server-manual/server-commands/).

## Stappen

1. Download de nieuwste release op [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Kopieer de map `disdev-ipl` (die met `fxmanifest.lua`) naar je map `resources`.
3. Stop elke andere IPL-loader: verwijder `ensure bob74_ipl` of zet er commentaar voor (twee IPL-loaders vechten om dezelfde interiors).
4. Voeg deze regel toe aan `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Start de server. De console toont één samenvattingsregel, bijvoorbeeld:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Bij een lagere build vermeldt de regel hoeveel interiors een nieuwere build nodig hebben, bijvoorbeeld `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Verder hoef je niets te doen: elke interior van de normale wereld wordt geladen met zijn standaardstijl. De getallen hierboven zijn voorbeelden; de jouwe hangen af van je build.

## Controleren

Typ `ipl info` in de serverconsole: versie, game-build, aantal actieve interiors, overgeslagen interiors met de reden, en andere IPL-resources die draaien. Zie [Consolecommando](console-command.md).

## Het commando aan je staff geven

De serverconsole kan `ipl` altijd gebruiken. Om een groep spelers het commando in de F8-console te laten gebruiken, voeg je een ACE-regel toe aan `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Updaten

Vervang de map `disdev-ipl` door de nieuwe en herstart hem. Keuzes die met het consolecommando of de API zijn gemaakt staan in de KVP van de resource en blijven bewaard (zie `Config.Persist` in [Configuratie](configuration.md)).

## Verwijderen

Typ `ipl reset all` in de serverconsole om de bewaarde keuzes te wissen, en verwijder dan `ensure disdev-ipl`.
