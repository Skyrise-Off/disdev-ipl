---
title: "Konsolkommando"
icon: "list-details"
nav_order: 5
permalink: "/sv/console-command.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konsolkommando `ipl`

Ett serverkommando ändrar vilken interiör som helst för alla spelare. Ändringarna finns kvar efter en omstart (`Config.Persist`). Varje kommando kontrollerar sina värden och svarar med en rad: lyckades, eller felet med de möjliga värdena.

Vem som kan använda det: serverkonsolen alltid; spelare bara med ACE `command.ipl` (de får svaret i sin F8-konsol):

```cfg
add_ace group.admin command.ipl allow
```

## Kommandon

| Kommando | Vad det gör |
|---|---|
| `ipl info` | Version, spelbuild, Legacy eller Enhanced, antal aktiva interiörer, överhoppade interiörer med orsak, andra IPL-resurser som körs, katalogfel. |
| `ipl list [family]` | Varje interiörs-id med dess tillstånd (`on`, `off` eller orsaken till att den hoppas över) och dess nuvarande stil. |
| `ipl style <id> <style>` | Sätter stilen. |
| `ipl tint <id> <n>` | Sätter huvudnyansen. |
| `ipl tint <id> <group> <n>` | Sätter en nyansgrupp. |
| `ipl variant <id> <group> <value>` | Sätter en variant; `none` för inget värde. |
| `ipl option <id> <option> on` | Slår på ett alternativ (`off` för att slå av det). |
| `ipl enable <id>` / `ipl disable <id>` | Laddar eller laddar ur en interiör. |
| `ipl reset <id>` | Återställer en interiör till sin standard (`config.lua`, sedan katalogen). |
| `ipl reset all` | Tar bort alla ändringar som gjorts med konsolen eller API:et. |

Id:n, stilar, grupper och alternativ finns på varje interiörsida i [katalogen](interiors/index.md).

## Exempel

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Svar

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Skriver du bara `ipl`, eller ett kommando med ett värde som saknas, visas användningsraden.
