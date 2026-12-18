# Catalogue format

Every interior of disdev-ipl is one JSON object in `disdev-ipl/data/<pack>.json`. A data file is a plain
JSON array of entries, one file per DLC pack (`basegame.json`, `mpexecutive.json`, ...). The resource reads
every file listed in `data/index.json`, or every known pack file when there is no index.

Run `node tools/check.mjs` after any change: it validates the catalogue, compares the entity sets with the
game scripts when they are available, and runs the offline Lua tests.

## Entry

```json
{
  "id": "executive.office.arcadius",
  "name": "Arcadius Business Center office",
  "family": "executive",
  "group": "online",
  "dlc": "mpexecutive",
  "minBuild": 1604,
  "enhancedOnly": false,
  "coords": [-141.29, -620.91, 168.82],
  "entry": [-141.39, -618.46, 168.82, 340.0],
  "archetype": "ex_dt1_02_office_02b",
  "radius": 120,
  "default": true,
  "ipls": { "base": [], "byStyle": { "warm": ["ex_dt1_02_office_01a"] }, "remove": [] },
  "styles": { "default": "warm", "values": ["warm"] },
  "styleSets": {},
  "tint": null,
  "tints": {},
  "variants": {},
  "options": { "booze": { "sets": ["office_booze"], "default": true } },
  "timecycles": [],
  "exclusiveWith": [],
  "signage": "organisation_name",
  "special": [],
  "sources": ["S1", "S2"],
  "verified": null,
  "notes": ""
}
```

## Rule: the game's normal state is the default

DisDev IPL makes every IPL of the game reachable, as the game loads it. What the game loads in its normal state is
loaded by default (`default: true`, the default style, the IPLs of that style), even where many servers put a custom
MLO: nothing is left out "to be safe". A server with its own MLO at the same place disables that place
(`Config.Disabled` in `config.lua`, the switch of the `/ipl` menu, or `SetEnabled(id, false)`), and the archetype check already leaves a
place alone when it sees another MLO there. Only mission and event states (destroyed, cutscene, seasonal) start off.
Example: `world.hospital.pillbox` loads `rc12b_default` in its normal style, as the game does (the damaged ward
`rc12b_hospitalinterior` belongs to the destroyed style only); replace it with your MLO by disabling this place.

## Fields

