# Migracja z bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, autor: Bob74) daje jeden obiekt klienta na miejsce. disdev-ipl daje jedno id na wnętrze i to samo API dla wszystkich, o którym decyduje serwer.

## Kroki

1. W `server.cfg` usuń lub zakomentuj `ensure bob74_ipl` i dodaj `ensure disdev-ipl`. Nie uruchamiaj obu: walczą o te same wnętrza (disdev-ipl wypisuje ostrzeżenie, jeśli bob74_ipl jest uruchomiony).
2. Jeśli edytowałeś pliki bob74_ipl, aby zmienić style, ustaw te same style w `Config.Interiors` lub przez [komendę konsoli](console-command.md).
3. Jeśli zakomentowałeś miejsca, aby zachować własne MLO, dodaj ich id do `Config.Disabled` (zobacz [Konfiguracja](configuration.md)).
4. W swoich skryptach zastąp obiekty bob74_ipl eksportami disdev-ipl (tabela poniżej).

## Przed i po

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Nazwy stylów, opcji i wariantów są na stronie każdego wnętrza; wiele z nich zachowuje nazwy używane przez bob74_ipl (na przykład dziewięć stylów biura). Skrypt klienta, który potrzebuje tylko lokalnej zmiany, może użyć `Preview` (zobacz [API dla deweloperów](api.md)).

## Obiekty i id

Z bob74_ipl w wersji 2.7.1. Jeden obiekt bob74_ipl może obejmować kilka wnętrz disdev-ipl (na przykład trzy poziomy i warsztat garażu CEO).

@@BOB74_TABLE@@

@@WHY@@
