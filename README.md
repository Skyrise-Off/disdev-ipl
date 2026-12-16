<div align="center">

<img src="site/assets/images/cards/places.webp" alt="DisDev IPL: every GTA V and GTA Online interior for FiveM" width="100%">

# DisDev IPL

[![Interiors](https://img.shields.io/badge/interiors-270-7C3AED?style=for-the-badge)](https://skyrise-off.github.io/disdev-ipl/interiors/)
[![License: MIT](https://img.shields.io/badge/license-MIT-7C3AED?style=for-the-badge)](LICENSE)
[![Standalone](https://img.shields.io/badge/framework-standalone-7C3AED?style=for-the-badge)](https://skyrise-off.github.io/disdev-ipl/)
[![Documentation](https://img.shields.io/badge/docs-14%20languages-7C3AED?style=for-the-badge)](https://skyrise-off.github.io/disdev-ipl/)
[![Discord](https://img.shields.io/badge/Discord-DisDev-5865F2?style=for-the-badge&logo=discord&logoColor=white)](https://discord.gg/DrSNm7w7tP)
[![Patreon](https://img.shields.io/badge/Patreon-disdevoff-F96854?style=for-the-badge&logo=patreon&logoColor=white)](https://www.patreon.com/disdevoff)

[![Release](https://img.shields.io/github/v/release/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/releases)
[![Downloads](https://img.shields.io/github/downloads/Skyrise-Off/disdev-ipl/total?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/releases)
[![Stars](https://img.shields.io/github/stars/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl)
[![Last commit](https://img.shields.io/github/last-commit/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/commits/main)
[![Open issues](https://img.shields.io/github/issues/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/issues)
[![Forks](https://img.shields.io/github/forks/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/forks)
[![Repository size](https://img.shields.io/github/repo-size/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl)
[![Contributors](https://img.shields.io/github/contributors/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/graphs/contributors)
[![Visitors](https://hits.sh/github.com/Skyrise-Off/disdev-ipl.svg?style=flat-square&label=visitors&color=7C3AED&labelColor=2a2d36)](https://hits.sh/github.com/Skyrise-Off/disdev-ipl/)

**Every GTA V and GTA Online interior and map state in one free FiveM resource, synced by the server.**

[Documentation](https://skyrise-off.github.io/disdev-ipl/) · [Install](#install) · [Use it in your scripts](#use-it-in-your-scripts) · [Why DisDev IPL](#why-disdev-ipl-instead-of-bob74_ipl) · [Known limits](#known-limits) · [Discord](https://discord.gg/DrSNm7w7tP) · [Patreon](https://www.patreon.com/disdevoff) · [Français](README.fr.md)

</div>

> **Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.** This resource ships no file of the game: every IPL, interior and entity set is loaded by name from the player's own game.

<div align="center">

![The /ipl menu: every place with its styles, options and code to copy](site/assets/images/menu-en.png)

<sub>The `/ipl` menu, in a browser test render (the pictures of the game only exist in game, here they are placeholders).</sub>

</div>

## What it does

- **Nothing to set up**: add it, and every interior of the normal world is loaded with a clean default style, from the base game to The Kortz Center Heist (game build 3889).
- **One API for every interior**: `SetStyle('executive.office.arcadius', { style = 'rich' })`.
- **Synced by the server**: every player, including those who join later, sees the same thing; per-player views for housing scripts.
- **Game build detected**: an interior too recent for your server is skipped cleanly, never an error.
- **Conflicts handled**: custom MLOs are detected by archetype (when the catalogue knows it) and left untouched; other IPL resources are reported.
- **Standalone**: no framework, no database, no dependency. Works with ESX, QBCore, Qbox or nothing.

<!-- why:start -->
## Why DisDev IPL instead of bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), by Bob74, is the historical IPL loader of FiveM and the reference we studied place by place. DisDev IPL keeps what it does and adds what follows. Figures counted in our catalogue and in bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | How we counted |
|---|---:|---:|---|
| **Places** | 172 | **270** (+98) | Entries of our catalogue; for bob74_ipl, those whose sources name a bob74_ipl file (open pull requests not counted). |
| **Entity sets** | 870 | **1292** (+422) | Distinct entity set names of our catalogue; for bob74_ipl, those also written in its Lua files. |
| **IPL names** | 363 | **679** (+316) | Distinct IPL names of our catalogue; for bob74_ipl, those also written in its Lua files. |
| **Yachts** | 2 | **44** (+42) | Places with "yacht" in their id; for bob74_ipl, those it loads. |
| **Story world states** | 0 | **12** (+12) | Places `world.state.*` (map states set by the story missions); for bob74_ipl, those it loads. |

### What DisDev IPL adds

- **In-game menu `/ipl`**: every place with pictures from the game (gallery), a panel on the spot to change it, and the code to copy into your own script.
- **Settings saved by the server**: what you choose in the menu, the console or the API is kept after a restart, without editing a file.
- **More places**: private yachts, Terrorbyte, Avenger, Doomsday submarine, silo and IAA, the Cayo Perico compound, Arena War arena and workshop, the back areas of the Diamond Casino Heist, arcade cabinets, story world states.
- **Game sources for every place**: each entry names where its data comes from (game files and scripts), and automatic checks (catalogue format, places, offline tests) run on every change.
- **Options in the right style only**: an option the game has in some styles only is offered in those styles only.
- **Teleport onto a floor**: the measured entry point, else a floor found under the place.
- **Documented exports**: 9 server and 10 client exports, one shape for every place, each with its signature and an example on the [Developer API](https://skyrise-off.github.io/disdev-ipl/api.html) page.
- **Debug tools**: `/ipldebug` with `dump` (state of every place around you), `entry` (measure an entry point), `find` (closest map object of a model) and `pictures`.
- **Documentation site in 14 languages**; in-game menu in English and French.

### Migrate from bob74_ipl in 2 minutes

In `server.cfg`, remove `ensure bob74_ipl` and add `ensure disdev-ipl`: every place of the normal world is loaded with its default style, nothing else to do. The bob74_ipl objects (`exports.bob74_ipl:GetXxxObject()`) have no copy with the same name: each one matches a catalogue id, and `SetStyle(id, choices)` replaces its style calls. The [migration page](https://skyrise-off.github.io/disdev-ipl/migrate-from-bob74.html) gives the id of every object.
<!-- why:end -->

## Install

1. Download the latest [release](https://github.com/Skyrise-Off/disdev-ipl/releases) and put the `disdev-ipl` folder in your `resources` folder.
2. DisDev IPL replaces bob74_ipl: never run them together. Remove `ensure bob74_ipl` (or any other IPL loader) and add to `server.cfg`:

```cfg
ensure disdev-ipl
```

The console prints one summary line. `config.lua` is optional; the server command `ipl` changes styles for everyone and keeps them after a restart (ACE `command.ipl`). Details: [Installation](https://skyrise-off.github.io/disdev-ipl/installation.html), [Configuration](https://skyrise-off.github.io/disdev-ipl/configuration.html), [Console command](https://skyrise-off.github.io/disdev-ipl/console-command.html).

## Compatibility

- **Game build**: the catalogue goes up to build 3889 (The Kortz Center Heist). Each place has a minimum build; on a lower `sv_enforceGameBuild` the places that need a newer build are skipped and listed by `ipl info`, never an error. Content that exists only in the Enhanced edition is skipped on Legacy.
- **Framework**: none. No database, no dependency; it works next to ESX, QBCore, Qbox or alone.
- **Custom MLOs**: a place of the catalogue is left untouched when a custom MLO with the same archetype is found in its area (only for archetypes the catalogue knows). To disable a place on purpose, see `Config` in the [Configuration](https://skyrise-off.github.io/disdev-ipl/configuration.html) page.
- **Other IPL resources**: never run two loaders together (see the next section).

## Use it in your scripts

```lua
-- server: same style for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'rich', options = { booze = true } })

-- client: place your objects once the interior is loaded and set
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior) end)
```

Every export with its signature and an example: [Developer API](https://skyrise-off.github.io/disdev-ipl/api.html). Every interior with its id, coordinates, styles and entity sets: [Interiors](https://skyrise-off.github.io/disdev-ipl/interiors/).

## Known limits

Honest list for version 1.0.0:

- **Not every place was checked in game.** The menu and places of several families were checked in game, not all 270; the catalogue and the code pass the offline tests. The page of each place says when it was checked.
- **15 places have no switch**: nothing takes these rooms off the map, or they come with another place (the Cayo Perico island, a villa). The menu keeps their options.
- **Performance is not measured.** The resource is built to do nothing at rest, but no resource monitor figure is announced: none has been measured in game yet.
- **19 known defects of the game map are not fixed** (holes in the collision, missing props, closed doors of the original map). They are listed with their place in [docs/known-map-defects.md](docs/known-map-defects.md). DisDev IPL ships no map, collision or model file; most of them need a 3D editor. Help is welcome.
- **139 of the 270 places have no arrival point** (`entry` is empty in the catalogue). For these, the teleport of the menu and of `/ipldebug` looks for a floor under the coordinates of the place; if it finds none, the player stays where he was and is told. For 124 other places the arrival point is a candidate read from the game files, kept only when a floor with room is right under it; 7 more come from the game scripts. None of them is measured in game yet. Measuring one in game takes one command (`/ipldebug entry`).
- **bob74_ipl is not stopped for you.** If it runs, the server console prints a red banner (DisDev IPL replaces it: remove `ensure bob74_ipl`), `ipl info` and the debug panel show it, and both resources change the same interiors, so the result is unpredictable. There is no compatibility layer: the `exports.bob74_ipl:GetXxxObject()` objects have no copy with the same name, and the [migration page](https://skyrise-off.github.io/disdev-ipl/migrate-from-bob74.html) gives the catalogue id to use instead of each one. Known resources that do the same job (`fivem-ipl`, `ipl-loader`, `srp_ipl`, `online-interiors`, `ChopShopIPLs`) get a plain warning.
- **Pictures of the game are linked, not shipped.** The menu shows the pictures of the game's own purchase websites from the player's game; in a browser test render they are placeholders.
- **Menu languages**: English and French (the documentation site has 14).

## Documentation

The [documentation site](https://skyrise-off.github.io/disdev-ipl/) is available in 14 languages.

| Page | What you find |
|---|---|
| [Installation](https://skyrise-off.github.io/disdev-ipl/installation.html) | Two minutes: one folder, one line in `server.cfg`. |
| [In-game menu](https://skyrise-off.github.io/disdev-ipl/menu.html) | The `/ipl` menu: change any place in game, with pictures, and copy the code. |
| [Interiors](https://skyrise-off.github.io/disdev-ipl/interiors/) | Every place by kind (base game, homes, yachts, offices, businesses, heists, clubs) with its id, DLC, minimum build, styles, variants, options, entry point and code to copy. |
| [Developer API](https://skyrise-off.github.io/disdev-ipl/api.html) | Server and client exports, with a Lua example for each. |
| [Debug tool](https://skyrise-off.github.io/disdev-ipl/debug-tool.html) | `/ipldebug`: dump, entry point, teleport. |
| [Migrate from bob74_ipl](https://skyrise-off.github.io/disdev-ipl/migrate-from-bob74.html) | The id that replaces each bob74_ipl object. |

## Repository

| Folder | Content |
|---|---|
| `disdev-ipl/` | the resource, copied as is into `resources/` (catalogue in `disdev-ipl/data/*.json`) |
| `tests/` | offline tests (`lua tests/run.lua`) |
| `site/` | documentation site (Jekyll + Just the Docs), generated by `node tools/site/build.js` |
| `docs/` | catalogue format, in-game menu contract, known map defects, release checklist |
| `tools/` | catalogue checks and site tools (Node, no dependency) |

## Contributing and support

- Missing or wrong interior, bug: open an [issue](https://github.com/Skyrise-Off/disdev-ipl/issues/new/choose). See [CONTRIBUTING.md](CONTRIBUTING.md).
- Help with your server: [DisDev Discord](https://discord.gg/DrSNm7w7tP) (open a ticket).
- Security: [SECURITY.md](SECURITY.md).

If DisDev IPL is useful to you, a star helps others find it. You can also support our free work on [Patreon](https://www.patreon.com/disdevoff): it is optional, and the resource stays free for everyone.

## More from DisDev

Free and open source projects from the same team:

- [DisDev GTA Docs](https://github.com/Skyrise-Off/disdev-gta-docs): documentation for FiveM developers: GTA V game data and FiveM essentials, in 14 languages (CC0).
- [DisDev Item Images](https://github.com/Skyrise-Off/disdev-item-images): free item icons for FiveM inventories (CC0).
- [DisDev GTA5 Minigames](https://github.com/Skyrise-Off/disdev-gta5-minigames): the GTA V minigames (hacking, drilling, safe cracking) for FiveM developers (MIT).
- [DisDev ox_target](https://github.com/Skyrise-Off/disdev-ox-target): proximity prompts for ox_target: walk up and press E (MIT).

## License

[MIT](LICENSE), by DisDev. Usable in free and paid scripts; keep the license notice. Credits and sources: [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
