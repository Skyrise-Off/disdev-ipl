# In-game menu `/ipl`: NUI contract

Contract between the Lua side (`disdev-ipl/client/menu*.lua`, `disdev-ipl/server/menu*.lua`) and the page in
`disdev-ipl/web/`. The Lua side follows this file exactly; the page may rely on every field written here and on
nothing else.

## 1. Page

| Item | Value |
|---|---|
| `ui_page` | `web/build/index.html` |
| `files` | `web/build/index.html`, `web/build/**/*` |
| Vite | `base: './'`, `build.outDir: 'build'`, no source maps, minified |
| Callback URL | `https://disdev-ipl/<name>` (POST, JSON body, JSON answer). Use `GetParentResourceName()` when it exists, `disdev-ipl` otherwise |
| Hidden by default | the page shows nothing until it receives `open`, and hides itself on `close` |

Esc and the close button: the page hides itself **at once** and posts `close`. The Lua side never listens to keys
in the big menu (no thread while it is open); panel: one key command and one 500 ms thread (section 7).

## 2. Messages Lua -> NUI

Every message is `window.postMessage({ action, data })` (`SendNUIMessage`).

### 2.1 `open`

Sent once each time `/ipl` opens the menu. Replaces everything the page held (a second `open` = fresh start).

```jsonc
{
  "lang": "fr",                  // language of the game (GetCurrentLanguage), "en" when the game language has no file
  "strings": { "title": "Intérieurs", ... }, // every text of the menu: en.json, then the game language over it
  "build": { "number": 3889, "label": "Legacy" },
  "persist": true,               // false = show the permanent banner strings.persist_off
  "canTeleport": false,          // debug tool open for this admin: show "Go there" on the detail
  "families": [                  // in display order (base game first, then the order of the updates)
    { "id": "executive", "count": 7, "usable": 7 }  // usable = interiors available on this build
  ],
  "interiors": [ /* Summary, see 4.1, catalogue order (sorted by id) */ ],
  "revision": 42                 // order of the state changes on the server (see 2.3)
}
```

A second `/ipl` less than 1 s after the snapshot, while the menu is open, is ignored by the server (no second `open`).

### 2.2 `changed`

Another admin (or the server console, or another resource through the exports) changed interiors while the menu is
open. Update the rows and, if it is the open detail, its choices. Never sent for the admin's own action (its answer
already holds the new state). Changes made in the same quarter of a second come in one message.

```jsonc
{
  "by": "PlayerName",            // FiveM name of the admin, null when the change came from the console or a resource
  "items": [ { "id": "executive.office.arcadius", "summary": { /* 4.1 */ }, "choices": { /* 4.3 */ } } ],
  "revision": 43                 // see 2.3
}
```

More than 20 items (a reset all, a console `reset all`): the server sends it as a latent event, so it can arrive
**after** a newer answer or a newer `changed`. The page must apply the rule of 2.3.

### 2.3 `revision` (order of the changes)

`revision` is an integer that grows by one at each change of the state on the server (menu, console, exports). It is in
`open`, in every `changed` and in every callback answer that went to the server (`answer.revision`). The page keeps
the highest revision it applied (`open` sets it). A `changed` whose `revision` is **lower than or equal to** the kept
one is old news: ignore it. Answers are applied as they come, then raise the kept revision. `picture` and `close`
answers have no revision.

### 2.4 `close`

The Lua side closed the menu (focus already given back). Hide the page, drop pending toasts and modals.

```jsonc
{ "reason": "no_access" }        // "no_access" (show strings.err_no_access as a last toast is optional),
                                 // "stopped" (resource stops); a teleport does not close the menu (section 7.2)
```

## 3. Callbacks NUI -> Lua

Every answer holds `ok` (boolean). When `ok` is false: `reason` (code, section 5) and sometimes `detail`.
The Lua side answers every callback, at the latest after 5 s (`reason = "timeout"`). Callbacks that change the state
are checked again by the server (ACE, menu open, values against the catalogue, 8 actions per 2 s, 8 KB).

