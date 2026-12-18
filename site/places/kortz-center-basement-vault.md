---
title: "Kortz Center basement (vault)"
parent: "The Kortz Center Heist"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/kortz.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center basement (vault)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.basement/1-full.webp' | relative_url }}" alt="Kortz Center basement (vault), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.basement/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.basement/2-card.webp' | relative_url }}" alt="Kortz Center basement (vault), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.basement/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.basement/3-card.webp' | relative_url }}" alt="Kortz Center basement (vault), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Kortz Center Heist&quot; (The Kortz Center Heist).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(2622.156, 5883.339, -62.0)</code><button type="button" class="vcopy" data-copy="vector3(2622.156, 5883.339, -62.0)" data-done="Copied" aria-label="Copy vector3(2622.156, 5883.339, -62.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(2631.4, 5893.9, -61.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2631.4, 5893.9, -61.0, 0.0)" data-done="Copied" aria-label="Copy vector4(2631.4, 5893.9, -61.0, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.basement</code><button type="button" class="vcopy" data-copy="kortz.interior.basement" data-done="Copied" aria-label="Copy kortz.interior.basement" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('kortz.interior.basement', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('kortz.interior.basement', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('kortz.interior.basement', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Cabinets | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { cabinets = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { cabinets = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { cabinets = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Computer | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { computer = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { computer = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { computer = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Station 1 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { station_1 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { station_1 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { station_1 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Station 2 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { station_2 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { station_2 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { station_2 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Keypads | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { keypads = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { keypads = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { keypads = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Laser switches | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { switches = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { switches = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { switches = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Locker lights | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { lockerlights = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { lockerlights = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { lockerlights = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Security lights | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { securitylights = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { securitylights = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.interior.basement', { options = { securitylights = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['kortz.interior.basement'] = {
    options = {
        cabinets = true, -- Cabinets
        computer = true, -- Computer
        station_1 = true, -- Station 1
        station_2 = true, -- Station 2
        keypads = true, -- Keypads
        switches = true, -- Laser switches
        lockerlights = true, -- Locker lights
        securitylights = true, -- Security lights
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('kortz.interior.basement', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('kortz.interior.basement', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3889</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>m26_1_int_exhibition_basement</code> <code>m26_1_int_exhibition_base</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzBasement</code></dd> </div></dl>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>cabinets</code> | Yes | <code>set_lock_box</code> |
| <code>computer</code> | Yes | <code>set_code_computer</code> |
| <code>station_1</code> | Yes | <code>set_station_1</code> |
| <code>station_2</code> | Yes | <code>set_station_2</code> |
| <code>keypads</code> | Yes | <code>set_keypads_basement</code> |
| <code>switches</code> | Yes | <code>set_lazer_switches</code> |
| <code>lockerlights</code> | Yes | <code>Set_Locker_lights</code> |
| <code>securitylights</code> | Yes | <code>set_red_sec_lights</code> |

- Notes: coords and archetype: the point where the heist scripts set these entity sets (S5 fm_content_kortz_task: GET_INTERIOR_AT_COORDS_WITH_TYPE(2622.156, 5883.339, -62.0, m26_1_int_exhibition_basement), interior 122); freemode names m26_1_int_exhibition_base at its warp point (kept as entry), which matched nothing in game (14/12: 'another interior is streamed here'). S5: the game dresses the basement with set_code_computer, set_lock_box, set_station_1, set_station_2 (both on together), set_keypads_basement, set_lazer_switches, Set_Locker_lights and set_red_sec_lights. set_cameras_03 and collision_8p4piob (bob74) are never used by the game and were removed.
- Sources: <code>S5:fm_content_kortz_task</code> <code>S5:freemode</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/dlc_kortz/basement</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20basement" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
