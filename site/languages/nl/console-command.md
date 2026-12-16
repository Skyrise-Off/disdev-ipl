---
title: "Consolecommando"
icon: "list-details"
nav_order: 5
permalink: "/nl/console-command.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Consolecommando `ipl`

Eén servercommando verandert elke interior voor alle spelers. Wijzigingen blijven bewaard na een herstart (`Config.Persist`). Elk commando controleert zijn waarden en antwoordt met één regel: gelukt, of de fout met de mogelijke waarden.

Wie het kan gebruiken: de serverconsole altijd; spelers alleen met de ACE `command.ipl` (ze krijgen het antwoord in hun F8-console):

```cfg
add_ace group.admin command.ipl allow
```

## Commando's

| Commando | Wat het doet |
|---|---|
| `ipl info` | Versie, game-build, Legacy of Enhanced, aantal actieve interiors, overgeslagen interiors met de reden, andere draaiende IPL-resources, catalogusfouten. |
| `ipl list [family]` | Elke interior-id met zijn status (`on`, `off` of de reden waarom hij is overgeslagen) en zijn huidige stijl. |
| `ipl style <id> <style>` | Stelt de stijl in. |
| `ipl tint <id> <n>` | Stelt de hoofdtint in. |
| `ipl tint <id> <group> <n>` | Stelt één tintgroep in. |
| `ipl variant <id> <group> <value>` | Stelt een variant in; `none` voor geen waarde. |
| `ipl option <id> <option> on` | Zet een optie aan (`off` om hem uit te zetten). |
| `ipl enable <id>` / `ipl disable <id>` | Laadt of ontlaadt een interior. |
| `ipl reset <id>` | Zet een interior terug naar zijn standaard (`config.lua`, daarna catalogus). |
| `ipl reset all` | Verwijdert elke wijziging die met de console of de API is gemaakt. |

Id's, stijlen, groepen en opties staan op elke interior-pagina van de [catalogus](interiors/index.md).

## Voorbeelden

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Antwoorden

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Typ je alleen `ipl`, of een commando met een ontbrekende waarde, dan wordt de gebruiksregel getoond.
