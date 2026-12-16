---
title: "Developer API"
icon: "code"
nav_order: 6
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Developer API

All exports are called with `exports['disdev-ipl']:Name(...)`. Interior ids, styles, variants and options are on each interior page of the [catalogue](interiors/index.md); the table of choices is described in [Configuration](configuration.md#choices).

- **Server exports** decide for every player: synced by state bags, kept after a restart (unless `persist = false`).
- **Client exports** are local to one player: preview, readiness, any IPL.
- **Start order does not matter**: a call made before disdev-ipl is ready is kept and run as soon as it is (it returns `true, 'queued'`).
- **Every call is checked**: an invalid call changes nothing and returns `false` with a reason. No client can change the shared state: there is no network event from the clients.
- **Cheap to call**: a call that changes nothing is ignored (no disk write, nothing sent), and the changes of many calls are sent together, at most once every 250 ms. Each real change still reaches every player: if a player can trigger your call (a button, a menu), limit it on your side.
- **Sign texts are plain text**: `~`, `<` and `>` (game formatting codes) are refused.

## Server exports

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Sets choices for every player. `choices` is merged over what is already set. `opts.persist = false` keeps the change until the next restart only.

```lua
local ok, reason, detail = exports['disdev-ipl']:SetStyle('executive.office.arcadius', {
    style = 'rich',
    options = { booze = true, cash_01 = true },
})
if not ok then print(reason, detail) end
```

### GetStyle

```lua
choices, reason = exports['disdev-ipl']:GetStyle(id)
```

Returns the effective choices (every field filled, defaults merged), or `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Removes the choices set by the API or the console for this interior: back to `config.lua`, then to the catalogue default.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled and IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Loads (`true`) or unloads (`false`) an interior for every player. Interiors that share the same place (`exclusiveWith`) unload each other. `IsEnabled` is `true` only if the interior is enabled and available on this build. Rooms the game always has on the map have no switch (`switchable` is `false` in `GetInterior`): `SetEnabled(id, false)` answers `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Choices seen by one player only (for example the owner of an apartment and the guests you also give the view to). `nil` choices clear the view. Views are removed when the player leaves. A view is not secret: it travels in a state bag that other clients can read, so do not put private data in a sign text.

```lua
-- the owner and a guest see the same decoration
for _, playerId in ipairs({ owner, guest }) do
    exports['disdev-ipl']:SetPlayerView(playerId, 'apartment.penthouse.eclipse1', { style = 'regal' })
end
-- back to the shared style
exports['disdev-ipl']:SetPlayerView(guest, 'apartment.penthouse.eclipse1', nil)
```

### ListInteriors

```lua
list = exports['disdev-ipl']:ListInteriors(filter)
```

`filter` is optional: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Each item: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Arcade (`casinoheist.arcade.main`): the fortune teller machine that hides the stairs to the basement, closed (`false`) or open (`true`, the factory value), the same for every player and kept like a console change (`opts.persist = false`: until the next restart). Shortcut of `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Plug it on your own rules (owner of the arcade, job, item...): DisDev IPL never decides who may open it.

```lua
-- your resource, server side: the owner opens the secret passage
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

The full catalogue entry and its state: the fields of `ListInteriors` plus `coords` (vector3), `entry` (vector4 or nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` and `choices` (effective choices).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Reasons

| Reason | Meaning |
|---|---|
| `unknown_interior` | The id is not in the catalogue. |
| `invalid_choice` | A value is not allowed; `detail` is the message with the possible values. Nothing was applied. |
| `needs_build` | The interior needs a newer game build; `detail` is that build. |
| `enhanced_only` | The interior exists only on GTA V Enhanced. |
| `disabled` | The interior is in `Config.Disabled`. |
| `not_switchable` | The place is always part of the map, nothing would change; `detail` is the id of the place it comes with, if any (a room of the Cayo Perico island). |
| `invalid_player` | `SetPlayerView` got a player who is not connected. |
| `too_many_views` | Too many views for this player. |
| `not_ready` | Too many calls waiting while disdev-ipl starts. |

### Server event

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Client exports

### Preview and EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Shows choices to this player only, for a moment (a decoration shop). The preview is removed when the player leaves the interior, or with `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

The choices applied for this player, or `nil, 'not_active'` if the interior is not loaded.

### IsReady and OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` calls `cb(interiorHandle)` once, when the interior is loaded and set (at once if it already is). Use it to place your own objects.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

The catalogue id of the managed interior at these coordinates, or `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl and UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Any IPL of the game, with a build check when its build is known. Local to this player. The IPL names are listed on [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors and GetInterior

The same as on the server, with the availability checked against this player's game, plus `conflict` (a custom MLO was found at this place) and, in `GetInterior`, `ready`.

### Client event

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```

Sent when the player enters the interior and each time something in it changes, not when a change elsewhere leaves it as it was.
