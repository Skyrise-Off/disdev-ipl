---
title: "Konfigurace"
icon: "tool"
nav_order: 6
permalink: "/cs/configuration.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konfigurace

Není co konfigurovat: se souborem `config.lua` tak, jak je dodán, se každý interiér běžného světa načte s výchozím stylem. Soubor je krátký a okomentovaný; měň ho jen tehdy, když chceš něco jiného.

## Volby config.lua

| Volba | Typ | Výchozí | Co dělá |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Opravy mapy a místa ze základní hry (nemocnice Pillbox, hala FIB, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Každý interiér GTA Online, který tvůj build hry má (kanceláře, klubovny, bunkry, noční kluby...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, daleko od mapy (pro scény). |
| `Config.Groups.cayoperico` | boolean | `false` | Ostrov Cayo Perico (mění oceán, minimapu a pedy kolem něj). |
| `Config.Interiors` | table `id = choices` | `{}` | Styl, odstín, varianty, volby nebo nápis interiéru. Kontroluje se při startu: špatná hodnota vypíše jasnou zprávu a zůstane tovární hodnota. |
| `Config.Disabled` | list of ids | `{}` | Interiéry, kterých se nikdy nedotkneme. Vlastní MLO na stejném místě se už rozpozná samo, pokud katalog zná archetyp. |
| `Config.Persist` | boolean | `true` | Uchová volby provedené příkazem konzole nebo přes API i po restartu (KVP resourcu, bez SQL). |
| `Config.Signage` | boolean | `true` | Zobrazí názvy (organizace, klubu) na obrazovkách, které pro ně hra má. |

Každý interiér patří do jedné skupiny; skupinu uvádí jeho stránka v [katalogu](interiors/index.md).

## Příklad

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
Nahrazení místa vlastním MLO: vypni toto místo (jeho id do `Config.Disabled`). DisDev IPL načítá to, co hra načítá v běžném stavu, včetně interiéru nemocnice Pillbox.

## Volby {#choices}

Stejná tabulka voleb se používá v `Config.Interiors`, v příkazu konzole i v API. Každé pole je nepovinné; názvy pocházejí ze stránky interiéru.

| Pole | Tvar | Příklad |
|---|---|---|
| `style` | jedna z hodnot stylů interiéru | `style = 'rich'` |
| `tint` | celé číslo od 0 do maxima hlavního odstínu | `tint = 3` |
| `tints` | `{ group = number }` pro interiéry s více skupinami odstínů | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` pro žádnou | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | text o nejvýše 32 znacích, pro interiéry s nápisem | `sign = 'My Company'` |

Volba s jednou špatnou hodnotou se odmítne celá: nic se nepoužije a konzole vypíše možné hodnoty.

## Priorita

Od nejsilnější po nejslabší: místní náhled (`Preview`) > pohled hráče (`SetPlayerView`) > globální stav (API nebo konzole, uchovaný po restartu) > `Config.Interiors` > výchozí hodnota katalogu.

Styl nastavený z konzole je tedy silnější než `config.lua`, dokud nezadáš `ipl reset <id>`.

## Ladicí nástroj

```cfg
setr disdev_ipl_debug true
```

Zapne příkaz `/ipldebug` pro testování (ve výchozím stavu vypnuto). Viz [Ladicí nástroj](debug-tool.md). Žádný jiný convar neexistuje.
