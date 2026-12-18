---
title: "Vinewood Residence basement"
parent: "A Safehouse in the Hills"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/mansions.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vinewood Residence basement

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/mansions.basement.vinewood/1-full.webp' | relative_url }}" alt="Vinewood Residence basement, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/mansions.basement.vinewood/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.basement.vinewood/2-card.webp' | relative_url }}" alt="Vinewood Residence basement, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/mansions.basement.vinewood/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.basement.vinewood/3-card.webp' | relative_url }}" alt="Vinewood Residence basement, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;A Safehouse in the Hills&quot; (A Safehouse in the Hills).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(547.4955, 734.136, 190.5045)</code><button type="button" class="vcopy" data-copy="vector3(547.4955, 734.136, 190.5045)" data-done="Copied" aria-label="Copy vector3(547.4955, 734.136, 190.5045)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(547.4955, 734.136, 190.5045, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(547.4955, 734.136, 190.5045, 0.0)" data-done="Copied" aria-label="Copy vector4(547.4955, 734.136, 190.5045, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>mansions.basement.vinewood</code><button type="button" class="vcopy" data-copy="mansions.basement.vinewood" data-done="Copied" aria-label="Copy mansions.basement.vinewood" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('mansions.basement.vinewood', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('mansions.basement.vinewood', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('mansions.basement.vinewood', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Variants

**Vault**

<div class="dd-values"><span class="dd-value is-default">Open <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { vault = 'open' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { vault = 'open' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Closed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { vault = 'closed' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { vault = 'closed' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**AI assistant**

<div class="dd-values"><span class="dd-value">OG<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { assistant = 'og' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { assistant = 'og' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Haviland<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { assistant = 'haviland' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { assistant = 'haviland' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Angel <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { assistant = 'angel' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { assistant = 'angel' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Decorations**

<div class="dd-values"><span class="dd-value">Christmas<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { decoration = 'xmas' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { decoration = 'xmas' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Halloween<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { decoration = 'halloween' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { decoration = 'halloween' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Lunar New Year<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { decoration = 'lunar' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { decoration = 'lunar' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">None <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { decoration = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { variants = { decoration = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Elevator | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { options = { elevator = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { options = { elevator = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { options = { elevator = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Money in the vault | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { options = { money = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { options = { money = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('mansions.basement.vinewood', { options = { money = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['mansions.basement.vinewood'] = {
    variants = {
        vault = 'open', -- Vault: Open / Closed
        assistant = 'angel', -- AI assistant: OG / Haviland / Angel
        decoration = false, -- Decorations: Christmas / Halloween / Lunar New Year
    },
    options = {
        elevator = true, -- Elevator
        money = true, -- Money in the vault
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('mansions.basement.vinewood', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('mansions.basement.vinewood', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2025_02</code> <span class="muted">A Safehouse in the Hills</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3751</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>m25_2_int_mansion_2</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetMansionBasement1</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>m25_2_ch2_04_mansion_interior_b</code>
- Room loaded by the game (removed when switched off): <code>m25_2_ch2_04_mansion_interior_b</code>

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>vault</code> | <code>open</code> <span class="dd-tag">default</span> | <code>set_vault_door_open</code> |
|  | <code>closed</code> | <code>set_vault_door_closed</code> |
| <code>assistant</code> | <code>og</code> | <code>set_base_ai_tablets_01</code> |
|  | <code>haviland</code> | <code>set_base_ai_tablets_02</code> |
|  | <code>angel</code> <span class="dd-tag">default</span> | <code>set_base_ai_tablets_03</code> |
| <code>decoration</code><br><span class="muted">Default: none</span> | <code>xmas</code> | <code>set_base_xmas</code> |
|  | <code>halloween</code> | <code>set_base_halloween</code> |
|  | <code>lunar</code> | <code>set_base_new_year</code> |

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>elevator</code> | Yes | <code>set_elev_std</code> |
| <code>money</code> | Yes | <code>set_base_vault_00</code> <code>set_base_vault_01</code> <code>set_base_vault_02</code> <code>set_base_vault_03</code> <code>set_base_vault_04</code> <code>set_base_vault_05</code> <code>set_base_vault_06</code> <code>set_base_vault_07</code> <code>set_base_vault_08</code> <code>set_base_vault_09</code> |

- Notes: IPL m25_2_ch2_04_mansion_interior_b (loaded by mansions.villa.vinewood); coords and archetype as freemode resolves the villa interiors (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE at the MLO origin).
- Sources: <code>S1</code> <code>S5:freemode</code> <code>S5:am_mp_mansion</code> <code>S6:bob74_ipl/dlc_mansions/mansion_basement1</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vinewood%20Residence%20basement" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
