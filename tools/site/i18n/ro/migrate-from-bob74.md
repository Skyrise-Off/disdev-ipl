# Migrare de la bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, de Bob74) oferă un obiect client pentru fiecare loc. disdev-ipl oferă un id pentru fiecare interior și același API pentru toate, decis de server.

## Pași

1. În `server.cfg`, scoate sau comentează `ensure bob74_ipl` și adaugă `ensure disdev-ipl`. Nu le rula pe amândouă: se luptă pentru aceleași interioare (disdev-ipl afișează un avertisment dacă bob74_ipl este pornit).
2. Dacă ai editat fișierele bob74_ipl ca să schimbi stiluri, setează aceleași stiluri în `Config.Interiors` sau cu [comanda de consolă](console-command.md).
3. Dacă ai comentat locuri ca să păstrezi un MLO custom, adaugă id-urile lor în `Config.Disabled` (vezi [Configurare](configuration.md)).
4. În script-urile tale, înlocuiește obiectele bob74_ipl cu export-urile disdev-ipl (tabelul de mai jos).

## Înainte și după

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Numele stilurilor, opțiunilor și variantelor sunt pe pagina fiecărui interior; multe păstrează numele folosite de bob74_ipl (de exemplu cele nouă stiluri de birou). Un script de client care are nevoie doar de o schimbare locală poate folosi `Preview` (vezi [API pentru dezvoltatori](api.md)).

## Obiecte și id-uri

Din versiunea 2.7.1 a bob74_ipl. Un obiect bob74_ipl poate acoperi mai multe interioare disdev-ipl (de exemplu cele trei niveluri și atelierul unui garaj CEO).

@@BOB74_TABLE@@

@@WHY@@
