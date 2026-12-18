---
title: "Vehicle warehouse (The Criminal Enterprises)"
parent: "The Criminal Enterprises"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/enterprises.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vehicle warehouse (The Criminal Enterprises)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/enterprises.warehouse.vehicles/1-full.webp' | relative_url }}" alt="Vehicle warehouse (The Criminal Enterprises), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/enterprises.warehouse.vehicles/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/enterprises.warehouse.vehicles/2-card.webp' | relative_url }}" alt="Vehicle warehouse (The Criminal Enterprises), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/enterprises.warehouse.vehicles/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/enterprises.warehouse.vehicles/3-card.webp' | relative_url }}" alt="Vehicle warehouse (The Criminal Enterprises), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Criminal Enterprises&quot; (The Criminal Enterprises).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(800.137, -3001.4297, -65.1407)</code><button type="button" class="vcopy" data-copy="vector3(800.137, -3001.4297, -65.1407)" data-done="Copied" aria-label="Copy vector3(800.137, -3001.4297, -65.1407)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(813.92, -3001.28, -69.0, 84.8)</code><button type="button" class="vcopy" data-copy="vector4(813.92, -3001.28, -69.0, 84.8)" data-done="Copied" aria-label="Copy vector4(813.92, -3001.28, -69.0, 84.8)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>enterprises.warehouse.vehicles</code><button type="button" class="vcopy" data-copy="enterprises.warehouse.vehicles" data-done="Copied" aria-label="Copy enterprises.warehouse.vehicles" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('enterprises.warehouse.vehicles', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('enterprises.warehouse.vehicles', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('enterprises.warehouse.vehicles', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Tint

value 0 to 4, default 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { tint = 1 })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { tint = 1 })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Variants

**Lights**

<div class="dd-values"><span class="dd-value is-default">1 <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { variants = { lights = '1' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { variants = { lights = '1' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { variants = { lights = '2' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { variants = { lights = '2' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { variants = { lights = '3' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { variants = { lights = '3' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Office | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { options = { office = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { options = { office = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { options = { office = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['enterprises.warehouse.vehicles'] = {
    tint = 1, -- Tint: 0-4
    variants = {
        lights = '1', -- Lights: 1 / 2 / 3
    },
    options = {
        office = true, -- Office
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('enterprises.warehouse.vehicles', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('enterprises.warehouse.vehicles', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpsum2</code> <span class="muted">The Criminal Enterprises</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2699</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>reh_dlc_int_03_sum2</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetCriminalEnterpriseVehicleWarehouseObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>reh_int_placement_sum2_interior_0_dlc_int_03_sum2_milo_</code>

**Tint**: <code>entity_set_tint_options</code> (value 0 to 4, default 1)

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>lights</code> | <code>1</code> <span class="dd-tag">default</span> | <code>entity_set_light_option_1</code> |
|  | <code>2</code> | <code>entity_set_light_option_2</code> |
|  | <code>3</code> | <code>entity_set_light_option_3</code> |

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>office</code> | Yes | <code>entity_set_office</code> |

- Notes: S5: the game turns on one light option at a time (never the three together as bob74 does), entity_set_office from the first upgrade, and entity_set_tint_options with tint 1 to 4.
- Sources: <code>S2</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/gta_mpsum2/vehicle_warehouse</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vehicle%20warehouse" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
