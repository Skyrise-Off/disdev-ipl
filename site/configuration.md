---
title: "Configuration"
icon: "tool"
nav_order: 6
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Configuration

Nothing to configure: with the `config.lua` file as shipped, every interior of the normal world is loaded with its default style. The file is short and commented; change it only if you want something else.

## Options of config.lua

| Option | Type | Default | What it does |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Map fixes and places of the base game (Pillbox hospital, FIB lobby, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Every GTA Online interior your game build has (offices, clubhouses, bunkers, nightclubs...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, far from the map (for scenes). |
| `Config.Groups.cayoperico` | boolean | `false` | The Cayo Perico island (changes the ocean, the minimap and the peds around it). |
| `Config.Interiors` | table `id = choices` | `{}` | Style, tint, variants, options or sign of an interior. Checked at start: a bad value prints a clear message and the factory value stays. |
| `Config.Disabled` | list of ids | `{}` | Interiors never touched. A custom MLO at the same place is already detected on its own when the catalogue knows the archetype. |
| `Config.Persist` | boolean | `true` | Keep the choices made with the console command or the API after a restart (resource KVP, no SQL). |
| `Config.Signage` | boolean | `true` | Show the names (organisation, club) on the screens the game has for them. |

Each interior belongs to one group; its page in the [catalogue](interiors/index.md) gives the group.

## Example

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Replace a place with your MLO: disable this place (its id in `Config.Disabled`). DisDev IPL loads what the game loads in its normal state, the Pillbox hospital interior included.

## Choices {#choices}

The same table of choices is used by `Config.Interiors`, the console command and the API. Every field is optional; the names come from the interior page.

| Field | Form | Example |
|---|---|---|
| `style` | one value of the interior's styles | `style = 'rich'` |
| `tint` | whole number from 0 to the max of the main tint | `tint = 3` |
| `tints` | `{ group = number }` for interiors with several tint groups | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` for none | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | text of at most 32 characters, for interiors with a sign | `sign = 'My Company'` |

A choice with one wrong value is refused as a whole: nothing is applied and the console lists the possible values.

## Priority

From the strongest to the weakest: local preview (`Preview`) > player view (`SetPlayerView`) > global state (API or console, kept after a restart) > `Config.Interiors` > default of the catalogue.

So a style set with the console stays stronger than `config.lua` until you type `ipl reset <id>`.

## Debug tool

```cfg
setr disdev_ipl_debug true
```

Turns on the `/ipldebug` command for testing (off by default). See [Debug tool](debug-tool.md). There is no other convar.
