---
title: "FAQ"
icon: "book"
nav_order: 10
permalink: "/pl/faq.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FAQ

## Czy działa z ESX, QBCore lub Qbox?

Tak. disdev-ipl nie wywołuje żadnego frameworka ani inwentarza. Działa tak samo z dowolnym frameworkiem lub bez żadnego.

## Czy był testowany w grze?

Częściowo. Menu i miejsca z kilku rodzin sprawdzono w grze, ale nie każde miejsce. Katalog i kod przechodzą też testy offline. Jeśli wnętrze sprawdzono osobno, jego strona pokazuje build.

## Czy mogę zostawić bob74_ipl?

Nie, uruchamiaj tylko jeden loader IPL: dwa loadery walczą o te same wnętrza. disdev-ipl wypisuje ostrzeżenie, gdy bob74_ipl (lub inny znany zasób IPL) jest uruchomiony. Zobacz [Migracja z bob74_ipl](migrate-from-bob74.md).

## Mój serwer ma własne MLO w tym samym miejscu co wnętrze

Gdy katalog zna archetyp wnętrza, każdy klient porównuje go z wnętrzem znalezionym w tym miejscu i zostawia nietknięte to, które jest inne. Wiele wpisów nie ma jeszcze zapisanego archetypu (ich strona o tym mówi): dla nich dodaj id do `Config.Disabled`. Zobacz [Konfiguracja](configuration.md).

## Na moim serwerze brakuje wnętrza

Wpisz `ipl info` w konsoli serwera: pominięte wnętrza są wymienione z powodem. Najczęstszy to build gry: podnieś `sv_enforceGameBuild` do minimalnego buildu podanego na stronie wnętrza.

## Czy zawiera pliki gry?

Nie. Każdy IPL, wnętrze i entity set jest ładowany po nazwie z gry samego gracza. Nazwy IPL i entity setów są faktami z gry.

## Ile kosztuje po stronie klienta?

Zasób jest zaprojektowany na 0.00 ms w spoczynku: entity sety, odcienie i szyldy są stosowane tylko wtedy, gdy gracz zbliża się do wnętrza. Nie zmierzono tego jeszcze w grze.

## Czy gracz może zmienić to, co widzą inni?

Nie. Wspólny stan zapisuje tylko serwer (działa z `sv_stateBagStrictMode true`), a klienci nie mają żadnego eventu sieciowego. Gracz zawsze może zmienić to, co pokazuje jego własna gra, co nie wpływa na nikogo innego.

## Jak załadować Cayo Perico lub North Yankton?

Ustaw `Config.Groups.cayoperico = true` lub `Config.Groups.northyankton = true` w `config.lua`. Oba są domyślnie wyłączone, bo zmieniają mapę daleko poza jednym wnętrzem.

## Jak cofnąć każdą zmianę zrobioną z konsoli?

Wpisz `ipl reset all` w konsoli serwera.

## Czy działa na GTA V Enhanced?

Zasób wykrywa Enhanced i pomija zawartość tylko dla Enhanced na Legacy. Enhanced działa wyłącznie na najnowszym buildzie, więc dostępny jest tam pełny katalog. Nie przetestowano go jeszcze na Enhanced.

## Czy mogę go użyć w płatnym skrypcie?

Tak. Licencja MIT na to pozwala; zachowaj informację o licencji. Twój skrypt może sprawdzić `GetResourceState('disdev-ipl') == 'started'` przed wywołaniem eksportów.

## Gdzie uzyskać pomoc?

Na [Discordzie DisDev](https://discord.gg/DrSNm7w7tP) (otwórz ticket) lub przez issue na [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
