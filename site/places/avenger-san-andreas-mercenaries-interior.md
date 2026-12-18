---
title: "Avenger (San Andreas Mercenaries interior)"
parent: "San Andreas Mercenaries"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/mercenaries.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Avenger (San Andreas Mercenaries interior)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/mercenaries.avenger.main/1-full.webp' | relative_url }}" alt="Avenger (San Andreas Mercenaries interior), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/mercenaries.avenger.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mercenaries.avenger.main/2-card.webp' | relative_url }}" alt="Avenger (San Andreas Mercenaries interior), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/mercenaries.avenger.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mercenaries.avenger.main/3-card.webp' | relative_url }}" alt="Avenger (San Andreas Mercenaries interior), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;San Andreas Mercenaries&quot; (San Andreas Mercenaries).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-880.0, -2770.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(-880.0, -2770.0, -50.0)" data-done="Copied" aria-label="Copy vector3(-880.0, -2770.0, -50.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-865.29, -2765.56, -49.74, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-865.29, -2765.56, -49.74, 0.0)" data-done="Copied" aria-label="Copy vector4(-865.29, -2765.56, -49.74, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>mercenaries.avenger.main</code><button type="button" class="vcopy" data-copy="mercenaries.avenger.main" data-done="Copied" aria-label="Copy mercenaries.avenger.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('mercenaries.avenger.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('mercenaries.avenger.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('mercenaries.avenger.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Variants

**Cockpit**

<div class="dd-values"><span class="dd-value">Standard<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { control = 'standard' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { control = 'standard' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Autopilot <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { control = 'autopilot' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { control = 'autopilot' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Touch screen**

<div class="dd-values"><span class="dd-value">Installed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { touchscreen = 'installed' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { touchscreen = 'installed' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Seats <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { touchscreen = 'seats' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { touchscreen = 'seats' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Thruster dock**

<div class="dd-values"><span class="dd-value">Installed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { thrusterdock = 'installed' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { thrusterdock = 'installed' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Seats <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { thrusterdock = 'seats' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { variants = { thrusterdock = 'seats' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Shell | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { shell = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { shell = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { shell = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Weapons | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { weapons = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { weapons = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { weapons = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Vehicle workshop | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { vehicle = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { vehicle = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { vehicle = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gold finish | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { gold = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { gold = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mercenaries.avenger.main', { options = { gold = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['mercenaries.avenger.main'] = {
    variants = {
        control = 'autopilot', -- Cockpit: Standard / Autopilot
        touchscreen = 'seats', -- Touch screen: Installed / Seats
        thrusterdock = 'seats', -- Thruster dock: Installed / Seats
    },
    options = {
        shell = true, -- Shell
        weapons = true, -- Weapons
        vehicle = true, -- Vehicle workshop
        gold = false, -- Gold finish
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('mercenaries.avenger.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('mercenaries.avenger.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2023_01</code> <span class="muted">San Andreas Mercenaries</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2944</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>m23_1_dlc_int_01_m23_1</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">not in bob74_ipl</span></dd> </div></dl>

**IPLs**

- Always loaded: <code>m23_1_int_placement_m23_1_interior_0_dlc_int_01_m23_1_milo_</code>

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>control</code> | <code>standard</code> | <code>CONTROL_2</code> |
|  | <code>autopilot</code> <span class="dd-tag">default</span> | <code>CONTROL_1</code> <code>CONTROL_2</code> <code>CONTROL_3</code> |
| <code>touchscreen</code> | <code>installed</code> | <code>touch_screen</code> |
|  | <code>seats</code> <span class="dd-tag">default</span> | <code>seat_no_screen</code> |
| <code>thrusterdock</code> | <code>installed</code> | <code>thruster_dock</code> |
|  | <code>seats</code> <span class="dd-tag">default</span> | <code>seat_no_thruster</code> |

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>shell</code> | Yes | <code>SHELL_TINT</code> |
| <code>weapons</code> | Yes | <code>WEAPONS_MOD</code> |
| <code>vehicle</code> | Yes | <code>VEHICLE_MOD</code> |
| <code>gold</code> | No | <code>GOLD_BLING</code> |

- Notes: Not in bob74. S5 (am_mp_armory_aircraft): the Avenger interior used by the game since San Andreas Mercenaries (the 2017 one, doomsday.avenger.main, is used when the update is off). Same sets as 2017 plus the touch screen or seats, and the Thruster dock or seats (hash names of S9 matched to these names). The interior colour (SET_TINT_INDEX_CLOSEST_BUILDING_OF_TYPE and a timecycle) is not handled.
- Sources: <code>S2</code> <code>S9</code> <code>S5:am_mp_armory_aircraft</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Avenger" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
