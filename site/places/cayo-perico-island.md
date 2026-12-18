---
title: "Cayo Perico island"
parent: "Cayo Perico"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/cayoperico.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Cayo Perico island

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.island.main/1-full.webp' | relative_url }}" alt="Cayo Perico island, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.island.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.island.main/2-card.webp' | relative_url }}" alt="Cayo Perico island, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.island.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.island.main/3-card.webp' | relative_url }}" alt="Cayo Perico island, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Cayo Perico Heist&quot; (Cayo Perico).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(4840.571, -5174.425, 2.0)</code><button type="button" class="vcopy" data-copy="vector3(4840.571, -5174.425, 2.0)" data-done="Copied" aria-label="Copy vector3(4840.571, -5174.425, 2.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(4849.89, -5174.26, 2.44, 273.1)</code><button type="button" class="vcopy" data-copy="vector4(4849.89, -5174.26, 2.44, 273.1)" data-done="Copied" aria-label="Copy vector4(4849.89, -5174.26, 2.44, 273.1)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.island.main</code><button type="button" class="vcopy" data-copy="cayoperico.island.main" data-done="Copied" aria-label="Copy cayoperico.island.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: No.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('cayoperico.island.main', true)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('cayoperico.island.main', true)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('cayoperico.island.main', true)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['cayoperico.island.main'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('cayoperico.island.main', true)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>cayoperico</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2189</code></dd> </div><div><dt>Loaded by default</dt> <dd>No</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>2250</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetCayoPericoIsland</code> <span class="muted">(PR #190)</span></dd> </div></dl>

- Special behaviour: <code>cayoperico-island</code>
- Notes: Loaded by SetIslandEnabled('HeistIsland', true) within 2250 m, not by IPL names. Minimap: SetUseIslandMap only near the island. Pause map: SetRadarAsExteriorThisFrame + SetRadarAsInteriorThisFrame(h4_fake_islandx, 4700.0, -5145.0, 0, 0) each frame while the map is open, plus a hidden blip at (5943.0, -6272.0) so the map can scroll there.
- Sources: <code>S6:bob74_ipl PR #190 (dlc_cayoperico/island.lua)</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Cayo%20Perico%20island" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
