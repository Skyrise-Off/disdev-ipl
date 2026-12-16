---
title: "Konfiguracja"
icon: "tool"
nav_order: 4
permalink: "/pl/configuration.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konfiguracja

Nic nie trzeba konfigurować: z plikiem `config.lua` w takiej postaci, jak w paczce, każde wnętrze normalnego świata jest ładowane ze stylem domyślnym. Plik jest krótki i skomentowany; zmieniaj go tylko, jeśli chcesz czegoś innego.

## Opcje config.lua

| Opcja | Typ | Domyślnie | Co robi |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Poprawki mapy i miejsca z podstawowej gry (szpital Pillbox, lobby FIB, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Każde wnętrze GTA Online, które ma Twój build gry (biura, siedziby klubów, bunkry, kluby nocne...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, daleko od mapy (do scen). |
| `Config.Groups.cayoperico` | boolean | `false` | Wyspa Cayo Perico (zmienia ocean, minimapę i pedy wokół niej). |
| `Config.Interiors` | table `id = choices` | `{}` | Styl, odcień, warianty, opcje lub szyld wnętrza. Sprawdzane na starcie: zła wartość wypisuje czytelny komunikat, a wartość fabryczna zostaje. |
| `Config.Disabled` | list of ids | `{}` | Wnętrza nigdy nieruszane. Własne MLO w tym samym miejscu jest już wykrywane samo, gdy katalog zna archetyp. |
| `Config.Persist` | boolean | `true` | Zachowuje wybory zrobione komendą konsoli lub przez API po restarcie (KVP zasobu, bez SQL). |
| `Config.Signage` | boolean | `true` | Pokazuje nazwy (organizacji, klubu) na ekranach, które gra do tego przewiduje. |

Każde wnętrze należy do jednej grupy; jego strona w [katalogu](interiors/index.md) podaje grupę.

## Przykład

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
Zastąpienie miejsca własnym MLO: wyłącz to miejsce (jego id w `Config.Disabled`). DisDev IPL ładuje to, co gra ładuje w normalnym stanie, łącznie z wnętrzem szpitala Pillbox.

## Wybory {#choices}

Ta sama tabela wyborów jest używana przez `Config.Interiors`, komendę konsoli i API. Każde pole jest opcjonalne; nazwy pochodzą ze strony wnętrza.

| Pole | Postać | Przykład |
|---|---|---|
| `style` | jedna z wartości stylów wnętrza | `style = 'rich'` |
| `tint` | liczba całkowita od 0 do maksimum głównego odcienia | `tint = 3` |
| `tints` | `{ group = number }` dla wnętrz z kilkoma grupami odcieni | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` dla braku | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | tekst do 32 znaków, dla wnętrz z szyldem | `sign = 'My Company'` |

Wybór z jedną błędną wartością jest odrzucany w całości: nic nie jest stosowane, a konsola wypisuje możliwe wartości.

## Priorytet

Od najsilniejszego do najsłabszego: podgląd lokalny (`Preview`) > widok gracza (`SetPlayerView`) > stan globalny (API lub konsola, zachowany po restarcie) > `Config.Interiors` > domyślna wartość katalogu.

Styl ustawiony z konsoli jest więc silniejszy niż `config.lua`, dopóki nie wpiszesz `ipl reset <id>`.

## Narzędzie debugowania

```cfg
setr disdev_ipl_debug true
```

Włącza komendę `/ipldebug` do testów (domyślnie wyłączona). Zobacz [Narzędzie debugowania](debug-tool.md). Nie ma żadnego innego convara.
