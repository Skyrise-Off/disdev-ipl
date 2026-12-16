---
title: "Komenda konsoli"
icon: "list-details"
nav_order: 7
permalink: "/pl/console-command.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Komenda konsoli `ipl`

Jedna komenda serwera zmienia dowolne wnętrze dla każdego gracza. Zmiany zostają po restarcie (`Config.Persist`). Każda komenda sprawdza swoje wartości i odpowiada jedną linią: sukces albo błąd z możliwymi wartościami.

Kto może jej używać: konsola serwera zawsze; gracze tylko z ACE `command.ipl` (odpowiedź dostają w konsoli F8):

```cfg
add_ace group.admin command.ipl allow
```

## Komendy

| Komenda | Co robi |
|---|---|
| `ipl info` | Wersja, build gry, Legacy lub Enhanced, liczba aktywnych wnętrz, pominięte wnętrza z powodem, inne uruchomione zasoby IPL, błędy katalogu. |
| `ipl list [family]` | Każde id wnętrza z jego stanem (`on`, `off` lub powód pominięcia) i bieżącym stylem. |
| `ipl style <id> <style>` | Ustawia styl. |
| `ipl tint <id> <n>` | Ustawia główny odcień. |
| `ipl tint <id> <group> <n>` | Ustawia jedną grupę odcieni. |
| `ipl variant <id> <group> <value>` | Ustawia wariant; `none` oznacza brak wartości. |
| `ipl option <id> <option> on` | Włącza opcję (`off`, aby ją wyłączyć). |
| `ipl enable <id>` / `ipl disable <id>` | Ładuje lub wyładowuje wnętrze. |
| `ipl reset <id>` | Przywraca wnętrze do wartości domyślnej (`config.lua`, potem katalog). |
| `ipl reset all` | Usuwa każdą zmianę zrobioną przez konsolę lub API. |

Id, style, grupy i opcje są na stronie każdego wnętrza w [katalogu](interiors/index.md).

## Przykłady

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Odpowiedzi

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Wpisanie samego `ipl` albo komendy z brakującą wartością wypisuje linię z użyciem.
