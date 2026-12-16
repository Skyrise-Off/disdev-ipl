---
title: "Home"
nav_order: 1
permalink: "/"
cards_kinds:
  - title: "Base game and story"
    url: "/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Map fixes, shops, hospitals, the story houses and North Yankton."
    badge: "62 interiors"
  - title: "Homes and apartments"
    url: "/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Apartments, High Life flats, penthouses, stilt houses and safehouses."
    badge: "31 interiors"
  - title: "Yachts"
    url: "/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Every private yacht of GTA Online, with its styles and fittings."
    badge: "42 interiors"
  - title: "Offices and agencies"
    url: "/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "CEO offices, agencies, warehouses and the places of the Money Fronts update."
    badge: "26 interiors"
  - title: "Criminal businesses"
    url: "/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Clubhouses, garages, bunkers, hangars, workshops and labs."
    badge: "51 interiors"
  - title: "Heists and bases"
    url: "/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Heist planning rooms, the Doomsday facility, the Casino vault, Cayo Perico and the Kortz Center."
    badge: "48 interiors"
  - title: "Clubs, arena and casino"
    url: "/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Nightclubs, the Arena War arena and the Diamond Casino."
    badge: "10 interiors"
cards:
  - title: "Installation"
    url: "/installation.html"
    placeholder: "basics"
    text: "Two minutes: one folder, one line in server.cfg."
  - title: "In-game menu"
    url: "/menu.html"
    placeholder: "tool"
    text: "The /ipl menu: change any place in game, with pictures."
  - title: "Developer API"
    url: "/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Server and client exports, with a Lua example for each."
  - title: "Debug tool"
    url: "/debug-tool.html"
    placeholder: "tutorial"
    text: "Check places in game: dump, entry point, teleport."
  - title: "Interiors"
    url: "/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Every interior with its id, coordinates, styles and entity sets."
    badge: "270"
  - title: "Migrate from bob74_ipl"
    url: "/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Which disdev-ipl id replaces each bob74_ipl object."
  - title: "Configuration"
    url: "/configuration.html"
    placeholder: "resource"
    text: "Optional: groups of places, styles and places to leave alone."
  - title: "Console command"
    url: "/console-command.html"
    placeholder: "library"
    text: "Change any place from the server console."
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Every GTA V and GTA Online interior and map state in one free FiveM resource. Add it and every interior of the normal world is loaded with a clean default style. One server API changes the style of any interior, and every player sees the same thing.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/installation.html' | relative_url }}">Installation</a><a class="btn btn-outline" href="{{ '/interiors/' | relative_url }}">Interiors</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interiors</li><li><b>31</b>families</li><li><b>14</b>languages</li><li><b>MIT</b>license</li></ul>
</div>

{: .warning }
Not tested in game yet. Version 1.0.0 is not released: the catalogue and the code pass the offline tests, the in-game check comes before the first release.

- **270 interiors** in 31 families, from the base game to The Kortz Center Heist (game build 3889).
- **Standalone**: works with ESX, QBCore, Qbox, any other framework or none. No database, no dependency.
- **Synced by the server**: players who join later see the same styles; per-player views for housing scripts.
- **Free and open source** under the MIT License, usable in paid scripts.

## Browse by kind of place

Seven kinds of places, from the base game to the latest GTA Online update. Open one to see its families, then each place with its id, styles and code to copy.

{% include cards.html items=page.cards_kinds %}

## Documentation

{% include cards.html items=page.cards %}

## Install in 2 minutes

Put the `disdev-ipl` folder in your `resources` folder, then in `server.cfg` (after removing `ensure bob74_ipl` or any other IPL loader):

```cfg
ensure disdev-ipl
```

Details: [Installation](installation.md).

## Why DisDev IPL instead of bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), by Bob74, is the historical IPL loader of FiveM and the reference we studied place by place. DisDev IPL keeps what it does and adds what follows. Figures counted in our catalogue and in bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | How we counted |
|---|---:|---:|---|
| **Places** | 172 | **270** (+98) | Entries of our catalogue; for bob74_ipl, those whose sources name a bob74_ipl file (open pull requests not counted). |
| **Entity sets** | 870 | **1292** (+422) | Distinct entity set names of our catalogue; for bob74_ipl, those also written in its Lua files. |
| **IPL names** | 369 | **629** (+260) | Distinct IPL names of our catalogue; for bob74_ipl, those also written in its Lua files. |
| **Yachts** | 2 | **44** (+42) | Places with "yacht" in their id; for bob74_ipl, those it loads. |
| **Story world states** | 0 | **12** (+12) | Places <code>world.state.*</code> (map states set by the story missions); for bob74_ipl, those it loads. |

### What DisDev IPL adds

- **In-game menu `/ipl`**: every place with pictures from the game (gallery), a panel on the spot to change it, and the code to copy into your own script.
- **Settings saved by the server**: what you choose in the menu, the console or the API is kept after a restart, without editing a file.
- **More places**: private yachts, Terrorbyte, Avenger, Doomsday submarine, silo and IAA, the Cayo Perico compound, Arena War arena and workshop, the back areas of the Diamond Casino Heist, arcade cabinets, story world states.
- **Game sources for every place**: each entry names where its data comes from (game files and scripts), and automatic checks (catalogue format, places, offline tests) run on every change.
- **Options in the right style only**: an option the game has in some styles only is offered in those styles only.
- **Teleport onto a floor**: the measured entry point, else a floor found under the place.
- **Documented exports**: 9 server and 10 client exports, one shape for every place, each with its signature and an example on the [Developer API](api.md) page.
- **Debug tools**: `/ipldebug` with `dump` (state of every place around you), `entry` (measure an entry point), `find` (closest map object of a model) and `pictures`.
- **Documentation site in 14 languages**; in-game menu in English and French.

### Migrate from bob74_ipl in 2 minutes

In `server.cfg`, remove `ensure bob74_ipl` and add `ensure disdev-ipl`: every place of the normal world is loaded with its default style, nothing else to do. The bob74_ipl objects (`exports.bob74_ipl:GetXxxObject()`) have no copy with the same name: each one matches a catalogue id, and `SetStyle(id, choices)` replaces its style calls. The [migration page](migrate-from-bob74.md) gives the id of every object.

## Links

- Source code and releases: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Help and news: [Discord](https://discord.gg/DrSNm7w7tP) (open a ticket)
- Support the free resources: [Patreon](https://www.patreon.com/disdevoff)
- More GTA V data for developers: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Notice

DisDev IPL is not affiliated with, approved, sponsored or endorsed by Rockstar Games or Take-Two Interactive. It ships no file of the game: every IPL, interior and entity set is loaded by name from the player's own game. Pictures are never stored on this site; links point to the GTA Wiki.

<p class="dd-note-small">The illustrations of the banner and of the cards were generated with AI (ChatGPT): they are not Rockstar artwork. Pictures are linked from the GTA Wiki (its texts are under CC BY-SA 3.0), never stored on this site. They belong to Rockstar Games.</p>
