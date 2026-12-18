---
title: "Casino staff area"
parent: "The Diamond Casino Heist"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/casinoheist.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Casino staff area

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casinoheist.back.main/1-full.webp' | relative_url }}" alt="Casino staff area, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casinoheist.back.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.back.main/2-card.webp' | relative_url }}" alt="Casino staff area, view 2" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Diamond Casino Heist&quot; (The Diamond Casino Heist).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(2523.4, -270.0, -58.7)</code><button type="button" class="vcopy" data-copy="vector3(2523.4, -270.0, -58.7)" data-done="Copied" aria-label="Copy vector3(2523.4, -270.0, -58.7)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(2517.65, -263.4, -55.12, 10.3)</code><button type="button" class="vcopy" data-copy="vector4(2517.65, -263.4, -55.12, 10.3)" data-done="Copied" aria-label="Copy vector4(2517.65, -263.4, -55.12, 10.3)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casinoheist.back.main</code><button type="button" class="vcopy" data-copy="casinoheist.back.main" data-done="Copied" aria-label="Copy casinoheist.back.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| laundrydamage | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['casinoheist.back.main'] = {
    options = {
        laundrydamage = false, -- laundrydamage
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('casinoheist.back.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpheist3</code> <span class="muted">The Diamond Casino Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2060</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>ch_dlc_casino_back</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">not in bob74_ipl</span></dd> </div></dl>

**IPLs**

- Room loaded by the game (removed when switched off): <code>ch_int_placement_ch_interior_3_dlc_casino_back_milo_</code>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>laundrydamage</code> | No | <code>Casino_Back_Laundry_Damage</code> |

- Notes: Not in bob74. coords and archetype from S5 fm_mission_controller (ch_DLC_Casino_Back). S5: the finale shows Casino_Back_Laundry_Damage when the crew came through the laundry (state after the break-in), and switches it off at cleanup.
- Sources: <code>S2</code> <code>S5:fm_mission_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20staff%20area" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
