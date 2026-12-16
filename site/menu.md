---
title: "In-game menu"
nav_order: 3
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# In-game menu `/ipl`

{: .warning }
The menu and places of several families were checked in game, not all 270.

Type `/ipl` in the game to open the menu. It lists every place of the catalogue with pictures from the game, and lets you change it. Whatever you pick applies for every player and is kept after a restart (`Config.Persist`). The menu is in English and French and follows the language of the game.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>The menu in a browser test render: the pictures of the game only exist in game, here they are placeholders.</figcaption></figure>

{: .note }
Who can use it: players with the ACE `command.ipl`, the same one that opens the [console command](console-command.md) in the F8 console.

## What you can do

- **Find a place**: pick a family on the left or type in the search box. The filter “Modified” lists the places that differ from their `config.lua` setting.
- **See before you choose**: every style, variant and option shows a picture from the game website when the game has one.
- **Change it**: turn a place on or off, pick a style, a tint, a variant or an option, or type the name shown on a sign. The change applies at once for every player.
- **No switch on some places**: the game always has these rooms on the map, so the menu shows only their options. When a room stays after its place is turned off, or when another place keeps a part of it loaded, the menu says so.
- **Undo**: “Undo” after a change, “Reset” for one place, “Reset all” for every place.
- **Edit on the spot**: standing in a place, “Edit on the spot” opens a small panel at the side of the screen. You keep walking; the key F3 (changeable in the FiveM key settings) switches between the mouse and the game.
- **Copy the code**: the “Code” part writes your choices as lines for `config.lua`, as a server script or as natives for a client script, ready to paste.
- **Go there**: teleports you to the place, only for admins who can use the [debug tool](debug-tool.md).
