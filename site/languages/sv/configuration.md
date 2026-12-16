---
title: "Konfiguration"
icon: "tool"
nav_order: 4
permalink: "/sv/configuration.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konfiguration

Inget att konfigurera: med filen `config.lua` som den levereras laddas varje interiör i den vanliga världen med sin standardstil. Filen är kort och kommenterad; ändra den bara om du vill ha något annat.

## Alternativ i config.lua

| Alternativ | Typ | Standard | Vad det gör |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Kartfixar och platser i basspelet (Pillbox hospital, FIB lobby, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Varje GTA Online-interiör som din spelbuild har (kontor, klubbhus, bunkrar, nattklubbar...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, långt från kartan (för scener). |
| `Config.Groups.cayoperico` | boolean | `false` | Ön Cayo Perico (ändrar havet, minikartan och pedarna runt den). |
| `Config.Interiors` | table `id = choices` | `{}` | Stil, nyans, varianter, alternativ eller skylt för en interiör. Kontrolleras vid start: ett felaktigt värde ger ett tydligt meddelande och fabriksvärdet behålls. |
| `Config.Disabled` | lista med id:n | `{}` | Interiörer som aldrig rörs. En egen MLO på samma plats upptäcks redan av sig själv när katalogen känner till archetypen. |
| `Config.Persist` | boolean | `true` | Behåll val gjorda med konsolkommandot eller API:et efter en omstart (resursens KVP, ingen SQL). |
| `Config.Signage` | boolean | `true` | Visa namnen (organisation, klubb) på de skärmar som spelet har för dem. |

Varje interiör tillhör en grupp; dess sida i [katalogen](interiors/index.md) anger gruppen.

## Exempel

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
Ersätt en plats med din MLO: inaktivera platsen (dess id i `Config.Disabled`). DisDev IPL laddar det som spelet laddar i sitt normala läge, även interiören i Pillbox-sjukhuset.

## Val {#choices}

Samma tabell med val används av `Config.Interiors`, konsolkommandot och API:et. Varje fält är valfritt; namnen kommer från interiörens sida.

| Fält | Form | Exempel |
|---|---|---|
| `style` | ett av interiörens stilvärden | `style = 'rich'` |
| `tint` | heltal från 0 till maxvärdet för huvudnyansen | `tint = 3` |
| `tints` | `{ group = number }` för interiörer med flera nyansgrupper | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` för ingen | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | text på högst 32 tecken, för interiörer med skylt | `sign = 'My Company'` |

Ett val med ett felaktigt värde nekas i sin helhet: inget tillämpas och konsolen listar de möjliga värdena.

## Prioritet

Från starkast till svagast: lokal förhandsvisning (`Preview`) > spelarvy (`SetPlayerView`) > globalt tillstånd (API eller konsol, sparas efter en omstart) > `Config.Interiors` > katalogens standard.

Alltså är en stil som satts med konsolen starkare än `config.lua` tills du skriver `ipl reset <id>`.

## Felsökningsverktyg

```cfg
setr disdev_ipl_debug true
```

Slår på kommandot `/ipldebug` för tester (avstängt som standard). Se [Felsökningsverktyg](debug-tool.md). Det finns ingen annan convar.
