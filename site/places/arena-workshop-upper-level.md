---
title: "Arena Workshop (upper level)"
parent: "Arena War"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/arena.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Arena Workshop (upper level)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/arena.workshop.upper/1-full.webp' | relative_url }}" alt="Arena Workshop (upper level), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/arena.workshop.upper/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/2-card.webp' | relative_url }}" alt="Arena Workshop (upper level), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/arena.workshop.upper/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/3-card.webp' | relative_url }}" alt="Arena Workshop (upper level), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Arena War&quot; (Arena War).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(170.0, 5190.0, 10.0)</code><button type="button" class="vcopy" data-copy="vector3(170.0, 5190.0, 10.0)" data-done="Copied" aria-label="Copy vector3(170.0, 5190.0, 10.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(170.0, 5190.0, 10.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(170.0, 5190.0, 10.0, 0.0)" data-done="Copied" aria-label="Copy vector4(170.0, 5190.0, 10.0, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>arena.workshop.upper</code><button type="button" class="vcopy" data-copy="arena.workshop.upper" data-done="Copied" aria-label="Copy arena.workshop.upper" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Style

<div class="dd-style-cards"><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/1-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 1 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 1 <span class="dd-tag">default</span></span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/4-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 2 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 2</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/5-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 3 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 3</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/6-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 4 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 4</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/7-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 5 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 5</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/8-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 6 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 6</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/9-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 7 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 7</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/10-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 8 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 8</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/11-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 9 style, screenshot taken in the game" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 9</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div></div>

### Tint

value 1 to 9, default 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Variants

**Floor**

<div class="dd-values"><span class="dd-value is-default">B1 <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['arena.workshop.upper'] = {
    style = 'style01', -- Style: 9 values
    tint = 1, -- Tint: 1-9
    variants = {
        floor = 'b1', -- Floor: B1 / B2
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('arena.workshop.upper', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpchristmas2018</code> <span class="muted">Arena War</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1604</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>xs_x18_int_mod2</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">not in bob74_ipl</span></dd> </div></dl>

**IPLs**

- Always loaded: <code>xs_arena_interior_mod_2</code>

**Styles**

| Style | Entity sets |
|---|---|
| <code>style01</code> <span class="dd-tag">default</span> | <code>Set_Mod2_Style_01</code> |
| <code>style02</code> | <code>Set_Mod2_Style_02</code> |
| <code>style03</code> | <code>Set_Mod2_Style_03</code> |
| <code>style04</code> | <code>Set_Mod2_Style_04</code> |
| <code>style05</code> | <code>Set_Mod2_Style_05</code> |
| <code>style06</code> | <code>Set_Mod2_Style_06</code> |
| <code>style07</code> | <code>Set_Mod2_Style_07</code> |
| <code>style08</code> | <code>Set_Mod2_Style_08</code> |
| <code>style09</code> | <code>Set_Mod2_Style_09</code> |

**Tint**: <code>Set_Int_MOD2_B1</code> <code>Set_Int_MOD2_B2</code> <code>Set_Int_MOD2_B_TINT</code> <code>Set_Mod2_Style_01</code> <code>Set_Mod2_Style_02</code> <code>Set_Mod2_Style_03</code> <code>Set_Mod2_Style_04</code> <code>Set_Mod2_Style_05</code> <code>Set_Mod2_Style_06</code> <code>Set_Mod2_Style_07</code> <code>Set_Mod2_Style_08</code> <code>Set_Mod2_Style_09</code> (value 1 to 9, default 1)

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>floor</code> | <code>b1</code> <span class="dd-tag">default</span> | <code>Set_Int_MOD2_B1</code> |
|  | <code>b2</code> | <code>Set_Int_MOD2_B2</code> |

- Notes: Not in bob74. S5 (am_mp_arena_garage, levels 1 and 2 = xs_x18_int_mod2 at 170, 5190, 10): the vehicle storage floors B1 and B2 share this interior; the game shows Set_Int_MOD2_B1 or Set_Int_MOD2_B2 with Set_Int_MOD2_B_TINT (always on) and one of nine styles (Set_Mod2_Style_01..09), all tinted 1 to 9 like the main workshop. The storage floors are an arenawar.tv upgrade (S8).
- Sources: <code>S1</code> <code>S5:am_mp_arena_garage</code> <code>S8:arenawar.tv</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Arena%20workshop" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
