# Migrate from bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, by Bob74) gives one client object per place. disdev-ipl gives one id per interior and the same API for all of them, decided by the server.

## Steps

1. In `server.cfg`, remove or comment out `ensure bob74_ipl`, and add `ensure disdev-ipl`. Do not run both: they fight over the same interiors (disdev-ipl prints a warning if bob74_ipl is started).
2. If you had edited bob74_ipl files to change styles, set the same styles in `Config.Interiors` or with the [console command](console-command.md).
3. If you had commented out places to keep a custom MLO, add their ids to `Config.Disabled` (see [Configuration](configuration.md)).
4. In your scripts, replace the bob74_ipl objects with the disdev-ipl exports (table below).

## Before and after

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Style, option and variant names are on each interior page; many keep the names used by bob74_ipl (for example the nine office styles). A client script that only needs a local change can use `Preview` (see [Developer API](api.md)).

## Objects and ids

From bob74_ipl version 2.7.1. One bob74_ipl object can cover several disdev-ipl interiors (for example the three levels and the workshop of a CEO garage).

@@BOB74_TABLE@@

@@WHY@@
