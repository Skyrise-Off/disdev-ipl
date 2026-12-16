---
title: "Configuratie"
icon: "tool"
nav_order: 6
permalink: "/nl/configuration.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Configuratie

Niets te configureren: met het bestand `config.lua` zoals geleverd wordt elke interior van de normale wereld geladen met zijn standaardstijl. Het bestand is kort en van commentaar voorzien; pas het alleen aan als je iets anders wilt.

## Opties van config.lua

| Optie | Type | Standaard | Wat het doet |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Kaartcorrecties en plekken van de basisgame (Pillbox-ziekenhuis, FIB-lobby, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Elke GTA Online-interior die je game-build heeft (kantoren, clubhuizen, bunkers, nachtclubs...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, ver van de kaart (voor scènes). |
| `Config.Groups.cayoperico` | boolean | `false` | Het eiland Cayo Perico (verandert de oceaan, de minimap en de peds eromheen). |
| `Config.Interiors` | table `id = choices` | `{}` | Stijl, tint, varianten, opties of bord van een interior. Gecontroleerd bij de start: een foute waarde geeft een duidelijke melding en de fabriekswaarde blijft. |
| `Config.Disabled` | lijst van id's | `{}` | Interiors die nooit worden aangeraakt. Een eigen MLO op dezelfde plek wordt vanzelf herkend als de catalogus het archetype kent. |
| `Config.Persist` | boolean | `true` | Bewaar de keuzes die met het consolecommando of de API zijn gemaakt na een herstart (KVP van de resource, geen SQL). |
| `Config.Signage` | boolean | `true` | Toon de namen (organisatie, club) op de schermen die de game ervoor heeft. |

Elke interior hoort bij één groep; de pagina in de [catalogus](interiors/index.md) geeft de groep.

## Voorbeeld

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
Een plek vervangen door je MLO: schakel deze plek uit (zijn id in `Config.Disabled`). DisDev IPL laadt wat het spel in zijn normale staat laadt, ook het interieur van het Pillbox-ziekenhuis.

## Keuzes {#choices}

Dezelfde tabel met keuzes wordt gebruikt door `Config.Interiors`, het consolecommando en de API. Elk veld is optioneel; de namen staan op de interior-pagina.

| Veld | Vorm | Voorbeeld |
|---|---|---|
| `style` | één waarde uit de stijlen van de interior | `style = 'rich'` |
| `tint` | geheel getal van 0 tot het maximum van de hoofdtint | `tint = 3` |
| `tints` | `{ group = number }` voor interiors met meerdere tintgroepen | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` voor geen | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | tekst van maximaal 32 tekens, voor interiors met een bord | `sign = 'My Company'` |

Een keuze met één foute waarde wordt als geheel geweigerd: er wordt niets toegepast en de console toont de mogelijke waarden.

## Prioriteit

Van sterkste naar zwakste: lokale preview (`Preview`) > weergave van de speler (`SetPlayerView`) > globale status (API of console, bewaard na een herstart) > `Config.Interiors` > standaard van de catalogus.

Een stijl die met de console is ingesteld blijft dus sterker dan `config.lua` tot je `ipl reset <id>` typt.

## Debugtool

```cfg
setr disdev_ipl_debug true
```

Zet het commando `/ipldebug` aan om te testen (standaard uit). Zie [Debugtool](debug-tool.md). Er is geen andere convar.
