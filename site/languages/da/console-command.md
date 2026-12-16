---
title: "Konsolkommando"
icon: "list-details"
nav_order: 7
permalink: "/da/console-command.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konsolkommando `ipl`

Én serverkommando ændrer enhver interiør for alle spillere. Ændringerne bevares efter en genstart (`Config.Persist`). Hver kommando kontrollerer sine værdier og svarer med én linje: succes, eller fejlen med de mulige værdier.

Hvem der kan bruge den: serverkonsollen altid; spillere kun med ACE `command.ipl` (de får svaret i deres F8-konsol):

```cfg
add_ace group.admin command.ipl allow
```

## Kommandoer

| Kommando | Hvad den gør |
|---|---|
| `ipl info` | Version, spilbuild, Legacy eller Enhanced, antal aktive interiører, sprunget-over interiører med årsag, andre IPL-ressourcer der kører, katalogfejl. |
| `ipl list [family]` | Hvert interiør-id med sin tilstand (`on`, `off` eller årsagen til, at den springes over) og sin nuværende stil. |
| `ipl style <id> <style>` | Sætter stilen. |
| `ipl tint <id> <n>` | Sætter hovedfarvetonen. |
| `ipl tint <id> <group> <n>` | Sætter én farvetonegruppe. |
| `ipl variant <id> <group> <value>` | Sætter en variant; `none` for ingen værdi. |
| `ipl option <id> <option> on` | Slår en indstilling til (`off` for at slå den fra). |
| `ipl enable <id>` / `ipl disable <id>` | Indlæser eller frigiver en interiør. |
| `ipl reset <id>` | Sætter en interiør tilbage til sin standard (`config.lua`, derefter kataloget). |
| `ipl reset all` | Fjerner alle ændringer foretaget med konsollen eller API'et. |

Id'er, stilarter, grupper og indstillinger står på hver interiørside i [kataloget](interiors/index.md).

## Eksempler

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

Skriver du bare `ipl`, eller en kommando med en manglende værdi, vises brugslinjen.
