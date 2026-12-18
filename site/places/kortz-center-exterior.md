---
title: "Kortz Center (exterior)"
parent: "The Kortz Center Heist"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/kortz.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center (exterior)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.museum.exterior/1-full.webp' | relative_url }}" alt="Kortz Center (exterior), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.museum.exterior/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.museum.exterior/2-card.webp' | relative_url }}" alt="Kortz Center (exterior), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.museum.exterior/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.museum.exterior/3-card.webp' | relative_url }}" alt="Kortz Center (exterior), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Kortz Center Heist&quot; (The Kortz Center Heist).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-2242.157, 270.78, 173.5)</code><button type="button" class="vcopy" data-copy="vector3(-2242.157, 270.78, 173.5)" data-done="Copied" aria-label="Copy vector3(-2242.157, 270.78, 173.5)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-2243.81, 264.05, 174.62, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-2243.81, 264.05, 174.62, 0.0)" data-done="Copied" aria-label="Copy vector4(-2243.81, 264.05, 174.62, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.museum.exterior</code><button type="button" class="vcopy" data-copy="kortz.museum.exterior" data-done="Copied" aria-label="Copy kortz.museum.exterior" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('kortz.museum.exterior', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('kortz.museum.exterior', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('kortz.museum.exterior', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Variants

**Lower barriers**

<div class="dd-values"><span class="dd-value is-default">Up <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.museum.exterior', { variants = { lowerbarriers = 'up' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.museum.exterior', { variants = { lowerbarriers = 'up' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Down<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.museum.exterior', { variants = { lowerbarriers = 'down' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.museum.exterior', { variants = { lowerbarriers = 'down' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Maintenance work | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.museum.exterior', { options = { maintenance = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.museum.exterior', { options = { maintenance = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('kortz.museum.exterior', { options = { maintenance = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['kortz.museum.exterior'] = {
    variants = {
        lowerbarriers = 'up', -- Lower barriers: Up / Down
    },
    options = {
        maintenance = false, -- Maintenance work
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('kortz.museum.exterior', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('kortz.museum.exterior', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3889</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>150</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzMuseum</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>m26_1_mp2026_01_additions_exterior</code> <code>m26_1_mp2026_01_additions_exterior_cctv</code>

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>lowerbarriers</code> | <code>up</code> <span class="dd-tag">default</span> | IPLs: <code>m26_1_mp2026_01_additions_kortz_lowerbarriers_up</code> |
|  | <code>down</code> | IPLs: <code>m26_1_mp2026_01_additions_kortz_lowerbarriers</code> |

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>maintenance</code> | No | IPLs: <code>m26_1_mp2026_01_additions_exterior_maintenance</code> |

- Notes: The museum building of the base map is changed by these IPLs; check in game that turning the entry off restores the base museum.
- Sources: <code>S6:bob74_ipl/dlc_kortz/museum</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
