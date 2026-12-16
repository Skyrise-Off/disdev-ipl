---
title: "Narzędzie debugowania"
icon: "target"
nav_order: 7
permalink: "/pl/debug-tool.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Narzędzie debugowania

Małe narzędzie w grze do sprawdzania wnętrz: w jakim wnętrzu jesteś, które entity sety są aktywne oraz teleport z jednego wnętrza katalogu do następnego. Jest domyślnie wyłączone i nic nie kosztuje, gdy jest wyłączone: komenda tylko odpowiada, że jest wyłączona, i nie działa żaden wątek.

## Włączenie

W `server.cfg` lub w konsoli serwera (`setr` wysyła wartość do graczy):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Wyłączysz je z powrotem przez `setr disdev_ipl_debug false`. Trzymaj je wyłączone na działającym serwerze: każdy gracz mógłby użyć teleportu.

## Komendy

| Komenda | Co robi |
|---|---|
| `/ipldebug` | Pokazuje lub ukrywa panel. |
| `/ipldebug next` | Teleportuje do następnego wnętrza katalogu dostępnego na Twoim buildzie. |
| `/ipldebug prev` | Teleportuje do poprzedniego. |
| `/ipldebug tp <id>` | Teleportuje do jednego wnętrza, na przykład `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Wypisuje linię `entry` miejsca, w którym stoisz, z twoją pozycją i kierunkiem, aby zapisać jego punkt wejścia. |
| `/ipldebug find <model> [radius]` | Wypisuje w konsoli F8 tagi `hideModel:` i `object:` najbliższego obiektu mapy tego modelu (promień domyślnie 30 m, najwyżej 200 m). Tylko obiekty (drzwi, propy), nie stałe budynki. |
| `/ipldebug dump` | Wysyła do konsoli serwera stan każdego miejsca wokół ciebie tak, jak widzi go gra: wnętrza, entity sety, IPL, timecycle, obiekty. |
| `/ipldebug pictures [family]` | Sprawdza każde zdjęcie menu, a potem otwiera przeglądarkę. Wpisane ponownie: zamyka ją. |

Teleport prowadzi do zmierzonego punktu wejścia miejsca; jeśli go nie ma, do punktu kandydującego z plików gry, gdy pod nim jest podłoga; w przeciwnym razie do podłogi znalezionej na jego współrzędnych.

## Panel

- build gry i platforma (Legacy lub Enhanced);
- `outside` z Twoją pozycją albo uchwyt wnętrza i jego hash nazwy;
- id i nazwa z katalogu albo `not in the catalogue`;
- oczekiwany archetyp, z `DIFFERENT (custom MLO?)`, gdy znalezione tu wnętrze nie jest tym z gry;
- entity sety tego wnętrza, które są teraz aktywne;
- bieżący styl i odcień oraz informacja, czy wnętrze jest gotowe.

## Zgłoś problem

Znalazłeś dziurę w podłodze, puste lub ciemne wnętrze albo zły styl domyślny? Otwórz issue na [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) z id, buildem gry i tym, co pokazuje panel.
