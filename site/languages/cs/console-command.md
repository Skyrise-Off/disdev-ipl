---
title: "Příkaz konzole"
icon: "list-details"
nav_order: 5
permalink: "/cs/console-command.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Příkaz konzole `ipl`

Jeden příkaz serveru změní libovolný interiér pro každého hráče. Změny zůstanou i po restartu (`Config.Persist`). Každý příkaz zkontroluje své hodnoty a odpoví jedním řádkem: úspěch, nebo chyba s možnými hodnotami.

Kdo ho může používat: konzole serveru vždy; hráči jen s ACE `command.ipl` (odpověď dostanou v konzoli F8):

```cfg
add_ace group.admin command.ipl allow
```

## Příkazy

| Příkaz | Co dělá |
|---|---|
| `ipl info` | Verze, build hry, Legacy nebo Enhanced, počet aktivních interiérů, přeskočené interiéry s důvodem, další spuštěné resourcy IPL, chyby katalogu. |
| `ipl list [family]` | Každé id interiéru s jeho stavem (`on`, `off` nebo důvod přeskočení) a aktuálním stylem. |
| `ipl style <id> <style>` | Nastaví styl. |
| `ipl tint <id> <n>` | Nastaví hlavní odstín. |
| `ipl tint <id> <group> <n>` | Nastaví jednu skupinu odstínů. |
| `ipl variant <id> <group> <value>` | Nastaví variantu; `none` znamená žádnou hodnotu. |
| `ipl option <id> <option> on` | Zapne volbu (`off` ji vypne). |
| `ipl enable <id>` / `ipl disable <id>` | Načte nebo uvolní interiér. |
| `ipl reset <id>` | Vrátí interiér na výchozí stav (`config.lua`, potom katalog). |
| `ipl reset all` | Odstraní každou změnu provedenou konzolí nebo API. |

Id, styly, skupiny a volby jsou na stránce každého interiéru v [katalogu](interiors/index.md).

## Příklady

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Odpovědi

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Samotné `ipl` nebo příkaz s chybějící hodnotou vypíše řádek s použitím.
