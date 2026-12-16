# Přechod z bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, autor Bob74) dává jeden klientský objekt na místo. disdev-ipl dává jedno id na interiér a stejné API pro všechny, o kterém rozhoduje server.

## Kroky

1. V `server.cfg` odstraň nebo zakomentuj `ensure bob74_ipl` a přidej `ensure disdev-ipl`. Nespouštěj oba: bojují o stejné interiéry (disdev-ipl vypíše varování, pokud je bob74_ipl spuštěn).
2. Pokud jsi upravoval soubory bob74_ipl kvůli změně stylů, nastav stejné styly v `Config.Interiors` nebo přes [příkaz konzole](console-command.md).
3. Pokud jsi zakomentoval místa kvůli vlastnímu MLO, přidej jejich id do `Config.Disabled` (viz [Konfigurace](configuration.md)).
4. Ve svých skriptech nahraď objekty bob74_ipl exporty disdev-ipl (tabulka níže).

## Před a po

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Názvy stylů, voleb a variant jsou na stránce každého interiéru; mnohé zachovávají názvy z bob74_ipl (například devět stylů kanceláře). Klientský skript, který potřebuje jen lokální změnu, může použít `Preview` (viz [API pro vývojáře](api.md)).

## Objekty a id

Z bob74_ipl verze 2.7.1. Jeden objekt bob74_ipl může pokrývat několik interiérů disdev-ipl (například tři patra a dílnu garáže CEO).

@@BOB74_TABLE@@

@@WHY@@
