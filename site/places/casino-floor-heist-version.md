---
title: "Casino floor (heist version)"
parent: "The Diamond Casino Heist"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/casinoheist.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Casino floor (heist version)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casinoheist.casino.main/1-full.webp' | relative_url }}" alt="Casino floor (heist version), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casinoheist.casino.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.casino.main/2-card.webp' | relative_url }}" alt="Casino floor (heist version), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/casinoheist.casino.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.casino.main/3-card.webp' | relative_url }}" alt="Casino floor (heist version), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Diamond Casino Heist&quot; (The Diamond Casino Heist).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(2479.3, -273.9, -58.0)</code><button type="button" class="vcopy" data-copy="vector3(2479.3, -273.9, -58.0)" data-done="Copied" aria-label="Copy vector3(2479.3, -273.9, -58.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(2490.67, -280.4, -58.71, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2490.67, -280.4, -58.71, 0.0)" data-done="Copied" aria-label="Copy vector4(2490.67, -280.4, -58.71, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casinoheist.casino.main</code><button type="button" class="vcopy" data-copy="casinoheist.casino.main" data-done="Copied" aria-label="Copy casinoheist.casino.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casinoheist.casino.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casinoheist.casino.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('casinoheist.casino.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| barchairs | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casinoheist.casino.main', { options = { barchairs = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.casino.main', { options = { barchairs = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.casino.main', { options = { barchairs = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['casinoheist.casino.main'] = {
    options = {
        barchairs = true, -- barchairs
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('casinoheist.casino.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('casinoheist.casino.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpheist3</code> <span class="muted">The Diamond Casino Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2060</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>ch_dlc_casino_heist</code></dd> </div><div><dt>Radius</dt> <dd><code>120</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDiamondCasinoObject</code></dd> </div></dl>

**IPLs**

- Room loaded by the game (removed when switched off): <code>ch_int_placement_ch_interior_0_dlc_casino_heist_milo_</code>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>barchairs</code> | Yes | <code>Set_Casino_Bar_Chairs</code> |

- Notes: Copy of the gaming floor used by the heist missions (bob74 dlc_casino/casino.lua names it 'Heist Version', entry = its point). coords and archetype from S5 fm_mission_controller (ch_DLC_Casino_Heist). S5: the finale switches Set_Casino_Bar_Chairs on or off by mission option.
- Sources: <code>S2</code> <code>S5:fm_mission_controller</code> <code>S6:bob74_ipl/dlc_casino/casino</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
