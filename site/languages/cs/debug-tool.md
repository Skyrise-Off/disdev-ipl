---
title: "Ladicí nástroj"
icon: "target"
nav_order: 7
permalink: "/cs/debug-tool.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Ladicí nástroj

Malý nástroj ve hře ke kontrole interiérů: v jakém interiéru jsi, které entity sety jsou aktivní, a teleport z jednoho interiéru katalogu do dalšího. Ve výchozím stavu je vypnutý a když je vypnutý, nic nestojí: příkaz jen odpoví, že je vypnutý, a neběží žádné vlákno.

## Zapnutí

V `server.cfg` nebo v konzoli serveru (`setr` pošle hodnotu hráčům):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Znovu ho vypneš přes `setr disdev_ipl_debug false`. Na ostrém serveru ho nech vypnutý: každý hráč by mohl použít teleport.

## Příkazy

| Příkaz | Co dělá |
|---|---|
| `/ipldebug` | Zobrazí nebo skryje panel. |
| `/ipldebug next` | Teleportuje do dalšího interiéru katalogu dostupného na tvém buildu. |
| `/ipldebug prev` | Teleportuje do předchozího. |
| `/ipldebug tp <id>` | Teleportuje do jednoho interiéru, například `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Vypíše řádek `entry` místa, ve kterém stojíš, s tvou polohou a směrem, abys zaznamenal jeho vstupní bod. |
| `/ipldebug find <model> [radius]` | Vypíše do konzole F8 značky `hideModel:` a `object:` nejbližšího objektu mapy daného modelu (poloměr výchozí 30 m, nejvýš 200 m). Jen objekty (dveře, propy), ne pevné budovy. |
| `/ipldebug dump` | Pošle do konzole serveru stav každého místa kolem tebe tak, jak ho vidí hra: interiéry, entity sety, IPL, timecycly, objekty. |
| `/ipldebug pictures [family]` | Zkontroluje každý obrázek menu a pak otevře prohlížeč. Napsáno znovu: zavře ho. |

Teleport vede na změřený vstupní bod místa; jinak na kandidátní bod ze souborů hry, pokud je pod ním podlaha; jinak na podlahu nalezenou na jeho souřadnicích.

## Panel

- build hry a platforma (Legacy nebo Enhanced);
- `outside` s tvou pozicí, nebo handle interiéru a hash jeho názvu;
- id a název z katalogu, nebo `not in the catalogue`;
- očekávaný archetyp, s `DIFFERENT (custom MLO?)`, když interiér nalezený na tomto místě není ten ze hry;
- entity sety tohoto interiéru, které jsou právě aktivní;
- aktuální styl a odstín a zda je interiér připraven.

## Nahlásit problém

Našel jsi díru v podlaze, prázdný nebo tmavý interiér nebo špatný výchozí styl? Otevři issue na [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) s id, buildem hry a tím, co panel ukazuje.
