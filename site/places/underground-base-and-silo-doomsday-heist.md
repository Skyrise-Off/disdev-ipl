---
title: "Underground base and silo (Doomsday Heist)"
parent: "Facilities"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/doomsday.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Underground base and silo (Doomsday Heist)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/doomsday.silo.main/1-full.webp' | relative_url }}" alt="Underground base and silo (Doomsday Heist), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/doomsday.silo.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/doomsday.silo.main/2-card.webp' | relative_url }}" alt="Underground base and silo (Doomsday Heist), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/doomsday.silo.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/doomsday.silo.main/3-card.webp' | relative_url }}" alt="Underground base and silo (Doomsday Heist), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Doomsday Heist&quot; (Facilities).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(550.95, 5939.26, -157.22)</code><button type="button" class="vcopy" data-copy="vector3(550.95, 5939.26, -157.22)" data-done="Copied" aria-label="Copy vector3(550.95, 5939.26, -157.22)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(550.95, 5939.26, -157.22, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(550.95, 5939.26, -157.22, 0.0)" data-done="Copied" aria-label="Copy vector4(550.95, 5939.26, -157.22, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>doomsday.silo.main</code><button type="button" class="vcopy" data-copy="doomsday.silo.main" data-done="Copied" aria-label="Copy doomsday.silo.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('doomsday.silo.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('doomsday.silo.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('doomsday.silo.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['doomsday.silo.main'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('doomsday.silo.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpchristmas2017</code> <span class="muted">The Doomsday Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1604</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>xm_x17dlc_int_base</code></dd> </div><div><dt>Radius</dt> <dd><code>600</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">not in bob74_ipl</span></dd> </div></dl>

**IPLs**

- Always loaded: <code>xm_x17dlc_int_placement_interior_0_x17dlc_int_base_ent_milo_</code> <code>xm_x17dlc_int_placement_interior_1_x17dlc_int_base_loop_milo_</code> <code>xm_x17dlc_int_placement_interior_3_x17dlc_int_base_milo_</code> <code>xm_x17dlc_int_placement_interior_34_x17dlc_int_lab_milo_</code> <code>xm_x17dlc_int_placement_interior_6_x17dlc_int_silo_01_milo_</code> <code>xm_x17dlc_int_placement_interior_7_x17dlc_int_silo_02_milo_</code> <code>xm_x17dlc_int_placement_interior_35_x17dlc_int_tun_entry_milo_</code> <code>xm_x17dlc_int_placement_interior_2_x17dlc_int_bse_tun_milo_</code> <code>xm_x17dlc_int_placement_interior_10_x17dlc_int_tun_straight_milo_</code> <code>xm_x17dlc_int_placement_interior_11_x17dlc_int_tun_slope_flat_milo_</code> <code>xm_x17dlc_int_placement_interior_12_x17dlc_int_tun_flat_slope_milo_</code> <code>xm_x17dlc_int_placement_interior_13_x17dlc_int_tun_30d_r_milo_</code> <code>xm_x17dlc_int_placement_interior_14_x17dlc_int_tun_30d_l_milo_</code> <code>xm_x17dlc_int_placement_interior_15_x17dlc_int_tun_straight_milo_</code> <code>xm_x17dlc_int_placement_interior_16_x17dlc_int_tun_straight_milo_</code> <code>xm_x17dlc_int_placement_interior_17_x17dlc_int_tun_slope_flat_milo_</code> <code>xm_x17dlc_int_placement_interior_18_x17dlc_int_tun_slope_flat_milo_</code> <code>xm_x17dlc_int_placement_interior_19_x17dlc_int_tun_flat_slope_milo_</code> <code>xm_x17dlc_int_placement_interior_20_x17dlc_int_tun_flat_slope_milo_</code> <code>xm_x17dlc_int_placement_interior_21_x17dlc_int_tun_30d_r_milo_</code> <code>xm_x17dlc_int_placement_interior_22_x17dlc_int_tun_30d_r_milo_</code> <code>xm_x17dlc_int_placement_interior_23_x17dlc_int_tun_30d_r_milo_</code> <code>xm_x17dlc_int_placement_interior_24_x17dlc_int_tun_30d_r_milo_</code> <code>xm_x17dlc_int_placement_interior_25_x17dlc_int_tun_30d_l_milo_</code> <code>xm_x17dlc_int_placement_interior_26_x17dlc_int_tun_30d_l_milo_</code> <code>xm_x17dlc_int_placement_interior_27_x17dlc_int_tun_30d_l_milo_</code> <code>xm_x17dlc_int_placement_interior_28_x17dlc_int_tun_30d_l_milo_</code> <code>xm_x17dlc_int_placement_interior_29_x17dlc_int_tun_30d_l_milo_</code>

- Notes: Not in bob74. Act III finale: entrance, loop, base, lab, the two silo rooms, the tunnel entry (1256, 4789, -38) and the 21 tunnel pieces between them, one interior placement each. Listing only: no entity set.
- Sources: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Underground%20base%20and%20silo" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
