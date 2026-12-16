# Overstappen van bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, door Bob74) geeft één clientobject per plek. disdev-ipl geeft één id per interior en dezelfde API voor alle, bepaald door de server.

## Stappen

1. Verwijder in `server.cfg` `ensure bob74_ipl` of zet er commentaar voor, en voeg `ensure disdev-ipl` toe. Draai ze niet allebei: ze vechten om dezelfde interiors (disdev-ipl toont een waarschuwing als bob74_ipl is gestart).
2. Als je bob74_ipl-bestanden had aangepast om stijlen te wijzigen, stel dan dezelfde stijlen in via `Config.Interiors` of met het [consolecommando](console-command.md).
3. Als je plekken had uitgecommentarieerd om een eigen MLO te behouden, voeg dan hun id's toe aan `Config.Disabled` (zie [Configuratie](configuration.md)).
4. Vervang in je scripts de bob74_ipl-objecten door de disdev-ipl-exports (tabel hieronder).

## Voor en na

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Namen van stijlen, opties en varianten staan op elke interior-pagina; veel behouden de namen van bob74_ipl (bijvoorbeeld de negen kantoorstijlen). Een clientscript dat alleen een lokale wijziging nodig heeft kan `Preview` gebruiken (zie [Developer-API](api.md)).

## Objecten en id's

Vanaf bob74_ipl versie 2.7.1. Eén bob74_ipl-object kan meerdere disdev-ipl-interiors dekken (bijvoorbeeld de drie niveaus en de werkplaats van een CEO-garage).

@@BOB74_TABLE@@

@@WHY@@
