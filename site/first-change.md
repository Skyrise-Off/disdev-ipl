---
title: "Your first change"
icon: "target"
nav_order: 4
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Your first change

Example: change the style of the nightclub, in game or in a file.

## 1. In game

Type `/ipl` in the game, search for "Nightclub" and pick a style. The change applies at once for every player and is kept after a restart. The "Code" part gives you the line of your choice.

## 2. In config.lua

Open `disdev-ipl/config.lua` and add this line:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Apply it

Restart the resource with `restart disdev-ipl` in the server console. A change made in the menu or with a command stays stronger than `config.lua` until you press "Reset".

{: .note }
Next: the page of each place lists everything you can change, with a line to copy.