| Name | Body | Answer when `ok` |
|---|---|---|
| `close` | `{}` | `{ ok }` - focus given back, pictures released, server told |
| `getInterior` | `{ id }` | `{ ok, interior }` - Detail (4.2) |
| `apply` | `{ id, patch }` | `{ ok, choices, summary, undo }` |
| `setEnabled` | `{ id, on }` | `{ ok, summary, turnedOff, undo }` - `turnedOff` = `[ { id, summary } ]` switched off by `exclusiveWith` |
| `reset` | `{ id }` | `{ ok, choices, summary, undo }` - back to config.lua, else the factory value |
| `resetAll` | `{}` | `{ ok, interiors, undo }` - `interiors` = `[ Summary ]` of the interiors that were modified |
| `undo` | `{}` | `{ ok, items }` - `items` = `[ { id, summary, choices } ]` put back |
| `teleport` | `{ id }` | `{ ok }` - the menu stays open, the panel follows (section 7.3) |
| `picture` | `{ ref }` | `{ ok, url }` - `url` = `https://nui-img/<dict>/<texture>`; client only, no server call |

### 3.1 `apply` patch

Only the fields that change, same shape as Choices (4.3), every field optional:

```jsonc
{ "style": "warm" }
{ "tint": 3 }
{ "tints": { "walls": 2 } }
{ "variants": { "bed": "messy" } }      // false = none
{ "options": { "cash_01": true, "cash_02": true, "cash_03": false } }  // a whole series in ONE apply
{ "sign": "My Company" }                // "" = default name of the game; at most 32 characters, no ~ < > or control
```

One click = one `apply`. A quantity of a series (4.2 `series`) = one `apply` with every option of the series
(the first N on, the rest off). A refused patch changes nothing; the page puts the control back to the state it held.

### 3.2 Undo

Every `apply`, `setEnabled`, `reset` and `resetAll` that changed something answers `undo = true`: the server keeps,
for this admin, one way back for 6 s (it accepts it up to 8 s for the network). Show the toast `strings.applied` with
the button `strings.undo` for 6 s. A new action replaces the previous way back (one undo only). `undo = false` when
nothing changed (same value): show no toast.

`undo` puts back exactly what was there before (also the "modified" mark and the interiors that `exclusiveWith`
switched off). Refused with `undo_expired` after the delay, and with `undo_changed` when somebody else changed one of
these interiors since (nothing is put back then).

### 3.3 `picture`

Ask only when the image becomes visible (row on screen, hovered or active style). `ref` must be a reference received
in `summary.picture` or `interior.pictures` (`gallery` and `styleGallery` included); anything else answers `{ ok: false }`. The Lua side keeps at most 6
texture dictionaries loaded (the least recently used is released, but never before 1.5 s after its picture was
answered, so the page has time to decode it), loads at most 2 at the same time, and releases them all on close. A
texture missing in the game is remembered until the next opening (asking again answers `{ ok: false }` at once); a
dictionary that did not load in 2 s is not remembered (asked again next time). On `{ ok: false }`: neutral card (`strings.picture_none`),
never a broken image. Loading can take up to 2 s.

## 4. Data

Empty Lua tables are sent as `[]`: read every map (`choices.tints`, `choices.options`, `pictures.styles`...) as
"array or object", never assume an object.

### 4.1 Summary

```jsonc
{
  "id": "executive.office.arcadius",
  "name": "Arcadius Business Center",   // English name of the catalogue: use strings["interior.<id>"] when present
  "family": "executive",
  "dlc": "mpexecutive",
  "available": true,                    // false = read only, show the reason
  "reason": null,                       // "needs_build" | "enhanced_only" | "disabled" | null
  "needBuild": null,                    // build needed when reason = "needs_build"
  "enabled": true,
  "modified": false,                    // changed by the menu, the console or a resource (filter "Modified")
  "style": "warm",                      // effective style, null when the interior has none
  "keptBy": [ { "id": "...", "name": "..." } ], // places still on that keep an IPL of this one loaded while it is off
                                        // ([] = none; absent = this place shares no IPL with another one)
  "picture": "dict/texture"             // main game picture, null = neutral card (added by the client)
}
```

