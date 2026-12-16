---
title: "Debug tool"
icon: "target"
nav_order: 7
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Debug tool

A small in-game tool to check interiors: what interior you are in, which entity sets are active, and a teleport from one interior of the catalogue to the next. It is off by default and costs nothing while off: the command only answers that it is off, and no thread runs.

## Turn it on

Two lines in `server.cfg`: the convar switches the tool on, and the ACE says who may use it (the server checks it each time a player types `/ipldebug`, so a group given after joining works at once; the convar alone is not enough):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

While it is on, the server console prints a warning at start. Turn it off again with `setr disdev_ipl_debug false` and keep it off on a live server.

## Commands

| Command | What it does |
|---|---|
| `/ipldebug` | Shows or hides the panel. |
| `/ipldebug next` | Teleports to the next interior of the catalogue available on your build. |
| `/ipldebug prev` | Teleports to the previous one. |
| `/ipldebug tp <id>` | Teleports to one interior, for example `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Prints the `entry` line of the place you stand in, with your position and heading, to record its entry point. |
| `/ipldebug find <model> [radius]` | Prints in the F8 console the `hideModel:` and `object:` tags of the closest map object of that model (radius 30 m by default, 200 m at most). Objects only (doors, props), not static buildings. |
| `/ipldebug dump` | Sends to the server console the state of every place around you as the game sees it: interiors, entity sets, IPLs, timecycles, objects. |
| `/ipldebug pictures [family]` | Checks every picture of the menu, then opens a viewer. Typed again: closes it. |

The teleport goes to the measured entry point of the place; else to a candidate point from the game files when there is a floor under it; else to a floor found at its coordinates.

## The panel

- game build and platform (Legacy or Enhanced);
- `outside` with your position, or the interior handle and its name hash;
- the catalogue id and name, or `not in the catalogue`;
- the expected archetype, with `DIFFERENT (custom MLO?)` when the interior found here is not the one of the game;
- the entity sets of this interior that are active now;
- the current style and tint, and whether the interior is ready.

## Report a problem

Found a hole in the floor, an empty or dark interior, or a wrong default style? Open an issue on [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) with the id, your game build and what the panel shows.
