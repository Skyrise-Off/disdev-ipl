---
title: "FAQ"
icon: "book"
nav_order: 11
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FAQ

## Does it work with ESX, QBCore or Qbox?

Yes. disdev-ipl calls no framework and no inventory. It works the same with any framework, or none.

## Has it been tested in game?

In part. The menu and places of several families were checked in game, not every place. The catalogue and the code also pass the offline tests. When an interior was checked one by one, its page shows the build.

## Can I keep bob74_ipl?

No, run only one IPL loader: two loaders fight over the same interiors. disdev-ipl prints a warning when bob74_ipl (or another known IPL resource) is started. See [Migrate from bob74_ipl](migrate-from-bob74.md).

## My server has a custom MLO at the same place as an interior

When the catalogue knows the archetype of the interior, each client compares it with the interior found at that place and leaves a different one untouched. Many entries do not have their archetype recorded yet (their page says so): for those, add the id to `Config.Disabled`. See [Configuration](configuration.md).

## An interior is missing on my server

Type `ipl info` in the server console: skipped interiors are listed with the reason. The most common one is the game build: raise `sv_enforceGameBuild` to the minimum build shown on the interior page.

## Does it ship files of the game?

No. Every IPL, interior and entity set is loaded by name from the player's own game. IPL and entity set names are facts of the game.

## What does it cost on the client?

The resource is designed for 0.00 ms at rest: entity sets, tints and signs are applied only when a player comes near an interior. It has not been measured in game yet.

## Can a player change what others see?

No. Only the server writes the shared state (it works with `sv_stateBagStrictMode true`), and there is no network event from the clients. A player can always change what their own game shows, which does not affect anyone else.

## How do I load Cayo Perico or North Yankton?

Set `Config.Groups.cayoperico = true` or `Config.Groups.northyankton = true` in `config.lua`. Both are off by default because they change the map far beyond one interior.

## How do I undo every change made with the console?

Type `ipl reset all` in the server console.

## Does it work on GTA V Enhanced?

The resource detects Enhanced and skips Enhanced-only content on Legacy. Enhanced runs on the latest build only, so the full catalogue is available there. It has not been tested on Enhanced yet.

## Can I use it in a paid script?

Yes. The MIT License allows it; keep the license notice. Your script can check `GetResourceState('disdev-ipl') == 'started'` before calling the exports.

## Where do I get help?

On the [DisDev Discord](https://discord.gg/DrSNm7w7tP) (open a ticket), or with an issue on [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
