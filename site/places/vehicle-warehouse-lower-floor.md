---
title: "Vehicle warehouse (lower floor)"
parent: "Import/Export"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/importexport.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vehicle warehouse (lower floor)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/importexport.warehouse.lower/1-full.webp' | relative_url }}" alt="Vehicle warehouse (lower floor), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/importexport.warehouse.lower/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/importexport.warehouse.lower/2-card.webp' | relative_url }}" alt="Vehicle warehouse (lower floor), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/importexport.warehouse.lower/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/importexport.warehouse.lower/3-card.webp' | relative_url }}" alt="Vehicle warehouse (lower floor), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Import/Export&quot; (Import/Export).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(969.5376, -3000.411, -48.6469)</code><button type="button" class="vcopy" data-copy="vector3(969.5376, -3000.411, -48.6469)" data-done="Copied" aria-label="Copy vector3(969.5376, -3000.411, -48.6469)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(946.57, -2999.03, -47.65, 269.9)</code><button type="button" class="vcopy" data-copy="vector4(946.57, -2999.03, -47.65, 269.9)" data-done="Copied" aria-label="Copy vector4(946.57, -2999.03, -47.65, 269.9)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>importexport.warehouse.lower</code><button type="button" class="vcopy" data-copy="importexport.warehouse.lower" data-done="Copied" aria-label="Copy importexport.warehouse.lower" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('importexport.warehouse.lower', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('importexport.warehouse.lower', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('importexport.warehouse.lower', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Pump 1 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_01 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_01 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_01 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Pump 2 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_02 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_02 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_02 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Pump 3 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_03 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_03 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_03 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Pump 4 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_04 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_04 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_04 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Pump 5 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_05 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_05 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_05 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Pump 6 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_06 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_06 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_06 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Pump 7 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_07 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_07 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_07 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Pump 8 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_08 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_08 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('importexport.warehouse.lower', { options = { pump_08 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['importexport.warehouse.lower'] = {
    options = {
        pump_01 = true, -- Pump 1
        pump_02 = true, -- Pump 2
        pump_03 = true, -- Pump 3
        pump_04 = true, -- Pump 4
        pump_05 = true, -- Pump 5
        pump_06 = true, -- Pump 6
        pump_07 = true, -- Pump 7
        pump_08 = true, -- Pump 8
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('importexport.warehouse.lower', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('importexport.warehouse.lower', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpimportexport</code> <span class="muted">Import/Export</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1604</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>imp_impexp_int_02</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetImportVehicleWarehouseObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>imp_impexp_interior_placement_interior_3_impexp_int_02_milo_</code>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>pump_01</code> | Yes | <code>pump_01</code> |
| <code>pump_02</code> | Yes | <code>pump_02</code> |
| <code>pump_03</code> | Yes | <code>pump_03</code> |
| <code>pump_04</code> | Yes | <code>pump_04</code> |
| <code>pump_05</code> | Yes | <code>pump_05</code> |
| <code>pump_06</code> | Yes | <code>pump_06</code> |
| <code>pump_07</code> | Yes | <code>pump_07</code> |
| <code>pump_08</code> | Yes | <code>pump_08</code> |

- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_import/vehicle_warehouse</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vehicle%20warehouse" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
