---
title: "The Diamond Casino & Resort"
parent: "Diamond Casino"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/casino.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Diamond Casino &amp; Resort

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casino.building.main/1-full.webp' | relative_url }}" alt="The Diamond Casino &amp; Resort, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casino.building.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casino.building.main/2-card.webp' | relative_url }}" alt="The Diamond Casino &amp; Resort, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/casino.building.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casino.building.main/3-card.webp' | relative_url }}" alt="The Diamond Casino &amp; Resort, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Diamond Casino &amp; Resort&quot; (Diamond Casino).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(1100.0, 220.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(1100.0, 220.0, -50.0)" data-done="Copied" aria-label="Copy vector3(1100.0, 220.0, -50.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(1087.94, 216.98, -49.2, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1087.94, 216.98, -49.2, 0.0)" data-done="Copied" aria-label="Copy vector4(1087.94, 216.98, -49.2, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casino.building.main</code><button type="button" class="vcopy" data-copy="casino.building.main" data-done="Copied" aria-label="Copy casino.building.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casino.building.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casino.building.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('casino.building.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Variants

**aircon**

<div class="dd-values"><span class="dd-value is-default">Normal <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casino.building.main', { variants = { aircon = 'normal' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casino.building.main', { variants = { aircon = 'normal' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Broken<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casino.building.main', { variants = { aircon = 'broken' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casino.building.main', { variants = { aircon = 'broken' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Cameras | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casino.building.main', { options = { cameras = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casino.building.main', { options = { cameras = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casino.building.main', { options = { cameras = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['casino.building.main'] = {
    variants = {
        aircon = 'normal', -- aircon: Normal / Broken
    },
    options = {
        cameras = true, -- Cameras
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('casino.building.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('casino.building.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpvinewood</code> <span class="muted">The Diamond Casino &amp; Resort</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2060</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>150</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDiamondCasinoObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>hei_dlc_windows_casino</code> <code>vw_dlc_casino_door</code> <code>hei_dlc_casino_door</code> <code>vw_casino_main</code>

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>aircon</code> | <code>normal</code> <span class="dd-tag">default</span> | IPLs: <code>hei_dlc_casino_aircon</code> |
|  | <code>broken</code> | IPLs: <code>ch_dlc_casino_aircon_broken</code> |

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>cameras</code> | Yes | IPLs: <code>ch_h3_casino_cameras</code> |

- Notes: coords = casino interior origin used by bob74 for the garage and car park; the main hall point to check with /ipldebug. Roof states of the Diamond Casino Heist, not in bob74 (S1 ipls.json, confirmed by S5): gb_casino_heist (prep mission) removes hei_dlc_casino_aircon and requests ch_dlc_casino_aircon_broken (roof air conditioning sabotaged); fm_mission_controller removes ch_h3_casino_cameras when the crew has disabled the security cameras (present in normal play, so on by default). Not added: hei_dlc_casino_door_broken and hei_vw_dlc_casino_door_replay (S1 only, no game script loads them), ch_cutscene_casino (cutscene only, requested and removed by the scripts around a cutscene), vw_casino_billboard (S1 only, city billboard at 613, -163).
- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_casino/casino</code> <code>S5:gb_casino_heist</code> <code>S5:fm_mission_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20%26%20Resort" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
