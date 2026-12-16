---
title: "Konsolenbefehl"
icon: "list-details"
nav_order: 7
permalink: "/de/console-command.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konsolenbefehl `ipl`

Ein Serverbefehl ändert jedes Interior für alle Spieler. Änderungen bleiben nach einem Neustart erhalten (`Config.Persist`). Jeder Befehl prüft seine Werte und antwortet mit einer Zeile: Erfolg oder der Fehler mit den möglichen Werten.

Wer ihn nutzen kann: die Serverkonsole immer; Spieler nur mit dem ACE `command.ipl` (sie bekommen die Antwort in ihrer F8-Konsole):

```cfg
add_ace group.admin command.ipl allow
```

## Befehle

| Befehl | Was er bewirkt |
|---|---|
| `ipl info` | Version, Spiel-Build, Legacy oder Enhanced, Anzahl aktiver Interiors, übersprungene Interiors mit Grund, laufende andere IPL-Resources, Katalogfehler. |
| `ipl list [family]` | Jede Interior-ID mit ihrem Zustand (`on`, `off` oder der Grund fürs Überspringen) und ihrem aktuellen Stil. |
| `ipl style <id> <style>` | Setzt den Stil. |
| `ipl tint <id> <n>` | Setzt den Haupt-Farbton. |
| `ipl tint <id> <group> <n>` | Setzt eine Farbton-Gruppe. |
| `ipl variant <id> <group> <value>` | Setzt eine Variante; `none` für keinen Wert. |
| `ipl option <id> <option> on` | Schaltet eine Option ein (`off` zum Ausschalten). |
| `ipl enable <id>` / `ipl disable <id>` | Lädt oder entlädt ein Interior. |
| `ipl reset <id>` | Setzt ein Interior auf seinen Standard zurück (`config.lua`, dann Katalog). |
| `ipl reset all` | Entfernt jede mit der Konsole oder der API getroffene Änderung. |

IDs, Stile, Gruppen und Optionen stehen auf jeder Interior-Seite des [Katalogs](interiors/index.md).

## Beispiele

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Antworten

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Gibst du nur `ipl` ein oder einen Befehl mit fehlendem Wert, wird die Zeile zur Verwendung ausgegeben.
