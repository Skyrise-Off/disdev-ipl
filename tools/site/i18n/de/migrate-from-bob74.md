# Von bob74_ipl wechseln

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, von Bob74) liefert ein Client-Objekt pro Ort. disdev-ipl liefert eine ID pro Interior und dieselbe API für alle, vom Server bestimmt.

## Schritte

1. Entferne oder kommentiere in `server.cfg` `ensure bob74_ipl` aus und füge `ensure disdev-ipl` hinzu. Starte nicht beide: Sie streiten sich um dieselben Interiors (disdev-ipl gibt eine Warnung aus, wenn bob74_ipl gestartet ist).
2. Wenn du bob74_ipl-Dateien bearbeitet hattest, um Stile zu ändern, setze dieselben Stile in `Config.Interiors` oder mit dem [Konsolenbefehl](console-command.md).
3. Wenn du Orte auskommentiert hattest, um ein eigenes MLO zu behalten, trage ihre IDs in `Config.Disabled` ein (siehe [Konfiguration](configuration.md)).
4. Ersetze in deinen Scripts die bob74_ipl-Objekte durch die disdev-ipl-Exports (Tabelle unten).

## Vorher und nachher

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Namen von Stilen, Optionen und Varianten stehen auf jeder Interior-Seite; viele behalten die von bob74_ipl genutzten Namen (zum Beispiel die neun Büro-Stile). Ein Client-Script, das nur eine lokale Änderung braucht, kann `Preview` nutzen (siehe [Entwickler-API](api.md)).

## Objekte und IDs

Ab bob74_ipl Version 2.7.1. Ein bob74_ipl-Objekt kann mehrere disdev-ipl-Interiors abdecken (zum Beispiel die drei Ebenen und die Werkstatt einer CEO-Garage).

@@BOB74_TABLE@@

@@WHY@@
