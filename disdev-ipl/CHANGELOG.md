# Changelog

All notable changes of disdev-ipl. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), versions: [SemVer](https://semver.org/).

## [1.1.0] - 2026-12-18

### Added

- In-game photos of the places in the /ipl menu, the same ones as the site: on each list card, as the big picture of the detail, on the style cards (one photo per style when it exists) and in the "Photos" of the panel. Caption "In-game screenshot".
- Every picture of the menu shows the choice on screen: with a style chosen, the big picture and its arrows show only photos of that style (no arrows when there is one photo); hovering a choice without a picture says "No picture of this option yet" instead of showing something else; the general pictures of the game website (often other places) only show for a place with nothing to choose.
- Two sizes per photo: a sharp one (1024x576) loaded only for the big picture on screen, a small one for the cards. About 29 MB for 1037 photos; nothing is loaded or run while the menu is closed.
- Menu ready to show one photo per option value; those photos arrive in a next version, none ships yet. When one exists, a variant value, a decor option, a level of a numbered series or a tint with an in-game photo shows it on its thumbnail and in the big picture while it is hovered or picked (before the game picture); the photo of a series follows its quantity. Secondary tints get thumbnails when they have photos.
- Debug tool: `/ipldebug dump <id>` (and `ipldump <player> <id>` in the server console) dumps one place wherever the player stands; the IPL list marks the ones the game loaded itself (`G:`).

### Fixed

- Pillbox Hill Medical Center: "Normal" showed the damaged hospital. `rc12b_hospitalinterior` is the ward wrecked in the Al Di Napoli mission: it now belongs to "Destroyed" only (with `rc12b_destroyed`); "Normal" loads `rc12b_default` alone, as the game does, and "Repaired" loads `rc12b_fixed` alone (the boarded-up front). Its menu photos showed that ward and are removed until new ones are taken.
- World states that start off (Paleto Bay house, Vespucci Beach scaffolding, oil field tanker...): picking a state in the menu did nothing until the place was switched on. A choice made in the menu now switches the place on (one undo puts both back); the `ipl style` console command says when the place is off.
- A world state switched off again gives back what the game shows on its own: an IPL the game had loaded (the Paleto Bay house, the scaffolding, the Paleto gas station) is no longer removed for good, and a state chosen earlier is not left behind. The IPLs requested by the resource are remembered across a restart of the resource in the same connection.

## [1.0.0] - 2026-12-16

### Added

- Catalogue of the interiors read from `data/*.json` (one file per DLC pack), checked at start: styles (IPLs and entity sets), tints and tint groups, variants, options, IPLs removed while active, room timecycles.
- Light by design: the data files are read once and checked in small slices, the first IPL requests are spread over frames, the facts of each place are worked out once, no thread runs for the menu or the debug tool while they are closed.
- Clean stop: previews end, the objects, signs and pinned interiors are given back, a running debug teleport puts the player back; the loaded IPLs stay, so a restart never drops a player through the floor.
- Server state synced by state bags: global choices for every player, views for one player, kept in the resource KVP.
- Lazy application: entity sets, tints and room timecycles applied only near an interior, so nothing runs at rest by design (resource monitor figures are not measured in game yet).
- The game's normal state is the default: what the game loads is loaded, even where many servers put an MLO (Pillbox hospital interior `rc12b_hospitalinterior`); a server with its own MLO disables the place.
- Signs drawn only while the player is inside; special behaviours (Cayo Perico island, North Yankton minimap, facade culling, villa LOD swap, yacht water, hidden map objects, objects placed by the game scripts such as the arcade hidden door) only for active interiors.
- Server exports `SetStyle`, `GetStyle`, `ResetStyle`, `SetEnabled`, `IsEnabled`, `SetPlayerView`, `ListInteriors`, `GetInterior`, `SetPassage`; client exports `Preview`, `EndPreview`, `GetActive`, `IsReady`, `OnReady`, `GetInteriorAt`, `LoadIpl`, `UnloadIpl`, `ListInteriors`, `GetInterior`.
- Server console command `ipl` (ACE `command.ipl`).
- In-game menu: `/ipl` typed by an admin (ACE `command.ipl`) opens a panel with every interior, its game picture, styles, tints, sign and options; changes apply at once for everyone with a 6 s undo, are kept like console changes and show up live in the menus of the other admins (contract: `docs/NUI.md`).
- In-game menu, place panel: "Go there" (debug tool) or "Edit on the spot" shows a small panel with only the place where the admin stands; it follows the admin from room to room, keeps the place of a teleport while it loads, and is hidden while the pause menu is open. The admin walks while the mouse works the panel (keys go back to the page while a text field is focused; the camera, attack, weapon wheel, pause and chat controls are disabled meanwhile). "Look around" or the panel key (F3 by default, "Interiors: panel mouse" in the FiveM key bindings) gives the mouse to the camera while the panel stays shown. One 500 ms thread while the panel is shown, plus one each-frame thread only while it has the cursor.
- In-game menu, code to copy: the decor of a place as a line for `Config.Interiors`, as server export calls, or as plain natives without disdev-ipl (only what differs from the factory values).
- Debug tool `/ipldebug` behind the `disdev_ipl_debug` convar and the ACE `command.ipldebug` (checked by the server).
- Game build detection: interiors too recent for the server are skipped cleanly; Enhanced only content skipped on Legacy.
- A change of decor (or a reset) switches off every other set and IPL of the place before switching on the new ones, with one refresh and every tint set again: two decors never stay on top of each other. A place switched off while a player is inside keeps the sets of its style (walls and floors).
- DisDev IPL replaces bob74_ipl: a banner in the console, a line in `ipl info` and in the debug panel when it runs (never stopped for you).
- Arcade: neon art choice, mirror ceiling with its flat ceiling as in the game, pictures of the murals, floors and neon art checked against the game scripts.
- Arcade: the cabinets the game places itself (am_mp_arc_cab_manager), one option per machine as on the purchase website (Space Monkey 3, Wizard's Ruin, Invade and Persuade II, QUB3D, the three Degenatron games, Race and Chase cars, trucks and bikes with their seats, the light gun cabinet with its guns, Street Crimes, Love Professor, claw machine with its plushies, fortune teller, Axe of Fury), all on by default in the renovated arcade; office laptop, Ripped, QUB3D and Camhedz trophies, Christmas tree.
- Arcade: "Passage to the basement" closed or open (the fortune teller machine that hides the stairs, open by default) and server export `SetPassage(open)` to plug it on the rules of a server.
- Catalogue: `objects` in options and variant values (objects placed by the game scripts, created only while the choice is on, kept in step with the choices without creating the others again).
- `tools/check-places.mjs` (run by `tools/check.mjs`): base sets of the styles, entry points at an MLO origin, sources of every entity set, pictures of each choice group.
- A decor chosen again (arcade derelict then normal, ceiling beams then mirror then beams) is always switched back on: every chosen set is switched on at each change, whatever the game still reports.
- Teleports to a place without measured entry point look for its floor (collision loaded, probes down around its coordinates) instead of leaving the player under it; no floor = the player stays where he was and is told. Debug panel line "entry: measured / computed", `/ipldebug entry` prints a ready `entry` line.
- `/ipldebug find <model> [radius]` prints the `hideModel:` and `object:` tags of the closest map object of a model, to measure the map fixes (`docs/known-map-defects.md`).
- Variants and options limited to some styles (`styles` in the catalogue): not loaded in another style, hidden in the menu with one "Only in the X style" line, left out of the code to copy. Arcade: ceiling, murals, neon art, screens, trophies and plushies only in the renovated style (am_mp_arcade).
- Custom MLO detection (archetype check) and warning when another IPL resource runs. Interiors with a known archetype are found by type, as the game scripts do, so a neighbouring game interior is never taken for a custom MLO.
- Places the game has and bob74 does not: the 41 yachts (36 private, 2 of The Contract, 3 of the Cayo Perico Heist) with their model, colour, railings and lighting built from the yacht table of the game (`yacht` in the catalogue); the nightclub warehouse and the Terrorbyte; the Avenger (2017 and San Andreas Mercenaries interiors, `mercenaries.hangar.main` is now `mercenaries.avenger.main`); the Mobile Operations Center; the IAA facility, the Doomsday submarine, the underground base with its silo and tunnels; the Cayo Perico compound vault (primary target), office, storage rooms and airstrip hangar; the Agency warehouse; the villa garages; the Enhanced-only garages; banks, Mission Row and the casino heist back areas as listings.
- Entity sets taken from the game scripts: Arena War themes, layouts, lighting, crowd and pit pieces; Arena workshop trophies, trinkets, RC Bandito and Christmas decorations; Freakshop story progress; Simeon's shop window; Music Locker DJ lighting.
- World states of the story missions (`building_controller`), off by default, before or after: Sandy Shores trailer park, stilt house, oil field tanker, Cypress Flats wall, Vespucci scaffolding, crashed cargo plane, plane crash trench, Paleto Bay house and gas station, Vespucci crime scene, Humane Labs grill, golf flags, O'Neil ranch and Josh's house burnt.
- Candidate entry points from sources for 124 places (`entryVerified: false`): the teleport keeps one only when a floor with room is right under it, else it looks for a floor at the place. `/ipldebug entry` prints the line of a measured point.
- Documentation site in 14 languages (GitHub Pages, same look as DisDev GTA Docs and DisDev Item Images): home banner, places by kind with pictures linked from the GTA Wiki, a page per family with a card per place (id, DLC, minimum build, styles, variants, options, entry point, code to copy, sources), the in-game menu page, and a translation check (`tools/site/check-i18n.js`).
- No switch on the 15 places where turning it off would change nothing (rooms nothing takes off the map, or that come with another place): the menu shows their options only, or one sentence when there is nothing to set. `SetEnabled` and `ipl disable` answer `not_switchable`; `GetInterior` and `ListInteriors` give `switchable`. When a place is off, the menu says if its room stays on the map or which other place keeps a part of it loaded.

### Fixed

- Seven biker clubhouse and business placement IPL names end with `_` as in the game; the Agents of Sabotage additions IPL is `m24_2_hanger_additions`; a Money Fronts IPL that does not exist is gone.
- Pillbox Hill: the hospital interior IPL is the normal state in the game and is no longer loaded with the destroyed one.
- Switching off a room the game loads by itself (stilt houses, highlife apartments, banks, casino heist rooms, warehouses, recent DLC rooms...) takes the room away: its placement IPL was missing from the catalogue (`ipls.room`). Six highlife apartment IPLs that never load are gone.
- A place switched off by an admin also loses the IPLs the game loaded by itself, and a player who comes later finds its room without its decor (it only worked for the players who were there).
- CEO offices and their garages and vehicle workshops are found by type: the decor of the Maze Bank West office went to the workshop above it.

[1.1.0]: https://github.com/Skyrise-Off/disdev-ipl/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/Skyrise-Off/disdev-ipl/releases/tag/v1.0.0
