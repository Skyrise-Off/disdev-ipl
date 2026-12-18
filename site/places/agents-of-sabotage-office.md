---
title: "Agents of Sabotage office"
parent: "Agents of Sabotage"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/sabotage.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Agents of Sabotage office

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/sabotage.office.main/1-full.webp' | relative_url }}" alt="Agents of Sabotage office, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/sabotage.office.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/sabotage.office.main/2-card.webp' | relative_url }}" alt="Agents of Sabotage office, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/sabotage.office.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/sabotage.office.main/3-card.webp' | relative_url }}" alt="Agents of Sabotage office, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Agents of Sabotage&quot; (Agents of Sabotage).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(2149.71, 4787.76, -47.0)</code><button type="button" class="vcopy" data-copy="vector3(2149.71, 4787.76, -47.0)" data-done="Copied" aria-label="Copy vector3(2149.71, 4787.76, -47.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(2153.5, 4788.41, -45.9, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2153.5, 4788.41, -45.9, 0.0)" data-done="Copied" aria-label="Copy vector4(2153.5, 4788.41, -45.9, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>sabotage.office.main</code><button type="button" class="vcopy" data-copy="sabotage.office.main" data-done="Copied" aria-label="Copy sabotage.office.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.office.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.office.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('sabotage.office.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Bed | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { bed = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { bed = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { bed = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Laptop | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { laptop = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { laptop = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { laptop = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drinks | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { booze = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { booze = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.office.main', { options = { booze = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['sabotage.office.main'] = {
    options = {
        bed = true, -- Bed
        laptop = true, -- Laptop
        booze = true, -- Drinks
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('sabotage.office.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('sabotage.office.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3407</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>m24_2_int_office_gen</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetAgentsOffice</code></dd> </div></dl>

**IPLs**

- Room loaded by the game (removed when switched off): <code>m24_2_int_placement_interior_int_office_gen_milo_</code>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>bed</code> | Yes | <code>set_bed</code> |
| <code>laptop</code> | Yes | <code>set_laptop</code> |
| <code>booze</code> | Yes | <code>set_24_2</code> |

- Notes: S5: the game script only knows SET_BED, SET_LAPTOP and SET_24_2 for this office; set_ammo, set_intel, set_weapons, collision_z9mhn5 and collision_9k04j35 (bob74) are never used by the game and were removed. S1 m24_2_hanger_additions (2132.83, 4773.09, 43.52) sits above this office, not loaded by bob74.
- Sources: <code>S2</code> <code>S5:am_mp_field_hangar</code> <code>S6:bob74_ipl/dlc_agents/office</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Agents%20of%20Sabotage%20office" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
