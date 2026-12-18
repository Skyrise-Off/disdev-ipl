---
title: "Vinewood Residence garage"
parent: "A Safehouse in the Hills"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/mansions.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vinewood Residence garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/mansions.garage.vinewood/1-full.webp' | relative_url }}" alt="Vinewood Residence garage, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/mansions.garage.vinewood/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/2-card.webp' | relative_url }}" alt="Vinewood Residence garage, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/mansions.garage.vinewood/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/3-card.webp' | relative_url }}" alt="Vinewood Residence garage, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;A Safehouse in the Hills&quot; (A Safehouse in the Hills).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(554.22, 767.0, 190.24)</code><button type="button" class="vcopy" data-copy="vector3(554.22, 767.0, 190.24)" data-done="Copied" aria-label="Copy vector3(554.22, 767.0, 190.24)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(554.22, 767.0, 190.24, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(554.22, 767.0, 190.24, 0.0)" data-done="Copied" aria-label="Copy vector4(554.22, 767.0, 190.24, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>mansions.garage.vinewood</code><button type="button" class="vcopy" data-copy="mansions.garage.vinewood" data-done="Copied" aria-label="Copy mansions.garage.vinewood" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

This place is always part of the map: there is no switch to turn it off.

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['mansions.garage.vinewood'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
local interior = exports['disdev-ipl']:GetInterior('mansions.garage.vinewood')
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2025_02</code> <span class="muted">A Safehouse in the Hills</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3751</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>No <span class="muted">(comes with {ID})</span></dd> </div><div><dt>Archetype</dt> <dd><code>m25_2_int_mansion_garage</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">not in bob74_ipl</span></dd> </div></dl>

- Notes: Not in bob74. Garage of mansions.villa.vinewood: its IPL is loaded by the villa entry. Listing only: no entity set.
- Sources: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vinewood%20Residence%20garage" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