### 4.2 Detail (`getInterior`)

Summary fields, plus:

```jsonc
{
  "default": true,                      // enabled when nobody changed it
  "switchable": true,                   // false = switching it off would change nothing: no « Actif » switch (4.4)
  "roomStays": false,                   // true = the room stays on the map once the place is off
  "partOf": null,                       // { id, name } of the place it comes with (rooms of the Cayo Perico island)
  "styles": { "default": "warm", "values": ["warm", "rich"] },        // null = no style section
  "tint": { "min": 0, "max": 9, "default": 0 },                       // null = no tint section
  "tints": [ { "name": "walls", "min": 0, "max": 9, "default": 0 } ], // secondary tints (More options)
  "variants": [ { "name": "bed", "default": "tidy", "values": ["messy", "tidy"], "allowNone": false } ],
  "options": [ { "name": "booze", "default": false } ],               // switches that are not in a series
  "series": [ { "name": "cash", "items": ["cash_01", "cash_02", "cash_03"] } ], // numbered options, in order
  "signage": true,                      // show the sign field
  "signMax": 32,
  "exclusiveWith": [ { "id": "world.hospital.pillbox_destroyed", "name": "...", "enabled": false } ],
  "choices": { /* 4.3 */ },
  "canTeleport": false,
  "mlo": false,                         // a custom MLO is loaded here (seen by this client): show strings.reason_mlo
  "pictures": {                         // null = no game picture; every map may be [] (empty)
    "main": "dict/texture",
    "styles": { "warm": "dict/texture" },
    "tints": { "3": "dict/texture" },
    "options": { "booze": "dict/texture" },
    "variants": { "bed": { "messy": "dict/texture" } },
    "gallery": [ "dict/texture" ],                    // more pictures of the place, in order (7.7); [] = none
    "styleGallery": { "warm": [ "dict/texture" ] }    // more pictures of one style only (7.7); [] = none
  }
}
```

- `series`: options named `<name>_NN` or `<name>NN`, at least 3 of them; shown as one "Quantity" control (0 to the
  number of items). Quantity = number of the first items switched on. "Detail" shows the switches one by one.
- `allowNone`: offer "None" (`variants: { group: false }`) only when true.
- `styles` (optional, on a variant group, a series and an option): the styles where it exists. In another style the row is
  hidden and named in one muted line `strings.only_in_style` (styles, first names + …) under the sections of « Plus d'options ».
- `exclusiveWith`: when switching on, if one of them is `enabled`, ask `strings.exclusive_confirm` first.
- Ids of the catalogue are never shown raw: `strings["value.<name>"]` for styles, values, options, groups and series,
  else the name made readable by the page (`swag_guns` -> "Swag guns"). Interior names: `strings["interior.<id>"]`,
  else `name`. Families: `strings["family.<id>"]`, else the id made readable.

### 4.3 Choices (effective state)

```jsonc
{
  "style": "warm",                      // or absent
  "tint": 0,                            // or absent
  "tints": { "walls": 0 },
  "variants": { "bed": "tidy" },        // false = none
  "options": { "cash_01": true, "booze": false },
  "sign": "My Company"                  // absent = default name
}
```

### 4.4 Switch

`switchable` is worked out from the catalogue by `Choices.switchable` (`docs/catalogue-format.md`, "Switch"), the same for
the menu, the exports and the console. The page never holds a list of places. One sentence at most, under the header of
the sheet and at the top of the panel (`web/src/lib/switchNote.ts`):

| Case | Shown |
|---|---|
| no switch, nothing to set | `switch_always`; no code, no reset |
| no switch, comes with another place that is off (or nothing to set) | `switch_part_of` with its name |
| no switch, settings | the settings only, no sentence |
| off, `keptBy` not empty | `switch_kept_by` with the names |
| off, `roomStays` | `switch_room_stays` |

