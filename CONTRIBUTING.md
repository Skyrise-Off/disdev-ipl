# Contributing to disdev-ipl

Thank you for helping. disdev-ipl is a free MIT resource; the most useful contributions are **facts about interiors** (missing places, wrong entity sets, coordinates, archetypes) and **in-game checks**.

## Before you start

- Ask or discuss on the [DisDev Discord](https://discord.gg/DrSNm7w7tP) (ticket) or in an [issue](https://github.com/Skyrise-Off/disdev-ipl/issues/new/choose).
- **Nothing of Rockstar in the repository**: no game file, no extracted asset, no copied game script. Names of IPLs, entity sets and archetypes and coordinates are facts and are welcome, with their source.
- No code from other IPL resources (bob74_ipl included): facts only, in your own words.

## The catalogue

- One JSON file per DLC pack: `disdev-ipl/data/<pack>.json`, an array of interiors. The file name equals the `dlc` field.
- Each interior has a stable id `family.type.place` (English, lower case). Never rename an id that was released: scripts depend on it.
- Fill `sources` (where each fact was read) and `notes` for anything uncertain. Leave `verified` as `null` unless you checked the interior in game; then write the build and platform, for example `"3889-legacy"`.
- `minBuild` follows the pack of the interior.
- Run the checks before a pull request:

```bash
node tools/check.mjs
```

It validates the catalogue, runs the offline Lua tests and, when you give it a folder of decompiled game scripts (`--scripts <dir>` or the `DISDEV_IPL_SCRIPTS` variable), checks that every entity set of the catalogue is used by the game. The format of an entry is described in [docs/catalogue-format.md](docs/catalogue-format.md).

## Checking interiors in game

1. On a test server, `setr disdev_ipl_debug true` and `add_ace group.admin command.ipldebug allow`.
2. `/ipldebug next` visits every interior available on your build; `/ipldebug` shows the panel (id, archetype, active entity sets).
3. Report what is fine and what is wrong with the "In-game check" issue template.

## Code

- Lua 5.4, formatted with StyLua (`stylua.toml`). English names and comments.
- The DisDev credits header (resource name, Discord link, MIT notice) at the top of every Lua and JS file.
- Standalone: no framework call, no `require`, no network event from the clients; the server checks every value.
- Keep the client idle at rest (target: 0.00 ms in the resource monitor, to be measured in game): no per-frame loop outside an interior.

## Documentation site

The site lives in `site/` and is generated:

```bash
node tools/site/build.js
node tools/site/check-links.js
node tools/site/check-i18n.js   # every text and page exists in the 14 languages
```

Interior pages come from the catalogue, never written by hand. Hand-written texts are in `tools/site/i18n/<lang>/` (English first, then the 13 other languages). Pictures are never stored: link them from their source (GTA Wiki pictures: `tools/site/data/pictures.json`, page and file read from the wiki).

## Pull requests

Small and focused, with what you changed, why, and whether it was tested in game (and on which build). By contributing you agree that your contribution is released under the MIT License.

This project follows the [Code of Conduct](CODE_OF_CONDUCT.md).
