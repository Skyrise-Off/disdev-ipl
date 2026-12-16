# Skift fra bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, af Bob74) giver ét klientobjekt pr. sted. disdev-ipl giver ét id pr. interiør og det samme API til dem alle, bestemt af serveren.

## Trin

1. Fjern eller kommenter `ensure bob74_ipl` ud i `server.cfg`, og tilføj `ensure disdev-ipl`. Kør ikke begge: de kæmper om de samme interiører (disdev-ipl skriver en advarsel, hvis bob74_ipl er startet).
2. Hvis du havde redigeret bob74_ipl-filer for at ændre stilarter, så sæt de samme stilarter i `Config.Interiors` eller med [konsolkommandoen](console-command.md).
3. Hvis du havde kommenteret steder ud for at beholde en egen MLO, så tilføj deres id'er til `Config.Disabled` (se [Konfiguration](configuration.md)).
4. Erstat bob74_ipl-objekterne i dine scripts med disdev-ipl's exports (tabellen nedenfor).

## Før og efter

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Navne på stilarter, indstillinger og varianter står på hver interiørside; mange beholder de navne, bob74_ipl bruger (for eksempel de ni kontorstilarter). Et klientscript, der kun har brug for en lokal ændring, kan bruge `Preview` (se [API til udviklere](api.md)).

## Objekter og id'er

Fra bob74_ipl version 2.7.1. Ét bob74_ipl-objekt kan dække flere disdev-ipl-interiører (for eksempel de tre niveauer og værkstedet i en CEO-garage).

@@BOB74_TABLE@@

@@WHY@@
