---
title: "Strona główna"
nav_order: 1
permalink: "/pl/"
cards_kinds:
  - title: "Gra podstawowa i fabuła"
    url: "/pl/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Poprawki mapy, sklepy, szpitale, domy z trybu fabularnego i North Yankton."
    badge: "62 wnętrz"
  - title: "Mieszkania i domy"
    url: "/pl/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Apartamenty, mieszkania High Life, penthouse’y, domy na palach i kryjówki."
    badge: "31 wnętrz"
  - title: "Jachty"
    url: "/pl/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Każdy prywatny jacht z GTA Online, z jego stylami i wyposażeniem."
    badge: "42 wnętrz"
  - title: "Biura i agencje"
    url: "/pl/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "Biura CEO, agencje, magazyny i miejsca z aktualizacji Money Fronts."
    badge: "26 wnętrz"
  - title: "Przestępcze interesy"
    url: "/pl/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Siedziby gangów motocyklowych, garaże, bunkry, hangary, warsztaty i laboratoria."
    badge: "51 wnętrz"
  - title: "Napady i bazy"
    url: "/pl/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Pokoje planowania napadów, obiekt Doomsday, skarbiec kasyna, Cayo Perico i Kortz Center."
    badge: "48 wnętrz"
  - title: "Kluby, arena i kasyno"
    url: "/pl/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Kluby nocne, arena z Arena War i Diamond Casino."
    badge: "10 wnętrz"
cards:
  - title: "Instalacja"
    url: "/pl/installation.html"
    placeholder: "basics"
    text: "Dwie minuty: jeden folder, jedna linia w server.cfg."
  - title: "Menu w grze"
    url: "/pl/menu.html"
    placeholder: "tool"
    text: "Menu /ipl: zmieniaj dowolne miejsce w grze, z obrazami."
  - title: "API dla deweloperów"
    url: "/pl/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Eksporty serwera i klienta, z przykładem w Lua do każdego."
  - title: "Narzędzie debugowania"
    url: "/pl/debug-tool.html"
    placeholder: "tutorial"
    text: "Sprawdzanie miejsc w grze: zrzut, punkt wejścia, teleportacja."
  - title: "Wnętrza"
    url: "/pl/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Każde wnętrze z id, współrzędnymi, stylami i entity setami."
    badge: "270"
  - title: "Migracja z bob74_ipl"
    url: "/pl/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Które id z disdev-ipl zastępuje każdy obiekt z bob74_ipl."
  - title: "Konfiguracja"
    url: "/pl/configuration.html"
    placeholder: "resource"
    text: "Opcjonalnie: grupy miejsc, style i miejsca, których nie ruszać."
  - title: "Komenda konsoli"
    url: "/pl/console-command.html"
    placeholder: "library"
    text: "Zmieniaj dowolne miejsce z konsoli serwera."
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Każde wnętrze i każdy stan mapy z GTA V i GTA Online w jednym darmowym zasobie FiveM. Dodaj go, a każde wnętrze normalnego świata zostanie załadowane z czystym stylem domyślnym. Jedno API serwera zmienia styl dowolnego wnętrza, a każdy gracz widzi to samo.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/pl/installation.html' | relative_url }}">Instalacja</a><a class="btn btn-outline" href="{{ '/pl/interiors/' | relative_url }}">Wnętrza</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>wnętrz</li><li><b>31</b>rodzin</li><li><b>14</b>języków</li><li><b>MIT</b>licencja</li></ul>
</div>

{: .warning }
Jeszcze nie przetestowano w grze. Wersja 1.0.0 nie została wydana: katalog i kod przechodzą testy offline, sprawdzenie w grze nastąpi przed pierwszym wydaniem.

- **270 wnętrz** w 31 rodzinach, od podstawowej gry do The Kortz Center Heist (build gry 3889).
- **Samodzielny**: działa z ESX, QBCore, Qbox, dowolnym innym frameworkiem lub bez żadnego. Bez bazy danych, bez zależności.
- **Synchronizowany przez serwer**: gracze dołączający później widzą te same style; widoki dla pojedynczych graczy dla skryptów domów.
- **Darmowy i open source** na licencji MIT, możliwy do użycia w płatnych skryptach.

## Przeglądaj według rodzaju miejsca

Siedem rodzajów miejsc, od podstawowej gry po najnowszą aktualizację GTA Online. Otwórz jeden, aby zobaczyć jego rodziny, a potem każde miejsce z id, stylami i kodem do skopiowania.

{% include cards.html items=page.cards_kinds %}

## Dokumentacja

{% include cards.html items=page.cards %}

## Instalacja w 2 minuty

Wrzuć folder `disdev-ipl` do folderu `resources`, a następnie w `server.cfg` (po usunięciu `ensure bob74_ipl` lub innego loadera IPL):

