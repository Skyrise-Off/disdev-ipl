---
title: "Michael’s garage"
parent: "Story mode"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/story.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Michael’s garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.garage.michael/1-full.webp' | relative_url }}" alt="Michael’s garage, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.garage.michael/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.garage.michael/2-card.webp' | relative_url }}" alt="Michael’s garage, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.garage.michael/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.garage.michael/3-card.webp' | relative_url }}" alt="Michael’s garage, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Base game&quot; (Story mode).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-811.33, 187.51, 71.47)</code><button type="button" class="vcopy" data-copy="vector3(-811.33, 187.51, 71.47)" data-done="Copied" aria-label="Copy vector3(-811.33, 187.51, 71.47)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-811.33, 187.51, 71.47, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-811.33, 187.51, 71.47, 0.0)" data-done="Copied" aria-label="Copy vector4(-811.33, 187.51, 71.47, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.garage.michael</code><button type="button" class="vcopy" data-copy="story.garage.michael" data-done="Copied" aria-label="Copy story.garage.michael" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

This place is always part of the map: there is no switch to turn it off.

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Scuba gear | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['story.garage.michael'] = {
    options = {
        scuba = false, -- Scuba gear
    },
}

-- server: same choices for every player, kept after a restart
local interior = exports['disdev-ipl']:GetInterior('story.garage.michael')

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('story.garage.michael', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>world</code></dd> </div><div><dt>DLC pack</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>No <span class="muted">(always part of the map)</span></dd> </div><div><dt>Archetype</dt> <dd><code>v_michael_garage</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetMichaelObject</code></dd> </div></dl>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>scuba</code> | No | <code>V_Michael_Scuba</code> |

- Sources: <code>S2</code> <code>S6:bob74_ipl/gtav/michael</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Michael's%20garage" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