| Field | Form | Meaning |
|---|---|---|
| `id` | `family.place.variant`, lower case | Stable identifier used by the API, the console and `Config.Interiors`. |
| `group` | `world`, `online`, `northyankton`, `cayoperico` | Links the entry to `Config.Groups`. Required. |
| `dlc`, `minBuild`, `enhancedOnly` | pack name, build, boolean | Skipped (with one console line) when the server build is lower or the client is not Enhanced. |
| `coords` | `[x, y, z]` | A point inside the interior. With an `archetype`, the interior of that type is looked up there first (`GetInteriorAtCoordsWithType`, as the game scripts do), so use the coordinates the game scripts use when known; otherwise `GetInteriorAtCoords`. |
| `entry` | `[x, y, z, h]` or `null` | Walkable entry point (player position) for the teleports of the menu and the debug tool. `null`: the teleport loads the collision at `coords`, looks for a floor with probes down from a little above them (and a few metres around) and puts the player on the nearest one inside the place; none = the player stays where he was and is told. Measure one in game with `/ipldebug entry`. |
| `entryVerified` | `false`, or absent | `false` = a candidate entry point taken from a source (S5, S11), not measured in game yet. The teleport keeps it only when a floor with room is right under it, else it looks for a floor at `coords` as without entry. Remove the field once the point is measured (`/ipldebug entry` prints the line). Absent = measured. |
| `archetype` | string, list of strings, or `null` | MLO name(s) expected at `coords`. Another archetype there means a custom MLO: the entry is left alone. `null` = no check. |
| `radius` | metres | The entity sets are applied when the player comes this close. |
| `default` | boolean | Active out of the box. Mission and event states (destroyed, cutscene) start off. |
| `ipls.base` / `ipls.byStyle` | lists of IPL names | Always requested / requested for one style. |
| `ipls.remove` | list of IPL names | Removed while the entry is active, given back when it is not. |
| `ipls.room` | list of IPL names | File that places the room, loaded by the game itself. Never requested at start; removed when an admin switches the place off, given back when it is on again (see "Switch"). |
| `styles` | `{ default, values }` | One style active at a time, made of `ipls.byStyle[style]` and `styleSets[style]`. |
| `styleSets` | `{ "<style>": ["set", ...] }` | Entity sets of each style. An empty list is allowed. |
| `tint` | `{ sets, default, max, min }` or `null` | Main colour group (`SetInteriorEntitySetColor`). `min` (optional, 0 when absent) = lowest index the game uses. |
| `tints` | `{ "<name>": { sets, default, max, min } }` | Extra colour groups. |
| `variants` | `{ "<group>": { default, values: { "<value>": { sets, ipls, objects } }, styles? } }` | Exclusive choices besides the style; `default: null` = none. |
| `options` | `{ "<name>": { sets, ipls, objects, default, styles? } }` | Independent switches. |
| `objects` of a variant value or an option | list of `model@x,y,z,heading[,pitch,roll][~tint][#room]` | Objects the game script creates itself (arcade cabinets, the hidden door of the arcade): local to each player, frozen, created while he is near the interior and the choice is on (in its style), deleted when it goes off or he leaves. `pitch,roll` = the other two angles (rotation order 2), `~tint` = `SET_OBJECT_TINT_INDEX`, `#room` forces its room (`FORCE_ROOM_FOR_ENTITY`). An option or a value needs sets, IPLs or objects. |
| `styles` of a variant group or an option | list of style values | Optional: the styles where it exists (absent = every style). In another style its sets and IPLs are not loaded, the menu hides the row and the code to copy leaves it out. Only from a source (S5: `am_mp_arcade` sets the ceiling, murals, neon art, screens, trophies and plushies only in the renovated arcade). Numbered options of one series share the same list. |
| `yacht` | `{ at: [x, y, z, heading], jacuzzi }` | Yacht superstructure. The game loads only the hull IPLs and creates the rest as objects (S5 `freemode`); the resource builds the choices from the yacht position of the game table (`at`, S5 `mp_prop_special_global_block`): one style per model (Orion, Pisces, Aquarius), then per model the colour (16, tint of the model and of the jacuzzi water), the railings (with the colour parts and the radar masts) and the lighting (8). `jacuzzi: false` leaves the jacuzzi water out (Agency yachts). Such an entry has `styles: null` and no `styleSets` or `variants`. Code: `shared/yacht.lua`. |
| `timecycles` | `[{ room, name }]` | Room timecycle modifiers. |
| `exclusiveWith` | list of ids | Entries that use the same place; enabling one disables the others. Must be mutual. |
| `signage` | sign name or `null` | Name drawn on a render target (organisation, club). |
| `special` | list of tags | Behaviours that need code (see below). |
| `roomStays`, `partOf` | boolean, id | Optional: what was measured about switching the place off (see "Switch"). |
| `sources`, `verified`, `notes` | | Where the data comes from, the build it was checked on in game, free notes. Ignored by the resource. Codes: S1 IPL dump, S2 MLO dump, S4/S5 decompiled game scripts, S6 bob74_ipl, S7 GTA Wiki, S8 the in-game purchase website (Maze Bank Foreclosures, Dynasty 8 Executive, arenawar.tv...) whose choices the styles, tints and options mirror, S9 the entity sets declared in the `.ytyp` files (PlayVFreeroam dump, MIT), S10 the full list of IPL names (triaxfin/gta5ipls, names only), S11 teleport points of other tools (storm37000/online_interiors, MenyooSP: coordinates only, facts), S12 decompiled scripts of the Enhanced version. |

## Switch

Many rooms are placed by a file the game loads by itself: `ipls.room` names it, so that switching the place off takes the
room away. Some rooms have no such file that works. `Choices.switchable` decides, from the entry alone, whether switching
the place off changes anything. It does when the place has an IPL (`base`, `byStyle`, `room`, `remove`, or the one of a
choice), a special tag, or factory decor (entity sets outside the ones of its style, which hold its walls, or objects).
Otherwise it has no switch in the menu, `SetEnabled` answers `not_switchable`, and its options keep their own switches.

- `roomStays: true`: the room is still a valid, ready interior once the IPLs of the place are removed. The menu says it when the
  place is off. Worked out for a room without any IPL.
