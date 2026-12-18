---
title: "Kortz Center loading bay"
parent: "The Kortz Center Heist"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/kortz.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center loading bay

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.loadingbay/1-full.webp' | relative_url }}" alt="Kortz Center loading bay, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.loadingbay/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/2-card.webp' | relative_url }}" alt="Kortz Center loading bay, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.loadingbay/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/3-card.webp' | relative_url }}" alt="Kortz Center loading bay, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Kortz Center Heist&quot; (The Kortz Center Heist).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(2693.7, 5877.5, -61.0)</code><button type="button" class="vcopy" data-copy="vector3(2693.7, 5877.5, -61.0)" data-done="Copied" aria-label="Copy vector3(2693.7, 5877.5, -61.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(2665.93, 5882.87, -57.14, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2665.93, 5882.87, -57.14, 0.0)" data-done="Copied" aria-label="Copy vector4(2665.93, 5882.87, -57.14, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.loadingbay</code><button type="button" class="vcopy" data-copy="kortz.interior.loadingbay" data-done="Copied" aria-label="Copy kortz.interior.loadingbay" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

This place is always part of the map: there is no switch to turn it off.

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['kortz.interior.loadingbay'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.loadingbay')
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3889</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>No <span class="muted">(always part of the map)</span></dd> </div><div><dt>Archetype</dt> <dd><code>m26_1_int_loading_bay_tun</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzLoadingBay</code></dd> </div></dl>

- Notes: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). S5: the game scripts activate no entity set in the loading bay (interior m26_1_int_loading_bay_tun). set_mule_cargo, set_keypads_loading_bay and set_cameras_04 (bob74) are never used by the game and were removed; listing and debug teleport only.
- Sources: <code>S5:freemode</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/dlc_kortz/loadingbay</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20loading%20bay" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