A place without a switch is always `enabled` (or follows `partOf`), so the list and the counters are right, and only its
choices can make it `modified`. A change also sends `changed` for the places that share an IPL with it or come with it.

## 5. Refusal codes

| `reason` | Text (key of `strings`) |
|---|---|
| `invalid_choice` | `err_invalid` with `detail` (English text of the server, lists the possible values) |
| `too_fast` | `err_too_fast` |
| `no_access` | `err_no_access` (a `close` message follows) |
| `no_debug` | `err_no_debug` |
| `timeout` | `err_timeout` |
| `undo_expired` | `err_undo_expired` |
| `undo_changed` | `err_undo_changed` |
| `needs_build` | `reason_needs_build` with `detail` = build |
| `enhanced_only` | `reason_enhanced_only` |
| `disabled` | `reason_disabled` |
| `not_switchable` | `err_not_switchable` |
| `unknown_interior`, `not_open`, `not_ready`, `too_large`, `error` | `err_generic` |

## 6. Texts

`strings` holds every key of `disdev-ipl/locales/en.json`, replaced by the game language file when it has the key.
Placeholders `%s` and `%d` are filled in order by the page. The page writes every sentence; the Lua side only sends
codes and values (except `detail` of `invalid_choice`). Keys: see `locales/en.json`; families `family.<id>`, labels
`value.<name>`, interiors `interior.<id>` (optional, fallback rules in 4.2).

## 7. Panel of the place, code to copy

Sections 1 to 6 stay valid; this section adds to them. No new network
event and no new server rule: the panel is the same menu shown another way (the player stays in the server's
"menu open" list while the panel is shown, every request is checked as in 3).

### 7.1 Two modes

| Mode | Shown | Focus |
|---|---|---|
| `menu` | catalogue + detail, dimmed backdrop | `SetNuiFocus(true, true)` |
| `panel` | small panel on the right: the place where the player stands only, no backdrop | cursor mode `SetNuiFocus(true, true)` + `SetNuiFocusKeepInput(true)` (the player walks, the mouse works the page; `KeepInput(false)` while a text field has the focus, see `typing`), or look mode `SetNuiFocus(false, false)` (page still shown, the mouse turns the camera) |

Panel in cursor mode: one thread each frame (only then) disables the mouse and combat controls of the game:
look (1, 2, 5, 6), weapon wheel and weapon pick (12-17, 37, 261, 262), attack, aim and melee (24, 25, 140-142, 257,
263, 264), the same in a vehicle (66-70, 91, 92, 99, 106, 114, 115), pause (199, 200, 322) and chat (245). Walking,
sprint, jump and crouch stay with the player.

The page keeps the catalogue, search, filter and scroll while in `panel` mode. Switching modes never sends `close`
to the server; only the close button and Esc (cursor mode) close everything, as in section 1.

### 7.2 Messages Lua -> NUI (new or changed)

| `action` | `data` |
|---|---|
| `open` (new fields) | `here = { ids = [ "id", ... ] }` places at the player's position when the menu opened (ordered, first = shown); `key = "F3"` label of the panel key, `""` when the player has no key bound |
| `here` | `{ ids = [ ... ], pinned = boolean? }` sent only in `panel` mode and only when the list changed (two equal reads in a row, about 1 s). `ids = []` = no catalogue place here: show the empty state. `pinned = true` right after a teleport (target kept 3 s) |
| `teleportFailed` | `{ id, text }` after an accepted `teleport` to a place without entry point where no floor was found: the player stayed where he was. In `travel` mode: back to `menu`, error toast `text` |
| `focus` | `{ cursor = boolean, key = "F3" }` cursor mode (true) or look mode (false), after the key or the `look` callback |
| `hud` | `{ hidden = boolean }` hide the panel while the game pause menu is open |

`close` with `reason = "teleport"` is **no longer sent**: after a successful `teleport` the Lua side sends
`here { ids = [id], pinned = true }` once the screen fades in, and the page shows the panel.

