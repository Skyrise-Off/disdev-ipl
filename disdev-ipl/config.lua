-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
-- Version du script : 1.0.0

-- Nothing to change: with this file as it is, every interior of the normal world is loaded with a nice style.
-- Changes made with the server console command `ipl` (or the exports) are kept in the resource's KVP and are
-- stronger than this file. Documentation: https://github.com/Skyrise-Off/disdev-ipl

Config = {}

-- Groups of interiors to load.
Config.Groups = {
    world = true, -- map fixes and places of the base game (Pillbox hospital, FIB lobby, Vanilla Unicorn...)
    online = true, -- every GTA Online interior your game build has (offices, clubhouses, bunkers, nightclubs...)
    northyankton = false, -- North Yankton, far from the map (for scenes)
    cayoperico = false, -- the Cayo Perico island (changes the ocean, the minimap and the peds around it)
}

-- Style, tint, options or sign of an interior. Checked at start: a bad value prints a clear message and the
-- factory value stays. Example:
--   ['executive.office.arcadius'] = { style = 'cool', options = { cash_05 = true } },
Config.Interiors = {}

-- Interiors never touched (a custom MLO at the same place is already detected on its own).
--   'world.hospital.pillbox',
Config.Disabled = {}

-- Keep the styles chosen with the console or the API after a restart.
Config.Persist = true

-- Show the names (organization, club, nightclub) on the screens the game has for them.
Config.Signage = true

-- Debug tool: `setr disdev_ipl_debug true` in server.cfg, then /ipldebug in game. Off by default.
