---
title: "Konfiguration"
icon: "tool"
nav_order: 6
permalink: "/da/configuration.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konfiguration

Intet at konfigurere: med filen `config.lua` som den leveres indlæses hver interiør i den normale verden med sin standardstil. Filen er kort og kommenteret; ændr den kun, hvis du vil have noget andet.

## Indstillinger i config.lua

| Indstilling | Type | Standard | Hvad den gør |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Kortrettelser og steder i basisspillet (Pillbox hospital, FIB lobby, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Hver GTA Online-interiør, som din spilbuild har (kontorer, klubhuse, bunkere, natklubber...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, langt fra kortet (til scener). |
| `Config.Groups.cayoperico` | boolean | `false` | Øen Cayo Perico (ændrer havet, minikortet og peds omkring den). |
| `Config.Interiors` | table `id = choices` | `{}` | Stil, farvetone, varianter, indstillinger eller skilt for en interiør. Kontrolleres ved start: en forkert værdi giver en tydelig besked, og fabriksværdien bevares. |
| `Config.Disabled` | liste af id'er | `{}` | Interiører, der aldrig røres. En egen MLO på samme sted registreres allerede af sig selv, når kataloget kender archetypen. |
| `Config.Persist` | boolean | `true` | Bevar valg foretaget med konsolkommandoen eller API'et efter en genstart (ressourcens KVP, ingen SQL). |
| `Config.Signage` | boolean | `true` | Vis navnene (organisation, klub) på de skærme, som spillet har til dem. |

Hver interiør tilhører en gruppe; dens side i [kataloget](interiors/index.md) angiver gruppen.

## Eksempel

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Erstat et sted med din MLO: deaktivér stedet (dets id i `Config.Disabled`). DisDev IPL indlæser det, spillet indlæser i sin normale tilstand, også interiøret i Pillbox-hospitalet.

## Valg {#choices}

Den samme tabel med valg bruges af `Config.Interiors`, konsolkommandoen og API'et. Hvert felt er valgfrit; navnene kommer fra interiørens side.

| Felt | Form | Eksempel |
|---|---|---|
| `style` | én værdi blandt interiørens stilarter | `style = 'rich'` |
| `tint` | helt tal fra 0 til maksimum for hovedfarvetonen | `tint = 3` |
| `tints` | `{ group = number }` for interiører med flere farvetonegrupper | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` for ingen | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | tekst på højst 32 tegn, til interiører med et skilt | `sign = 'My Company'` |

Et valg med én forkert værdi afvises som helhed: intet anvendes, og konsollen viser de mulige værdier.

## Prioritet

Fra stærkest til svagest: lokal forhåndsvisning (`Preview`) > spillervisning (`SetPlayerView`) > global tilstand (API eller konsol, bevares efter en genstart) > `Config.Interiors` > katalogets standard.

Så en stil sat med konsollen er stærkere end `config.lua`, indtil du skriver `ipl reset <id>`.

## Fejlfindingsværktøj

```cfg
setr disdev_ipl_debug true
```

Slår kommandoen `/ipldebug` til til test (slået fra som standard). Se [Fejlfindingsværktøj](debug-tool.md). Der er ingen anden convar.
