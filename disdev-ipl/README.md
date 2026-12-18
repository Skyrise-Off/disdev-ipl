# disdev-ipl

Every GTA V and GTA Online interior and map state in one FiveM resource, synced by the server. Standalone: no framework, no dependency.

**Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.** This resource ships no file of the game: every IPL, interior and entity set is loaded by name from the player's own game.

## Install

1. Put this `disdev-ipl` folder in your `resources` folder.
2. Add `ensure disdev-ipl` to your `server.cfg` (DisDev IPL replaces `bob74_ipl`: never run them together; remove its `ensure` and any other IPL loader first).
3. Start the server. The console prints one line, for example `[disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.`

Nothing else to do. `config.lua` is optional; the server console command `ipl` changes styles for everyone and keeps them after a restart (ACE `command.ipl`).

## Use it in your scripts

```lua
-- server: same style for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'rich', options = { cash_05 = true } })

-- client: place your objects once the interior is loaded and set
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior) end)
```

If a player can trigger one of your calls (a button, a menu), limit it on your side (one call per player every few seconds): disdev-ipl ignores a call that changes nothing and sends at most one update every 250 ms, but each real change reaches every player. A sign text is plain text: `~`, `<` and `>` (game formatting codes) are refused.

Full documentation, every interior with its styles and coordinates: https://github.com/Skyrise-Off/disdev-ipl

MIT License, by DisDev (https://discord.gg/DrSNm7w7tP). The in-game photos of the menu (`web/build/photos`) are screenshots of the game by DisDev, game content © Rockstar Games / Take-Two Interactive: they are not under the MIT License.
