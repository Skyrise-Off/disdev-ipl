---
title: "IAA facility (lower level)"
parent: "Facilities"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/doomsday.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# IAA facility (lower level)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/doomsday.iaa.lower/1-full.webp' | relative_url }}" alt="IAA facility (lower level), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/doomsday.iaa.lower/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/doomsday.iaa.lower/2-card.webp' | relative_url }}" alt="IAA facility (lower level), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/doomsday.iaa.lower/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/doomsday.iaa.lower/3-card.webp' | relative_url }}" alt="IAA facility (lower level), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Doomsday Heist&quot; (Facilities).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(2168.09, 2920.89, -85.8)</code><button type="button" class="vcopy" data-copy="vector3(2168.09, 2920.89, -85.8)" data-done="Copied" aria-label="Copy vector3(2168.09, 2920.89, -85.8)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(2168.09, 2920.89, -85.8, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2168.09, 2920.89, -85.8, 0.0)" data-done="Copied" aria-label="Copy vector4(2168.09, 2920.89, -85.8, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>doomsday.iaa.lower</code><button type="button" class="vcopy" data-copy="doomsday.iaa.lower" data-done="Copied" aria-label="Copy doomsday.iaa.lower" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('doomsday.iaa.lower', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('doomsday.iaa.lower', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('doomsday.iaa.lower', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['doomsday.iaa.lower'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('doomsday.iaa.lower', false)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpchristmas2017</code> <span class="muted">The Doomsday Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1604</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>xm_x17dlc_int_facility2</code></dd> </div><div><dt>Radius</dt> <dd><code>120</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">not in bob74_ipl</span></dd> </div></dl>

**IPLs**

- Always loaded: <code>xm_x17dlc_int_placement_interior_5_x17dlc_int_facility2_milo_</code>

- Notes: Not in bob74. Second interior of the Doomsday Heist facility (xm_x17dlc_int_facility2). Listing only: no entity set.
- Sources: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=IAA%20facility" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
