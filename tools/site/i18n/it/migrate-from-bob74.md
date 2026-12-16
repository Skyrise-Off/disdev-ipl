# Passare da bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, di Bob74) offre un oggetto client per luogo. disdev-ipl offre un id per interno e la stessa API per tutti, decisa dal server.

## Passaggi

1. In `server.cfg`, rimuovi o commenta `ensure bob74_ipl` e aggiungi `ensure disdev-ipl`. Non usarli insieme: si contendono gli stessi interni (disdev-ipl stampa un avviso se bob74_ipl è avviato).
2. Se avevi modificato file di bob74_ipl per cambiare gli stili, imposta gli stessi stili in `Config.Interiors` o con il [comando da console](console-command.md).
3. Se avevi commentato dei luoghi per tenere un MLO personalizzato, aggiungi i loro id a `Config.Disabled` (vedi [Configurazione](configuration.md)).
4. Nei tuoi script, sostituisci gli oggetti di bob74_ipl con gli export di disdev-ipl (tabella qui sotto).

## Prima e dopo

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

I nomi di stili, opzioni e varianti sono nella pagina di ogni interno; molti mantengono i nomi usati da bob74_ipl (per esempio i nove stili degli uffici). Uno script client che ha bisogno solo di una modifica locale può usare `Preview` (vedi [API per sviluppatori](api.md)).

## Oggetti e id

Dalla versione 2.7.1 di bob74_ipl. Un oggetto di bob74_ipl può coprire più interni di disdev-ipl (per esempio i tre livelli e l'officina di un garage CEO).

@@BOB74_TABLE@@

@@WHY@@