```cfg
ensure disdev-ipl
```

Szczegóły: [Instalacja](installation.md).

## Dlaczego DisDev IPL zamiast bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) autorstwa Bob74 to historyczny loader IPL dla FiveM i punkt odniesienia, który przeanalizowaliśmy miejsce po miejscu. DisDev IPL zachowuje to, co robi, i dodaje to, co poniżej. Liczby policzone w naszym katalogu i w bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Jak liczyliśmy |
|---|---:|---:|---|
| **Miejsca** | 172 | **270** (+98) | Wpisy naszego katalogu; dla bob74_ipl te, których źródła wskazują plik bob74_ipl (otwarte pull requesty nieliczone). |
| **Entity sety** | 870 | **1292** (+422) | Różne nazwy entity setów naszego katalogu; dla bob74_ipl te, które są też zapisane w jego plikach Lua. |
| **Nazwy IPL** | 369 | **629** (+260) | Różne nazwy IPL naszego katalogu; dla bob74_ipl te, które są też zapisane w jego plikach Lua. |
| **Jachty** | 2 | **44** (+42) | Miejsca z „yacht” w id; dla bob74_ipl te, które ładuje. |
| **Stany świata z fabuły** | 0 | **12** (+12) | Miejsca <code>world.state.*</code> (stany mapy ustawiane przez misje fabularne); dla bob74_ipl te, które ładuje. |

### Co dodaje DisDev IPL

- **Menu w grze `/ipl`**: każde miejsce ze zdjęciami z gry (galeria), panel na miejscu do zmian i kod do skopiowania do własnego skryptu.
- **Ustawienia zapisywane przez serwer**: to, co wybierzesz w menu, konsoli lub API, zostaje po restarcie, bez edycji plików.
- **Więcej miejsc**: prywatne jachty, Terrorbyte, Avenger, okręt podwodny, silos i IAA z Doomsday, posiadłość na Cayo Perico, arena i warsztat Arena War, zaplecze skoku na Diamond Casino, automaty w salonie gier, stany świata z fabuły.
- **Źródła z gry dla każdego miejsca**: każdy wpis podaje, skąd pochodzą jego dane (pliki i skrypty gry), a automatyczne kontrole (format katalogu, miejsca, testy offline) działają przy każdej zmianie.
- **Opcje tylko we właściwym stylu**: opcja, którą gra ma tylko w niektórych stylach, jest oferowana tylko w tych stylach.
- **Teleport na podłogę**: zmierzony punkt wejścia, a jeśli go nie ma, podłoga znaleziona pod miejscem.
- **Udokumentowane eksporty**: 9 eksportów serwera i 10 klienta, jedna forma dla wszystkich miejsc, każdy z sygnaturą i przykładem na stronie [API dla deweloperów](api.md).
- **Narzędzia debugowania**: `/ipldebug` z `dump` (stan każdego miejsca wokół ciebie), `entry` (pomiar punktu wejścia), `find` (najbliższy obiekt mapy danego modelu) i `pictures`.
- **Strona dokumentacji w 14 językach**; menu w grze po angielsku i francusku.

### Przejście z bob74_ipl w 2 minuty

W `server.cfg` usuń `ensure bob74_ipl` i dodaj `ensure disdev-ipl`: każde miejsce normalnego świata ładuje się z domyślnym stylem, nic więcej nie trzeba robić. Obiekty bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) nie mają kopii o tej samej nazwie: każdy odpowiada id z katalogu, a `SetStyle(id, choices)` zastępuje jego wywołania stylu. [Strona migracji](migrate-from-bob74.md) podaje id każdego obiektu.

## Linki

- Kod źródłowy i wydania: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Pomoc i nowości: [Discord](https://discord.gg/DrSNm7w7tP) (otwórz ticket)
- Wesprzyj darmowe zasoby: [Patreon](https://www.patreon.com/disdevoff)
- Więcej danych o GTA V dla deweloperów: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Informacja

DisDev IPL nie jest powiązany z Rockstar Games ani Take-Two Interactive, przez nie zatwierdzony, sponsorowany ani autoryzowany. Nie zawiera żadnego pliku gry: każdy IPL, wnętrze i entity set jest ładowany po nazwie z gry samego gracza. Obrazy nigdy nie są przechowywane na tej stronie; linki prowadzą do GTA Wiki.

<p class="dd-note-small">Ilustracje banera i kart zostały wygenerowane przez AI (ChatGPT): to nie jest grafika Rockstar. Obrazy są linkowane z GTA Wiki (jego teksty mają licencję CC BY-SA 3.0) i nigdy nie są przechowywane na tej stronie. Należą do Rockstar Games.</p>