### 7.3 Callbacks NUI -> Lua (new or changed)

| Name | Body | Answer when `ok` |
|---|---|---|
| `setMode` | `{ mode = "panel" \| "menu", id? }` | `{ ok, here = { ids } }`. `panel`: starts the position check (one thread, 500 ms, only while the panel is shown); with `id` ("Edit on the spot"), answers `ok = false, reason = "not_here"` when `id` is not in `here.ids`. `menu`: stops it |
| `look` | `{ on = boolean }` | `{ ok }`. `true` = look mode (focus given back to the game), then a `focus` message. The key command switches too; a press heard by both switches once (300 ms) |
| `typing` | `{ on = boolean }` | `{ ok }`. Sent by the page (`lib/typing.ts`) when a text field (`input` other than check box, radio, range, button; `textarea`; `contenteditable`) takes (`true`) or loses (`false`) the focus. Panel in cursor mode: `true` = `SetNuiFocusKeepInput(false)` (the game gets no key), `false` = `KeepInput(true)` again. Big menu: stored, no effect. Reset to `false` at each opening and close. Menu closed or not a boolean: `ok = false` |
| `snippet` | `{ id, format = "config" \| "script" \| "natives", choices, enabled? }` | `{ ok, text, empty }`. Built by the client from its own catalogue (only what differs from the factory values); `enabled` (optional boolean) = the on/off state the page shows, else the Lua side reads its state bag (up to 250 ms late after a `setEnabled`); `choices` checked with `DisDevIpl.Choices.validate` first; `text` at most 16 KB; `empty = true` when the place is at factory settings. Unknown id, unknown format, invalid choices: `{ ok = false, reason = "error" }`; choices over 8 KB of JSON: `reason = "too_large"`. Client only, no server call |
| `teleport` (changed) | `{ id }` | `{ ok }`, then the page switches to `panel` (no `close` any more) |

Copy to the clipboard is done by the page (hidden `textarea` + `document.execCommand('copy')`); no callback.

### 7.4 Page rules

- `here` / `open.here`: show the first id; more than one = compact row of the places under the title bar of the panel
  (`strings.panel_places` as its label for screen readers), outside the scrolled part, visible in look mode too. A place picked by hand
  stays while the list of ids does not change.
- Detail footer: `strings.edit_here` when the detail id is in `here.ids` (then `setMode { mode = "panel", id }`),
  else `strings.teleport` when `canTeleport`, else nothing. Header chip `strings.here_chip` when `open.here.ids` is not empty;
  a click opens the detail of the place, brings its row into view in the list (filter and search cleared when it is
  outside them) and lights it a moment.
- Arrow above the panel: `setMode { mode = "menu" }`, then open the detail of the place shown (empty state: catalogue).
- "Go there": the big menu is hidden at the click (refused: shown again with the toast); the panel appears with the
  `here` message. Safety net of the page: no `here` 12 s after an accepted `teleport` = panel on the target anyway.
- Look mode: controls disabled, banner `strings.look_hint` (key) or `strings.look_no_key` (`key = ""`; shown in cursor
  mode too). Tooltip of « Regarder autour »: `strings.look_tip` (key) or `strings.look_tip_no_key`. In cursor mode
  the page listens to the key itself when its label is a plain key (F1-F12, a letter, a digit) and calls `look`.
- Drag: by the title bar only; position kept in `localStorage` (`disdev-ipl:pos:menu`, `disdev-ipl:pos:panel`) as
  fractions (0 to 1) of the free space; clamped so the whole block (panel arrow included) stays on screen with an
  8 px margin, again on resize and on load; double-click on the title bar or `strings.move_reset` = factory place.
  Confirm modals stay centred on the screen.
- Code section (detail and panel, folded by default): segmented `config` / `script` / `natives` (last choice in
  `localStorage` `disdev-ipl:code`), ask `snippet` again after each state change of the place only while unfolded.
  « Copier » sits in the header of the section. Panel: styles as compact rows, the active one brought into view when a
  place opens; MLO or unavailable place: no « Actif » switch and no footer. Place without a switch: 4.4.

