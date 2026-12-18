---
title: "Acid Lab"
parent: "Los Santos Drug Wars"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/drugwars.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Acid Lab

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/drugwars.acidlab.main/1-full.webp' | relative_url }}" alt="Acid Lab, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/drugwars.acidlab.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/drugwars.acidlab.main/2-card.webp' | relative_url }}" alt="Acid Lab, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/drugwars.acidlab.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/drugwars.acidlab.main/3-card.webp' | relative_url }}" alt="Acid Lab, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Los Santos Drug Wars&quot; (Los Santos Drug Wars).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(483.4252, -2625.071, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(483.4252, -2625.071, -50.0)" data-done="Copied" aria-label="Copy vector3(483.4252, -2625.071, -50.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(482.35, -2623.84, -49.06, 180.1)</code><button type="button" class="vcopy" data-copy="vector4(482.35, -2623.84, -49.06, 180.1)" data-done="Copied" aria-label="Copy vector4(482.35, -2623.84, -49.06, 180.1)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>drugwars.acidlab.main</code><button type="button" class="vcopy" data-copy="drugwars.acidlab.main" data-done="Copied" aria-label="Copy drugwars.acidlab.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('drugwars.acidlab.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('drugwars.acidlab.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('drugwars.acidlab.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

<details markdown="1">
<summary>Options (11)</summary>

| Option | Loaded by default | Line to copy |
|---|---|---|
| Product 1 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_01 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_01 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_01 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Product 2 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_02 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_02 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_02 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Product 3 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_03 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_03 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_03 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Product 4 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_04 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_04 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_04 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Product 5 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_05 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_05 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { product_05 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Supplies 1 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_01 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_01 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_01 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Supplies 2 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_02 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_02 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_02 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Supplies 3 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_03 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_03 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_03 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Supplies 4 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_04 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_04 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_04 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Supplies 5 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_05 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_05 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { supplies_05 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Equipment | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { equipment = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { equipment = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.acidlab.main', { options = { equipment = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['drugwars.acidlab.main'] = {
    options = {
        product_01 = true, -- Product 1
        product_02 = true, -- Product 2
        product_03 = true, -- Product 3
        product_04 = true, -- Product 4
        product_05 = true, -- Product 5
        supplies_01 = true, -- Supplies 1
        supplies_02 = true, -- Supplies 2
        supplies_03 = true, -- Supplies 3
        supplies_04 = true, -- Supplies 4
        supplies_05 = true, -- Supplies 5
        equipment = true, -- Equipment
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('drugwars.acidlab.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('drugwars.acidlab.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpchristmas3</code> <span class="muted">Los Santos Drug Wars</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2802</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>xm3_dlc_int_01_xm3</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDrugWarsLabObject</code></dd> </div></dl>

**IPLs**

- Room loaded by the game (removed when switched off): <code>xm3_int_placement_xm3_interior_0_dlc_int_01_xm3_milo_</code>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>product_01</code> | Yes | <code>set_product_01</code> |
| <code>product_02</code> | Yes | <code>set_product_02</code> |
| <code>product_03</code> | Yes | <code>set_product_03</code> |
| <code>product_04</code> | Yes | <code>set_product_04</code> |
| <code>product_05</code> | Yes | <code>set_product_05</code> |
| <code>supplies_01</code> | Yes | <code>set_supplies_01</code> |
| <code>supplies_02</code> | Yes | <code>set_supplies_02</code> |
| <code>supplies_03</code> | Yes | <code>set_supplies_03</code> |
| <code>supplies_04</code> | Yes | <code>set_supplies_04</code> |
| <code>supplies_05</code> | Yes | <code>set_supplies_05</code> |
| <code>equipment</code> | Yes | <code>set_equipment_upgrade</code> |

- Sources: <code>S2</code> <code>S6:bob74_ipl/dlc_drugwars/lab</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Acid%20lab" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
