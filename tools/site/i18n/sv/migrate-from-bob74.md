# Byt från bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, av Bob74) ger ett klientobjekt per plats. disdev-ipl ger ett id per interiör och samma API för alla, bestämt av servern.

## Steg

1. Ta bort eller kommentera ut `ensure bob74_ipl` i `server.cfg` och lägg till `ensure disdev-ipl`. Kör inte båda: de bråkar om samma interiörer (disdev-ipl skriver en varning om bob74_ipl är startad).
2. Om du hade redigerat bob74_ipl-filer för att ändra stilar, sätt samma stilar i `Config.Interiors` eller med [konsolkommandot](console-command.md).
3. Om du hade kommenterat ut platser för att behålla en egen MLO, lägg till deras id:n i `Config.Disabled` (se [Konfiguration](configuration.md)).
4. Ersätt bob74_ipl-objekten i dina script med disdev-ipl:s exports (tabellen nedan).

## Före och efter

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Namn på stilar, alternativ och varianter finns på varje interiörsida; många behåller namnen från bob74_ipl (till exempel de nio kontorsstilarna). Ett klientscript som bara behöver en lokal ändring kan använda `Preview` (se [API för utvecklare](api.md)).

## Objekt och id:n

Från bob74_ipl version 2.7.1. Ett bob74_ipl-objekt kan täcka flera disdev-ipl-interiörer (till exempel de tre nivåerna och verkstaden i ett CEO-garage).

@@BOB74_TABLE@@

@@WHY@@