### 7.5 Pictures that follow the choices

`pictures` (4.2) and the `picture` callback (3.3) do not change. Page rules:

- Big picture of the detail: hovered choice -> last clicked choice that has a picture -> active style -> `main` ->
  neutral card. The last clicked choice stays until another control is clicked or the interior changes. Caption
  `strings.picture_game_of` with the label of the choice shown, else `strings.picture_game`.
- Summary dots under the picture: one per current choice that has a picture (style, variants, options on, tints;
  6 at most), hidden under 2; click = show it (`strings.picture_dot` as label).
- Thumbnails (16:9) on option rows, variant values and tint swatches that have a picture; in a section where some
  rows have one, the others keep an empty box of the same size. Ask a thumbnail only when its row is visible and its
  section unfolded. Panel: thumbnails only (no big picture), hovered thumbnail shown larger beside the panel.

### 7.6 New texts

`here_chip`, `edit_here`, `panel_catalogue`, `panel_catalogue_help`, `panel_places`, `panel_none`, `panel_none_help`,
`panel_open_catalogue`, `look`, `look_hint`, `look_no_key`, `keymap_panel` (read by Lua for `RegisterKeyMapping`),
`err_not_here`, `code`, `code_config`, `code_script`, `code_natives`, `code_help_config`, `code_help_script`,
`code_help_natives`, `code_copy`, `code_copied`, `code_copy_failed`, `code_nothing`, `move_reset`, `move_hint`,
`picture_game_of`, `picture_dot`, `picture_label` (caption label « Mobilier : Ensemble 2 »), `look_tip`, `look_tip_no_key`, `reason_mlo_panel`
(MLO banner of the panel), `sign_fix_chars`, `sign_fix_long` (what to change in a refused sign, detail and panel).
v1.3 (gallery, 7.7): `gallery`, `gallery_help`, `gallery_prev`, `gallery_next`, `gallery_count`, `gallery_total`, `gallery_dot`.
New refusal code: `not_here` -> `err_not_here`.

### 7.7 Gallery of a place (v1.3)

`interior.pictures` (4.2) gets two lists, read from `data/previews.json` by the Lua side (`Pictures.load`), which
already leaves out a malformed name, a duplicate and the main picture:

```ts
interface Pictures {
  // ...main, styles, tints, options, variants (4.2)
  gallery?: string[];                                 // "dict/texture", in order; [] when none
  styleGallery?: Record<string, string[]> | never[];  // style value -> list; [] when none
}
```

No new message and no new callback: every picture is asked with `picture` (3.3). Page rules:

- Order of the gallery (`web/src/lib/gallery.ts`, `galleryItems`): pictures of the current choices (the summary dots
  of 7.5), `main`, `styleGallery[active style]`, `gallery`; each picture once.
- Big menu: the big picture of the detail is the gallery. Arrows on its sides (2 pictures or more), dots under it
  (`strings.picture_dot` for a choice, `strings.gallery_dot` "Picture 3 of 12" for the others), above 9 pictures
  the counter `strings.gallery_count` ("3 / 12"). The frame takes the focus (label `strings.gallery_help`): ← and →
  change the picture. Hover preview of a choice (7.5) still wins while the pointer rests on it.
- Panel: « Photos » folded (`strings.gallery` + number of pictures), above « Code »; unfolded = the same 16:9 picture,
  arrows, dots and keys. Nothing is asked while folded.
- Lazy: a picture is asked when it is shown, plus the next one once the current one is on screen. The picture on
  screen stays until the next one has loaded (no blank frame, no size change: 16:9 box); after 150 ms a small wheel
  shows in its corner.
- Missing picture (`{ ok: false }`): dropped from the gallery as soon as it is known (no dot, no arrow stop), the
  arrow goes on to the next one in the same direction. A gallery left with fewer than 2 pictures keeps the height of
  its dot row (the page under it never moves).