- `partOf: "<id>"`: the room exists only while that other place is on.

To find the file of a room: an IPL of the game dumps that holds its archetype at its position, for which `IsIplActive` is
true at start, and after whose `RemoveIpl` `GetInteriorAtCoordsWithType` no longer returns the same handle there (another
room further away may answer instead). Do not test the old handle: `IsValidInterior` stays true for it once the room is gone.

The places concerned are listed in `tests/fixtures/switches.json`: the Lua tests compare it with the catalogue, the site
and the browser preview of the menu read it. Update it when a test says so.

## Special tags

| Tag | Behaviour |
|---|---|
| `northyankton` | North Yankton minimap while the map is loaded. |
| `cayoperico-island` | Island streaming and minimap on approach (build 2189 or later). |
| `exteriorCull:<model>` | Hides an exterior model that shows through the walls while inside. |
| `mansionGenericSwap:<ipl>` | Removes the generic LOD of a villa within 200 m. |
| `hideModel:<model>@x,y,z` | Hides one world model that sits inside the interior. |
| `yachtWater` | Jacuzzi water of the yacht. |
| `object:<model>@x,y,z,heading[#room]` | Local frozen object placed by the game script (not part of the interior), always there while the player is near, deleted when he leaves; `#room` forces its room (`FORCE_ROOM_FOR_ENTITY`). Same text as `objects`; an object that depends on a choice goes in `objects` of the option or variant instead. |
| `officeSafeDoors` | Office safe doors (not handled yet). |

## Signs

`signage` names a definition: `organisation_name` (CEO offices) and `biker_club_name` (MC clubhouses) are built in
(`disdev-ipl/shared/catalogue.lua`). A data file written as `{ "interiors": [...], "signage": { "<name>": {...} } }`
may add or replace definitions. Values come from the game scripts (`am_mp_property_int`).

| Field | Value | Meaning |
|---|---|---|
| `renderTarget` | string | Named render target registered for the sign. |
| `model` | string | Model linked to the render target (the prop that shows the sign). |
| `scaleform`, `method` | string | Scaleform movie and the method that sets the text. |
| `params` | list | Method parameters in order: `"$text"` = the sign text (literal string), `"$style"` = `styleParam[style]` of the interior (0 if absent), numbers, booleans, other strings. |
| `styleParam` | `{ "<style>": int }` | Value of `"$style"` for each style of the interior (the office sign follows the decor). |
| `rect` | `[x, y, width, height]` | Draw rectangle on the render target. Default `[0.5, 0.5, 1.0, 1.0]`. |
| `gfxAlign` | `[h, v]` | `SET_SCRIPT_GFX_ALIGN` around the draw (73 = ignore the safe zone). |
| `largeRt` | boolean | `SET_SCALEFORM_MOVIE_TO_USE_LARGE_RT` once the text is set. |

## Pictures (`data/previews.json`)

One object per interior id: `main`, then `styles`, `tints`, `options` and `variants.<group>` map a value to a game picture
`dict/texture` shown by the menu (names only, loaded from the game). `source` says where the names come from.
`verified` (optional) lists the parts whose names were checked against the game scripts (`"main"`, `"styles"`,
`"variants.mural"`...); the other parts are deduced from the order of the purchase website.
`gallery` (optional) is a list of more pictures of the place, in order (24 at most, no duplicate, never `main` again);
`styleGallery` (optional) maps a style value to a list shown only while that style is chosen. The menu shows them in
its gallery after the pictures of the current choices (`docs/NUI.md` 7.7). Their dictionaries go through the same
build check as the others (`tools/check-places.mjs`, table `DICT_BUILDS`).

## Place checks (`tools/check-places.mjs`)

Run by `tools/check.mjs`. Errors: a style lacking a base set the other styles have (exceptions listed in the tool with
their proof), an entry point equal to the coordinates, an entity set found in none of the cited source files (`S5:<script>`,
`S6:bob74_ipl/<path>`, with `--sources <dir> --fetch` or `DISDEV_IPL_SOURCES`), a variant group or style partly pictured.
Warnings: a teleport that lands at an MLO origin (needs `--gta-data` or `DISDEV_GTA_DATA`), options or tints partly pictured.
