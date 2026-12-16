---
title: "Menu w grze"
nav_order: 3
permalink: "/pl/menu.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menu w grze `/ipl`

{: .warning }
Menu i miejsca z kilku rodzin sprawdzono w grze, ale nie wszystkie 270.

Wpisz `/ipl` w grze, aby otworzyć menu. Wyświetla każde miejsce katalogu z obrazami z gry i pozwala je zmienić. To, co wybierzesz, obowiązuje wszystkich graczy i zostaje po restarcie (`Config.Persist`). Menu jest po angielsku i francusku i podąża za językiem gry.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Menu w testowym renderze w przeglądarce: obrazy z gry istnieją tylko w grze, tu są zastępcze.</figcaption></figure>

{: .note }
Kto może z niego korzystać: gracze z ACE `command.ipl`, tym samym, który daje dostęp do [polecenia konsoli](console-command.md) w konsoli F8.

## Co możesz zrobić

- **Znaleźć miejsce**: wybierz rodzinę po lewej albo wpisz w pole wyszukiwania. Filtr „Modified” pokazuje miejsca, które różnią się od ustawienia w `config.lua`.
- **Zobaczyć przed wyborem**: każdy styl, wariant i opcja pokazuje obraz ze strony gry, jeśli gra go ma.
- **Zmienić**: włącz lub wyłącz miejsce, wybierz styl, odcień, wariant lub opcję albo wpisz nazwę widoczną na szyldzie. Zmiana działa od razu dla wszystkich graczy.
- **Brak przełącznika w niektórych miejscach**: gra zawsze ma te pomieszczenia na mapie, więc menu pokazuje tylko ich opcje. Gdy pomieszczenie zostaje po wyłączeniu miejsca albo gdy inne miejsce trzyma załadowaną jego część, menu o tym informuje.
- **Cofnąć**: „Undo” po zmianie, „Reset” dla jednego miejsca, „Reset all” dla wszystkich miejsc.
- **Edytować na miejscu**: gdy stoisz w miejscu, „Edit on the spot” otwiera mały panel z boku ekranu. Idziesz dalej; klawisz F3 (do zmiany w ustawieniach klawiszy FiveM) przełącza między myszą a grą.
- **Skopiować kod**: część „Code” zapisuje twoje wybory jako linie do `config.lua`, jako skrypt serwera albo natywki dla skryptu klienta, gotowe do wklejenia.
- **Przejść tam**: teleportuje cię do miejsca, tylko dla adminów, którzy mogą używać [narzędzia debugowania](debug-tool.md).