### 7.8 In-game photos of the places, pictures that match the choices

Screenshots made in game by DisDev, the same ones as the site (review verdicts OK, redone or acceptable; a place
whose photos do not show it has none). `tools/menu-photos.mjs` resizes them into `web/public/photos/<id>/` (Vite
copies them into `web/build/photos`, covered by `files 'web/build/**/*'`) and writes the list
`web/src/photos.generated.ts` (`a` = angles taken with the default choices, `s` = style value -> photo of that style):

- `<n>.webp`: sharp, 1024x576 WebP q58, for the big picture of the detail (694 px wide at 1080p, 925 at 1440p) and
  of the panel; loaded only when it is the picture on screen (plus the next one of the gallery once it is shown).
- `<n>-s.webp`: small, 384x216 WebP q50, only for the cover (list card) and the style photos (style cards).
- 254 places, 1037 photos, 1573 files, 28.6 MB (27.3 MiB).

No new message, no new callback, no change on the Lua side: a photo is a picture reference `"photo:<id>/<n>"`
(`web/src/lib/photos.ts`) that the page reads from its own files (only a listed photo gets a URL; never sent to
`picture`). **Rule: every picture shows the choice on screen** (never a photo of another style or of another place):

- List card: the cover (first angle), else `summary.picture`, else the neutral card.
- Style card: the photo of that style; the default style without its own photo = the cover; else the game picture of
  the style; else no thumbnail.
- Gallery (big picture and arrows, `currentPictures`): the photos of the active style only (the angles for the
  default style, the one photo of another style: then no arrow and no dot). Without a photo: the game pictures of the
  active style (`styles[v]` + `styleGallery[v]`; the game `main` only for the default style). A place without styles:
  its angles, else the game `main`; the general game pictures (`gallery`, which often show other places) only for a
  place that has nothing to choose. The pictures of the other choices (variants, options, tints) are no longer in the
  gallery: they show on their thumbnails and in the big picture while their choice is hovered or clicked (7.5).
- Hovering a choice that has no picture: neutral card with the name of the place and `strings.picture_none_option`
  (« Pas encore de photo de cette option »), never the picture of something else. Same card for an active style
  without any picture.
- Caption of the big picture: `strings.picture_photo` (« Capture en jeu ») or `strings.picture_photo_of` with the
  label of the style, for a photo; `picture_game` / `picture_game_of` for a game picture.
- No picture at all: neutral card with `strings.picture_none` (« Pas de photo pour ce lieu »).
- The menu closed loads nothing (no timer, no request).

New texts: `picture_photo`, `picture_photo_of`, `picture_none_option`. Changed: `picture_none` (no longer says « in the game »).

### 7.9 Photos of the option values

Made by the « options » mode of the studio photo tool: each value shown alone (everything else as the catalogue has
it), from the view where it changes the picture most. `rapport.json` gives `photos[n].option = { kind, group, value }`;
`tools/menu-photos.mjs` lists them in `photos.generated.ts` as `o`: key `kind|group|value` -> photo number
(`variant|bed|messy`, `option|booze|true`, `series|cash|12`, `tint||3` for the main tint, `tint|walls|2`).

- Files: `<n>-s.webp` 384x216 q50 (thumbnail of the row, swatch or chip) and `<n>-m.webp` 640x360 q55 (the big
  picture while the value is hovered or picked, and the larger thumbnail of the panel). No sharp file.
- Lookups (`web/src/lib/photos.ts`): `optionPhoto`, `seriesPhoto` (level nearest to the quantity on, a tie takes the
  larger one; quantity 0 = the fullest level), `hasOptionPhotos`.
- 7.5 is unchanged except where a picture comes from: the photo of the value first, then the game picture
  (`pictures.options`, `pictures.variants`, `pictures.tints`). Secondary tints have no game picture: thumbnails only
  when the group has photos (`groupTintShown`). A default variant value or tint has its photo too, so it may add a
  summary dot (7.5).
- No new message, no new callback, no new text.
