---
title: "Instalacja"
nav_order: 2
permalink: "/pl/installation.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Instalacja

{: .warning }
Jeszcze nie przetestowano w grze. Te kroki opisują wersję 1.0.0, która nie została jeszcze wydana.

## Wymagania

- Serwer FiveM (FXServer). Nie potrzeba frameworka, bazy danych ani innego zasobu.
- Dostępne wnętrza zależą od buildu gry na Twoim serwerze, ustawianego przez `sv_enforceGameBuild` w `server.cfg`. Strona każdego wnętrza podaje jego minimalny build; build 3889 daje pełny katalog. Zobacz [komendy serwera FiveM](https://docs.fivem.net/docs/server-manual/server-commands/).

## Kroki

1. Pobierz najnowsze wydanie z [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Skopiuj folder `disdev-ipl` (ten, w którym jest `fxmanifest.lua`) do folderu `resources`.
3. Zatrzymaj każdy inny loader IPL: usuń lub zakomentuj `ensure bob74_ipl` (dwa loadery IPL walczą o te same wnętrza).
4. Dodaj tę linię do `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Uruchom serwer. Konsola wypisze jedną linię podsumowania, na przykład:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Na niższym buildzie linia podaje, ile wnętrz wymaga nowszego buildu, na przykład `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Nic więcej do zrobienia: każde wnętrze normalnego świata jest załadowane ze swoim stylem domyślnym. Liczby powyżej są przykładami; Twoje zależą od buildu.

## Sprawdzenie

Wpisz `ipl info` w konsoli serwera: wersja, build gry, liczba aktywnych wnętrz, pominięte wnętrza z powodem oraz inne uruchomione zasoby IPL. Zobacz [Komenda konsoli](console-command.md).

## Daj komendę swojej ekipie

Konsola serwera zawsze może używać `ipl`. Aby grupa graczy mogła jej używać z konsoli F8, dodaj regułę ACE do `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Aktualizacja

Zastąp folder `disdev-ipl` nowym i zrestartuj zasób. Wybory zrobione komendą konsoli lub przez API są zapisane w KVP zasobu i zostają (zobacz `Config.Persist` w [Konfiguracji](configuration.md)).

## Odinstalowanie

Wpisz `ipl reset all` w konsoli serwera, aby usunąć zapisane wybory, a potem usuń `ensure disdev-ipl`.
